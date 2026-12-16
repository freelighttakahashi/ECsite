"use client";

import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { useRef, useState } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";


const schema = z.object({
  customer_name: z.string().min(1, "お名前を入力してください"),
  email: z.string().email("メールアドレスを正しく入力してください"),
  phone: z.string().optional(),
  address: z.string().min(1, "住所を入力してください"),
  note: z.string().optional(),
});

type FormValues = z.infer<typeof schema>;

type Product = { id: number; title: string; price_ex_tax: number; price_incl_tax: number; stock?: number | null };
type CartItem = { id: string; qty: number };

export default function CheckoutPage() {
  const router = useRouter();
  const [submitting, setSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState<string | null>(null);
  const submittingRef = useRef(false);
  const honeypotRef = useRef<HTMLInputElement>(null);
  const { register, handleSubmit, formState: { errors } } = useForm<FormValues>({
    resolver: zodResolver(schema),
  });

  const onSubmit = async (values: FormValues) => {
    if (submittingRef.current) return;
    submittingRef.current = true;
    setSubmitting(true);
    setSubmitError(null);

    let redirectUrl = "";

    try {
      const honeypot = honeypotRef.current?.value ?? "";
      if (honeypot) {
        throw new Error("送信できませんでした。時間をおいて再度お試しください。");
      }

      const cart: CartItem[] = JSON.parse(localStorage.getItem("cart") || "[]");
      if (!Array.isArray(cart) || cart.length === 0) {
        throw new Error("カートに商品がありません。商品を追加してください。");
      }

      // 商品データを取得
      const res = await fetch("/api/products", { cache: "no-store" });
      if (!res.ok) {
        throw new Error("商品データの取得に失敗しました。時間をおいて再度お試しください。");
      }
      const products: Product[] = await res.json();

      let totalEx = 0;
      let totalIn = 0;
      const orderItems: Array<{
        id: number;
        title: string;
        qty: number;
        price_ex_tax: number;
        price_incl_tax: number;
        subtotal_ex_tax: number;
        subtotal_incl_tax: number;
      }> = [];
      for (const c of cart) {
        const p = products.find((x) => String(x.id) === String(c.id));
        if (!p) {
          throw new Error("カート内の商品が見つかりませんでした。カートを確認してください。");
        }
        if (typeof p.stock === "number" && p.stock <= 0) {
          throw new Error(`「${p.title}」は売り切れのためご注文できません。カートを確認してください。`);
        }
        const ex = p.price_ex_tax * c.qty;
        const inc = p.price_incl_tax * c.qty;
        totalEx += ex;
        totalIn += inc;
        orderItems.push({
          id: p.id,
          title: p.title,
          qty: c.qty,
          price_ex_tax: p.price_ex_tax,
          price_incl_tax: p.price_incl_tax,
          subtotal_ex_tax: ex,
          subtotal_incl_tax: inc,
        });
      }
      if (totalIn <= 0) {
        throw new Error("注文金額が0円です。カートを確認してください。");
      }

      const orderNumber = "FL-" + Date.now();

      // DBに注文保存 + 在庫減算 + ショップ通知
      const r = await fetch("/api/orders", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          order: {
            orderNumber,
            customerName: values.customer_name,
            email: values.email,
            phone: values.phone || "",
            address: values.address,
            note: values.note || "",
            items: orderItems.map((it) => ({ id: it.id, qty: it.qty })),
            itemDetails: orderItems,
            honeypot,
          },
        }),
      });
      const data = await r.json();
      if (!r.ok || !data.ok) {
        throw new Error(data.message || "送信に失敗しました");
      }
      redirectUrl = `/order/complete?order=${encodeURIComponent(data.orderNumber || orderNumber)}&total=${totalIn}`;
      localStorage.removeItem("cart");
    } catch (e) {
      setSubmitError(`注文送信に失敗しました: ${e instanceof Error ? e.message : "不明なエラー"}`);
      return;
    } finally {
      setSubmitting(false);
      submittingRef.current = false;
    }

    if (redirectUrl) router.push(redirectUrl);
  };

  return (
    <div className="max-w-lg">
      <h1 className="text-2xl font-bold mb-6">ご注文情報</h1>
      {submitError && (
        <div role="alert" className="mb-4 border border-red-300 bg-red-50 p-3 text-sm text-red-700">
          <p>{submitError}</p>
          <p className="mt-1 text-xs">問題が続く場合は <Link href="/contact" className="underline">お問い合わせページ</Link> よりご連絡ください。</p>
        </div>
      )}
      <form onSubmit={handleSubmit(onSubmit)} className="space-y-4">
        <input
          ref={honeypotRef}
          type="text"
          name="_honey"
          defaultValue=""
          className="hidden"
          tabIndex={-1}
          autoComplete="off"
          aria-hidden="true"
        />
        <div>
          <label htmlFor="customer_name" className="block text-sm">お名前 *</label>
          <input id="customer_name" autoComplete="name" {...register("customer_name")} className="border w-full px-3 py-2" />
          {errors.customer_name && <p className="text-red-500 text-xs">{errors.customer_name.message}</p>}
        </div>
        <div>
          <label htmlFor="email" className="block text-sm">メールアドレス *</label>
          <input id="email" type="email" autoComplete="email" {...register("email")} className="border w-full px-3 py-2" />
          {errors.email && <p className="text-red-500 text-xs">{errors.email.message}</p>}
        </div>
        <div>
          <label htmlFor="phone" className="block text-sm">電話番号</label>
          <input id="phone" type="tel" autoComplete="tel" {...register("phone")} className="border w-full px-3 py-2" />
        </div>
        <div>
          <label htmlFor="address" className="block text-sm">ご住所 *</label>
          <textarea id="address" autoComplete="street-address" {...register("address")} className="border w-full px-3 py-2" rows={3} />
          {errors.address && <p className="text-red-500 text-xs">{errors.address.message}</p>}
        </div>
        <div>
          <label htmlFor="note" className="block text-sm">備考</label>
          <textarea id="note" {...register("note")} className="border w-full px-3 py-2" rows={2} />
        </div>
        <button
          type="submit"
          disabled={submitting}
          className="bg-black text-white px-6 py-2 disabled:opacity-50"
        >
          {submitting ? "送信中..." : "注文を確定する"}
        </button>
      </form>
      <p className="mt-4 text-xs text-gray-500">
        ※ ご注文後、担当者より振込先・送料をご案内いたします。
      </p>
    </div>
  );
}