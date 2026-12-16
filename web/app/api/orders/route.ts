import { NextResponse } from "next/server";
import { createServiceRoleClient } from "@/lib/supabase/server";
import { FORMSUBMIT_BLACKLIST, FORMSUBMIT_CC, FORMSUBMIT_ENDPOINT } from "@/lib/formsubmit";

export const runtime = "edge";
export const dynamic = "force-dynamic";

type OrderItemInput = { id: number | string; qty: number };
type OrderItemDetail = {
  id?: number | string;
  title?: string;
  qty?: number;
  price_ex_tax?: number;
  price_incl_tax?: number;
  subtotal_ex_tax?: number;
  subtotal_incl_tax?: number;
};

function bad(message: string, status = 400) {
  return NextResponse.json({ ok: false, message }, { status });
}

function yen(n: number | undefined) {
  return typeof n === "number" && Number.isFinite(n) ? `${n.toLocaleString()}円` : "-";
}

function getOrderMailConfig() {
  const apiKey = process.env.RESEND_API_KEY?.trim();
  const from = process.env.ORDER_MAIL_FROM?.trim();
  const replyTo = process.env.ORDER_MAIL_REPLY_TO?.trim();
  if (!apiKey || !from) return null;
  return { apiKey, from, replyTo: replyTo || undefined };
}

function buildItemLines(itemDetails: OrderItemDetail[]) {
  if (itemDetails.length === 0) return "-（明細情報なし）";
  return itemDetails
    .map((it) => {
      const title = String(it.title ?? `商品ID:${it.id ?? "-"}`);
      const qty = Number(it.qty ?? 0);
      const ex = yen(it.price_ex_tax);
      const incl = yen(it.price_incl_tax);
      const subEx = yen(it.subtotal_ex_tax);
      const subIncl = yen(it.subtotal_incl_tax);
      return `- ${title} (ID:${it.id ?? "-"}) / 数量:${qty} / 単価(税抜):${ex} / 単価(税込):${incl} / 小計(税抜):${subEx} / 小計(税込):${subIncl}`;
    })
    .join("\n");
}

async function notifyShopOrder(params: {
  orderNumber: string;
  customerName: string;
  email: string;
  phone: string;
  address: string;
  note: string;
  itemDetails: OrderItemDetail[];
  totalExTax?: number;
  totalInclTax?: number;
}) {
  const itemLines = buildItemLines(params.itemDetails);

  const message = [
    `注文番号: ${params.orderNumber}`,
    "",
    "【お客様情報】",
    `お名前: ${params.customerName}`,
    `メール: ${params.email}`,
    `電話番号: ${params.phone || "-"}`,
    `住所: ${params.address}`,
    `備考: ${params.note || "-"}`,
    "",
    "【注文内容】",
    itemLines,
    "",
    `合計(税抜): ${yen(params.totalExTax)}`,
    `合計(税込): ${yen(params.totalInclTax)}`,
  ].join("\n");

  const payload: Record<string, string> = {
    _subject: `【FREELIGHT】新規注文 ${params.orderNumber}`,
    _template: "table",
    _blacklist: FORMSUBMIT_BLACKLIST,
    _captcha: "false",
    order_number: params.orderNumber,
    customer_name: params.customerName,
    email: params.email,
    phone: params.phone || "-",
    address: params.address,
    note: params.note || "-",
    order_items: itemLines,
    total_ex_tax: yen(params.totalExTax),
    total_incl_tax: yen(params.totalInclTax),
    message,
  };
  if (FORMSUBMIT_CC) payload._cc = FORMSUBMIT_CC;

  const res = await fetch(FORMSUBMIT_ENDPOINT, {
    method: "POST",
    headers: { "Content-Type": "application/json", Accept: "application/json" },
    body: JSON.stringify(payload),
  });
  const data = await res.json().catch(() => ({}));
  const ok = data?.success === "true" || data?.success === true;
  if (!res.ok || !ok) {
    throw new Error(data?.message || `通知送信に失敗しました (${res.status})`);
  }
}

