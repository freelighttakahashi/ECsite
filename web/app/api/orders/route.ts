import { NextResponse } from "next/server";
import { createServiceRoleClient } from "@/lib/supabase/server";

export const runtime = "edge";
export const dynamic = "force-dynamic";

type OrderItemInput = { id: number | string; qty: number };

function bad(message: string, status = 400) {
  return NextResponse.json({ ok: false, message }, { status });
}

export async function POST(req: Request) {
  try {
    const body = await req.json();
    const order = body?.order ?? body;

    const customerName = String(order?.customerName ?? "").trim();
    const email = String(order?.email ?? "").trim();
    const phone = String(order?.phone ?? "").trim();
    const address = String(order?.address ?? "").trim();
    const note = String(order?.note ?? "").trim();
    const honeypot = String(order?.honeypot ?? "");
    const items = Array.isArray(order?.items) ? (order.items as OrderItemInput[]) : [];

    if (honeypot) return bad("送信できませんでした。", 400);
    if (!customerName || !email || !address) return bad("注文情報が不足しています。", 400);
    if (items.length === 0) return bad("カートに商品がありません。", 400);

    const normalizedItems = items.map((it) => ({
      id: Number(it.id),
      qty: Number(it.qty),
    }));
    if (normalizedItems.some((it) => !Number.isFinite(it.id) || !Number.isFinite(it.qty) || it.qty <= 0)) {
      return bad("商品情報が不正です。", 400);
    }

    const orderNumber = String(order?.orderNumber ?? "").trim() || `FL-${Date.now()}`;
    const supabase = createServiceRoleClient();
    const { data, error } = await supabase.rpc("create_order", {
      payload: {
        order_number: orderNumber,
        customer_name: customerName,
        email,
        phone,
        address,
        note,
        items: normalizedItems,
      },
    });

    if (error) {
      const msg = error.message || "注文に失敗しました。";
      if (msg.includes("STOCK_SHORTAGE")) return bad("在庫が不足している商品があります。カートを確認してください。", 409);
      if (msg.includes("PRODUCT_NOT_FOUND")) return bad("商品が見つかりませんでした。カートを確認してください。", 400);
      if (msg.includes("INVALID_ORDER")) return bad("注文内容が不正です。", 400);
      return bad("注文処理に失敗しました。時間をおいて再度お試しください。", 500);
    }

    const result = (data ?? {}) as { order_number?: string; total_incl_tax?: number };
    return NextResponse.json({
      ok: true,
      orderNumber: result.order_number ?? orderNumber,
      totalInclTax: result.total_incl_tax,
    });
  } catch {
    return bad("注文処理に失敗しました。時間をおいて再度お試しください。", 500);
  }
}
