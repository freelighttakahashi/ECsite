import Link from "next/link";
import { notFound } from "next/navigation";
import { requireAdmin } from "@/lib/admin";
import { signOutAction } from "../../actions";
import { AdminNav } from "../../AdminNav";
import { ORDER_STATUS_OPTIONS, orderStatusLabel } from "@/lib/orders";
import { updateOrderStatusAction } from "../actions";

export const runtime = "edge";
export const dynamic = "force-dynamic";

function formatDate(value: string | null) {
  if (!value) return "-";
  const d = new Date(value);
  if (Number.isNaN(d.getTime())) return value;
  return d.toLocaleString("ja-JP", { timeZone: "Asia/Tokyo" });
}

function yen(value: unknown) {
  const n = Number(value);
  return Number.isFinite(n) ? `${n.toLocaleString()}円` : "-";
}

export default async function AdminOrderDetailPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const { supabase, profile } = await requireAdmin();

  const { data: order, error } = await supabase
    .from("orders")
    .select("*")
    .eq("id", id)
    .maybeSingle();

  if (error) throw new Error(error.message);
  if (!order) notFound();

  const items = Array.isArray(order.items) ? order.items : [];

  return (
    <div>
      <div className="flex items-center justify-between gap-4 mb-6">
        <div>
          <h1 className="text-2xl font-bold">管理画面</h1>
          <p className="text-sm text-gray-600 mt-1">ログイン中: {profile.display_name ?? profile.role}</p>
        </div>
        <div className="flex items-center gap-3">
          <Link href="/admin/orders" className="border px-4 py-2 text-sm">注文一覧へ</Link>
          <form action={signOutAction}>
            <button type="submit" className="border px-4 py-2 text-sm">ログアウト</button>
          </form>
        </div>
      </div>

      <AdminNav current="orders" />

      <div className="max-w-4xl space-y-6">
        <div>
          <h2 className="text-xl font-bold mb-2">注文詳細</h2>
          <p className="text-sm text-gray-600">注文番号: {order.order_number}</p>
        </div>

        <section className="border p-4">
          <h3 className="font-bold mb-3">ステータス</h3>
          <form action={updateOrderStatusAction} className="flex flex-wrap items-center gap-3">
            <input type="hidden" name="id" value={order.id} />
            <select name="status" defaultValue={order.status} className="border px-3 py-2 text-sm">
              {ORDER_STATUS_OPTIONS.map((s) => (
                <option key={s.value} value={s.value}>{s.label}</option>
              ))}
            </select>
            <button type="submit" className="bg-black text-white px-4 py-2 text-sm">更新する</button>
            <span className="text-sm text-gray-600">現在: {orderStatusLabel(order.status)}</span>
          </form>
        </section>

        <section className="border p-4">
          <h3 className="font-bold mb-3">注文情報</h3>
          <dl className="grid grid-cols-1 md:grid-cols-2 gap-x-6 gap-y-2 text-sm">
            <div><dt className="text-gray-500">注文日時</dt><dd>{formatDate(order.created_at)}</dd></div>
            <div><dt className="text-gray-500">更新日時</dt><dd>{formatDate(order.updated_at)}</dd></div>
            <div><dt className="text-gray-500">お名前</dt><dd>{order.customer_name}</dd></div>
            <div><dt className="text-gray-500">メールアドレス</dt><dd>{order.email}</dd></div>
            <div><dt className="text-gray-500">電話番号</dt><dd>{order.phone || "-"}</dd></div>
            <div><dt className="text-gray-500">支払期限</dt><dd>{formatDate(order.payment_deadline)}</dd></div>
            <div className="md:col-span-2"><dt className="text-gray-500">住所</dt><dd className="whitespace-pre-wrap">{order.address}</dd></div>
            <div className="md:col-span-2"><dt className="text-gray-500">備考</dt><dd className="whitespace-pre-wrap">{order.note || "-"}</dd></div>
          </dl>
        </section>

        <section className="border p-4">
          <h3 className="font-bold mb-3">注文明細</h3>
          <div className="overflow-x-auto">
            <table className="w-full text-sm border-collapse">
              <thead>
                <tr className="border-b text-left">
                  <th className="py-2 pr-2">商品ID</th>
                  <th className="py-2 pr-2">商品名</th>
                  <th className="py-2 pr-2">数量</th>
                  <th className="py-2 pr-2">単価(税抜)</th>
                  <th className="py-2 pr-2">単価(税込)</th>
                  <th className="py-2 pr-2">小計(税抜)</th>
                  <th className="py-2 pr-2">小計(税込)</th>
                </tr>
              </thead>
              <tbody>
                {items.map((it: any, idx: number) => (
                  <tr key={`${it?.id ?? "item"}-${idx}`} className="border-b">
                    <td className="py-2 pr-2">{it?.id ?? "-"}</td>
                    <td className="py-2 pr-2">{it?.title ?? "-"}</td>
                    <td className="py-2 pr-2">{it?.qty ?? "-"}</td>
                    <td className="py-2 pr-2">{yen(it?.price_ex_tax)}</td>
                    <td className="py-2 pr-2">{yen(it?.price_incl_tax)}</td>
                    <td className="py-2 pr-2">{yen(it?.subtotal_ex_tax)}</td>
                    <td className="py-2 pr-2">{yen(it?.subtotal_incl_tax)}</td>
                  </tr>
                ))}
                {items.length === 0 && (
                  <tr>
                    <td className="py-4 text-gray-500" colSpan={7}>明細データがありません。</td>
                  </tr>
                )}
              </tbody>
            </table>
          </div>
          <div className="mt-4 text-right text-sm space-y-1">
            <p>合計（税抜）: {yen(order.total_ex_tax)}</p>
            <p className="font-bold">合計（税込）: {yen(order.total_incl_tax)}</p>
          </div>
        </section>
      </div>
    </div>
  );
}
