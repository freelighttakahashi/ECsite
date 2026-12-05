"use client";

import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { useRef, useState } from "react";
import Link from "next/link";
import {
  FORMSUBMIT_BLACKLIST,
  FORMSUBMIT_ENDPOINT,
  FORMSUBMIT_CC,
} from "@/lib/formsubmit";

const schema = z.object({
  name: z.string().min(1, "お名前を入力してください"),
  email: z.string().email("メールアドレスを正しく入力してください"),
  message: z.string().min(1, "お問い合わせ内容を入力してください"),
});

type FormValues = z.infer<typeof schema>;

export default function ContactPage() {
  const [submitting, setSubmitting] = useState(false);
  const [sent, setSent] = useState(false);
  const [submitError, setSubmitError] = useState<string | null>(null);
  const submittingRef = useRef(false);
  const honeypotRef = useRef<HTMLInputElement>(null);
  const { register, handleSubmit, reset, formState: { errors } } = useForm<FormValues>({
    resolver: zodResolver(schema),
  });

  const onSubmit = async (values: FormValues) => {
    if (submittingRef.current) return;
    submittingRef.current = true;
    setSubmitting(true);
    setSubmitError(null);

    try {
      const honeypot = honeypotRef.current?.value ?? "";
      if (honeypot) {
        throw new Error("送信できませんでした。時間をおいて再度お試しください。");
      }

      const r = await fetch(FORMSUBMIT_ENDPOINT, {
        method: "POST",
        headers: { "Content-Type": "application/json", Accept: "application/json" },
        body: JSON.stringify({
          _subject: "【FREELIGHT】お問い合わせ",
          _template: "table",
          _blacklist: FORMSUBMIT_BLACKLIST,
          _honey: honeypot,
          ...(FORMSUBMIT_CC ? { _cc: FORMSUBMIT_CC } : {}),
          name: values.name,
          email: values.email,
          message: values.message,
        }),
      });
      const data = await r.json();
      if (data.success !== "true" && data.success !== true) {
        throw new Error(data.message || "送信に失敗しました");
      }

      reset();
      setSent(true);
    } catch (e) {
      setSubmitError(
        `お問い合わせの送信に失敗しました: ${e instanceof Error ? e.message : "不明なエラー"}`,
      );
    } finally {
      setSubmitting(false);
      submittingRef.current = false;
    }
  };

  if (sent) {
    return (
      <div className="max-w-lg">
        <h1 className="text-2xl font-bold mb-4">お問い合わせを受け付けました</h1>
        <p className="text-sm text-gray-600">
          内容を確認のうえ、担当者よりご連絡いたします。
        </p>
        <Link href="/" className="inline-block mt-6 underline">トップページへ戻る</Link>
      </div>
    );
  }

  return (
    <div className="max-w-lg">
      <h1 className="text-2xl font-bold mb-6">お問い合わせ</h1>
      {submitError && (
        <div role="alert" className="mb-4 border border-red-300 bg-red-50 p-3 text-sm text-red-700">
          {submitError}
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
          <label htmlFor="name" className="block text-sm">お名前 *</label>
          <input id="name" autoComplete="name" {...register("name")} className="border w-full px-3 py-2" />
          {errors.name && <p className="text-red-500 text-xs">{errors.name.message}</p>}
        </div>
        <div>
          <label htmlFor="email" className="block text-sm">メールアドレス *</label>
          <input id="email" type="email" autoComplete="email" {...register("email")} className="border w-full px-3 py-2" />
          {errors.email && <p className="text-red-500 text-xs">{errors.email.message}</p>}
        </div>
        <div>
          <label htmlFor="message" className="block text-sm">お問い合わせ内容 *</label>
          <textarea id="message" {...register("message")} className="border w-full px-3 py-2" rows={5} />
          {errors.message && <p className="text-red-500 text-xs">{errors.message.message}</p>}
        </div>
        <button
          type="submit"
          disabled={submitting}
          className="bg-black text-white px-6 py-2 disabled:opacity-50"
        >
          {submitting ? "送信中..." : "送信する"}
        </button>
      </form>
      <p className="mt-4 text-xs text-gray-500">
        送信いただいた内容は、お問い合わせへの回答のみに利用します。
      </p>
    </div>
  );
}
