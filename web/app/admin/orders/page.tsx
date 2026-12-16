import Link from "next/link";
import { requireAdmin } from "@/lib/admin";
import { signOutAction } from "../actions";
import { AdminNav } from "../AdminNav";
import { orderStatusLabel } from "@/lib/orders";

export const runtime = "edge";
export const dynamic = "force-dynamic";

function formatDate(value: string | null) {
  if (!value) return "-";
  const d = new Date(value);
  if (Number.isNaN(d.getTime())) return value;
  return d.toLocaleString("ja-JP", { timeZone: "Asia/Tokyo" });
}

export default async function AdminOrdersPage() {
  const { supabase, profile } = await requireAdmin();
  const { data: orders, error } = await supabase
    .from("orders")
    .select("id,order_number,customer_name,email,total_incl_tax,status,created_at,items")
    .order("created_at", { ascending: false })
    .limit(100);

  if (error) throw new Error(error.message);

  return (
    <div>
      <div className="flex items-center justify-between gap-4 mb-6">
        <div>
          <h1 className="text-2xl font-bold">管理画面</h1>
          <p className="text-sm text-gray-600 mt-1">ログイン中: {profile.display_name ?? profile.role}</p>
        </div>
        <div className="flex items-center gap-3">
          <form action={signOutAction}>
            <button type="submit" className="border px-4 py-2 text-sm">ログアウト</button>
          </form>
        </div>
      </div>

      <AdminNav current="orders" />

      <h2 className="text-xl font-bold mb-4">注文一覧</h2>

      <div className="overflow-x-auto">
        <table className="w-full text-sm border-collapse">
          <thead>
            <tr className="border-b text-left">
              <th className="py-2 pr-2">注文日時</th>
              <th className="py-2 pr-2">注文番号</th>
              <th className="py-2 pr-2">氏名</th>
              <th className="py-2 pr-2">メール</th>
              <th className="py-2 pr-2">点数</th>
              <th className="py-2 pr-2">合計(税込)</th>
              <th className="py-2 pr-2">ステータス</th>
              <th className="py-2 pr-2">詳細</th>
            </tr>
          </thead>
          <tbody>
            {(orders ?? []).map((o: any) => {
              const items = Array.isArray(o.items) ? o.items : [];
              const itemCount = items.reduce((sum: number, it: any) => sum + (Number(it?.qty) || 0), 0);
              return (
                <tr key={o.id} className="border-b align-top">
                  <td className="py-2 pr-2 whitespace-nowrap">{formatDate(o.created_at)}</td>
                  <td className="py-2 pr-2 whitespace-nowrap">{o.order_number}</td>
                  <td className="py-2 pr-2">{o.customer_name}</td>
                  <td className="py-2 pr-2">{o.email}</td>
                  <td className="py-2 pr-2 whitespace-nowrap">{itemCount}</td>
                  <td className="py-2 pr-2 whitespace-nowrap">{Number(o.total_incl_tax).toLocaleString()}円</td>
                  <td className="py-2 pr-2 whitespace-nowrap">{orderStatusLabel(o.status)}</td>
                  <td className="py-2 pr-2 whitespace-nowrap">
                    <Link href={`/admin/orders/${o.id}`} className="underline">詳細</Link>
                  </td>
                </tr>
              );
            })}
            {(orders ?? []).length === 0 && (
              <tr>
                <td className="py-4 text-gray-500" colSpan={8}>注文はまだありません。</td>
              </tr>
            )}
          </tbody>
        </table>
      </div>
    </div>
  );
}