async function notifyCustomerOrder(params: {
  orderNumber: string;
  customerName: string;
  email: string;
  phone: string;
  address: string;
  note: string;
  itemDetails: OrderItemDetail[];
  totalExTax?: number;
  totalInclTax?: number;
}) {
  const mail = getOrderMailConfig();
  if (!mail) {
    return { sent: false, skipped: true as const, reason: "RESEND_API_KEY / ORDER_MAIL_FROM が未設定" };
  }

  const itemLines = buildItemLines(params.itemDetails);
  const subject = `【FREELIGHT】ご注文を受け付けました（${params.orderNumber}）`;
  const text = [
    `${params.customerName} 様`,
    "",
    "この度はFREELIGHT ONLINE STOREをご利用いただきありがとうございます。",
    "以下の内容でご注文を受け付けました（本メールは自動送信です）。",
    "",
    `ご注文番号: ${params.orderNumber}`,
    "",
    "【今後のご案内】",
    "・5営業日以内に送料を確認のうえ、送料込みの合計金額と振込先を記載したメールをお送りします。",
    "・7日を過ぎてもご案内メールが届かない場合は、迷惑メールフォルダをご確認ください。",
    "・確認後も見当たらない場合は、お手数ですがご注文番号・お名前を記載のうえ、お問い合わせページよりご連絡ください。",
    "",
    "※本メールはご注文受付のご案内です。ご入金確認後に発送手続きを行います。",
    "",
    "【ご注文内容】",
    itemLines,
    "",
    `商品合計(税抜): ${yen(params.totalExTax)}`,
    `商品合計(税込): ${yen(params.totalInclTax)}`,
    "※送料は別途ご案内いたします。",
    "",
    "【お届け先・ご連絡先】",
    `お名前: ${params.customerName}`,
    `メールアドレス: ${params.email}`,
    `電話番号: ${params.phone || "-"}`,
    `住所: ${params.address}`,
    `備考: ${params.note || "-"}`,
    "",
    "――――――――――",
    "FREELIGHT ONLINE STORE",
  ].join("\n");

  const res = await fetch("https://api.resend.com/emails", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${mail.apiKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      from: mail.from,
      to: [params.email],
      ...(mail.replyTo ? { reply_to: mail.replyTo } : {}),
      subject,
      text,
    }),
  });

  const data = await res.json().catch(() => ({}));
  if (!res.ok) {
    throw new Error(data?.message || `顧客向け自動返信の送信に失敗しました (${res.status})`);
  }
  return { sent: true as const, skipped: false as const };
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
    const itemDetails = Array.isArray(order?.itemDetails) ? (order.itemDetails as OrderItemDetail[]) : [];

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

    const result = (data ?? {}) as { order_number?: string; total_ex_tax?: number; total_incl_tax?: number };
    const finalOrderNumber = result.order_number ?? orderNumber;

    let notificationSent = false;
    let notificationError: string | undefined;
    try {
      await notifyShopOrder({
        orderNumber: finalOrderNumber,
        customerName,
        email,
        phone,
        address,
        note,
        itemDetails,
        totalExTax: result.total_ex_tax,
        totalInclTax: result.total_incl_tax,
      });
      notificationSent = true;
    } catch (e) {
      notificationError = e instanceof Error ? e.message : "通知送信に失敗しました";
      console.error("[order-notify] failed", { orderNumber: finalOrderNumber, error: notificationError });
    }

    let customerNotificationSent = false;
    let customerNotificationSkipped = false;
    let customerNotificationError: string | undefined;
    try {
      const r = await notifyCustomerOrder({
        orderNumber: finalOrderNumber,
        customerName,
        email,
        phone,
        address,
        note,
        itemDetails,
        totalExTax: result.total_ex_tax,
        totalInclTax: result.total_incl_tax,
      });
      customerNotificationSent = r.sent;
      customerNotificationSkipped = r.skipped;
    } catch (e) {
      customerNotificationError = e instanceof Error ? e.message : "顧客向け自動返信の送信に失敗しました";
      console.error("[order-customer-notify] failed", { orderNumber: finalOrderNumber, error: customerNotificationError });
    }

    return NextResponse.json({
      ok: true,
      orderNumber: finalOrderNumber,
      totalInclTax: result.total_incl_tax,
      notificationSent,
      customerNotificationSent,
      customerNotificationSkipped,
      ...(notificationError ? { notificationError } : {}),
      ...(customerNotificationError ? { customerNotificationError } : {}),
    });
  } catch {
    return bad("注文処理に失敗しました。時間をおいて再度お試しください。", 500);
  }
}
