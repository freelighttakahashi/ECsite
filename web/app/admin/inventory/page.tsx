import Link from "next/link";
import { requireAdmin } from "@/lib/admin";
import { deleteProductAction, signOutAction, updateStockAction } from "../actions";
import { DeleteProductButton } from "../DeleteProductButton";
import { AdminNav } from "../AdminNav";

export const runtime = "edge";
export const dynamic = "force-dynamic";

function stockLabel(stock: number | null) {
  if (stock === null) return "管理対象外(販売可)";
  if (stock === 0) return "売切れ";
  if (stock <= 3) return `残りわずか (${stock})`;
  return `在庫あり (${stock})`;
}

export default async function AdminPage() {
  const { supabase, profile } = await requireAdmin();

  const { data: products, error } = await supabase
    .from("products")
    .select("id,title,category_id,price_ex_tax,price_incl_tax,stock,is_new,is_published,categories(name)")
    .order("id", { ascending: false });

  if (error) throw new Error(error.message);

  return (
    <div>
      <div className="flex items-center justify-between gap-4 mb-6">
        <div>
          <h1 className="text-2xl font-bold">管理画面</h1>
          <p className="text-sm text-gray-600 mt-1">ログイン中: {profile.display_name ?? profile.role}</p>
        </div>
        <div className="flex items-center gap-3">
          <Link href="/admin/products/new" className="bg-black text-white px-4 py-2 text-sm">商品を追加</Link>
          <form action={signOutAction}>
            <button type="submit" className="border px-4 py-2 text-sm">ログアウト</button>
          </form>
        </div>
      </div>

      <AdminNav current="inventory" />

      <p className="text-sm text-gray-600 mb-4">
        在庫数は実数で保存されます。空欄にすると「在庫管理対象外（常に販売可）」になります。0で売切れ、1〜3で残りわずか表示です。
      </p>

      <div className="overflow-x-auto">
        <table className="w-full text-sm border-collapse">
          <thead>
            <tr className="border-b text-left">
              <th className="py-2 pr-2">ID</th>
              <th className="py-2 pr-2">商品名</th>
              <th className="py-2 pr-2">カテゴリ</th>
              <th className="py-2 pr-2">価格(税込)</th>
              <th className="py-2 pr-2">公開</th>
              <th className="py-2 pr-2">在庫</th>
              <th className="py-2 pr-2">操作</th>
            </tr>
          </thead>
          <tbody>
            {(products ?? []).map((p: any) => {
              const categoryName = Array.isArray(p.categories) ? p.categories[0]?.name : p.categories?.name;
              return (
                <tr key={p.id} className="border-b align-top">
                  <td className="py-2 pr-2 whitespace-nowrap">{p.id}</td>
                  <td className="py-2 pr-2 min-w-[220px]">
                    <div className="font-medium">{p.title}</div>
                    <div className="text-xs text-gray-500">{stockLabel(p.stock)}</div>
                    {p.is_new && <span className="text-xs text-orange-600">NEW</span>}
                  </td>
                  <td className="py-2 pr-2 whitespace-nowrap">{categoryName ?? p.category_id}</td>
                  <td className="py-2 pr-2 whitespace-nowrap">{Number(p.price_incl_tax).toLocaleString()}円</td>
                  <td className="py-2 pr-2">{p.is_published ? "公開" : "非公開"}</td>
                  <td className="py-2 pr-2">
                    <form action={updateStockAction} className="flex items-center gap-2">
                      <input type="hidden" name="id" value={p.id} />
                      <input
                        name="stock"
                        type="number"
                        min={0}
                        defaultValue={p.stock ?? ""}
                        placeholder="空欄=対象外"
                        className="border px-2 py-1 w-28"
                      />
                      <button type="submit" className="border px-2 py-1">保存</button>
                    </form>
                  </td>
                  <td className="py-2 pr-2 whitespace-nowrap">
                    <div className="flex items-center gap-3">
                      <Link href={`/admin/products/${p.id}/edit`} className="underline">編集</Link>
                      <form action={deleteProductAction}>
                        <input type="hidden" name="id" value={p.id} />
                        <DeleteProductButton title={p.title} />
                      </form>
                    </div>
                  </td>
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>
    </div>
  );
}
