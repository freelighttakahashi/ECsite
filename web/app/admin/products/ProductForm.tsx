import { upsertProductAction } from "../actions";

type Category = { id: number; name: string };
type Product = {
  id: number;
  title: string;
  description_html: string;
  category_id: number;
  price_ex_tax: number;
  price_incl_tax: number;
  stock: number | null;
  is_new: boolean;
  images: string[];
  is_published: boolean;
};

export function ProductForm({
  mode,
  categories,
  product,
}: {
  mode: "create" | "edit";
  categories: Category[];
  product?: Product;
}) {
  return (
    <form action={upsertProductAction} className="space-y-4 max-w-2xl">
      <input type="hidden" name="mode" value={mode} />

      <div>
        <label className="block text-sm mb-1">商品ID *</label>
        <input name="id" type="number" defaultValue={product?.id ?? ""} readOnly={mode === "edit"} className="border w-full px-3 py-2 bg-white" required />
        <p className="text-xs text-gray-500 mt-1">既存IDを維持します。新規は未使用の数値IDを指定してください。</p>
      </div>

      <div>
        <label className="block text-sm mb-1">商品名 *</label>
        <input name="title" defaultValue={product?.title ?? ""} className="border w-full px-3 py-2" required />
      </div>

      <div>
        <label className="block text-sm mb-1">カテゴリ *</label>
        <select name="category_id" defaultValue={product?.category_id ?? ""} className="border w-full px-3 py-2" required>
          <option value="">選択してください</option>
          {categories.map((c) => (
            <option key={c.id} value={c.id}>{c.name}</option>
          ))}
        </select>
      </div>

      <div className="grid grid-cols-2 gap-4">
        <div>
          <label className="block text-sm mb-1">税抜価格 *</label>
          <input name="price_ex_tax" type="number" min={0} defaultValue={product?.price_ex_tax ?? ""} className="border w-full px-3 py-2" required />
        </div>
        <div>
          <label className="block text-sm mb-1">税込価格 *</label>
          <input name="price_incl_tax" type="number" min={0} defaultValue={product?.price_incl_tax ?? ""} className="border w-full px-3 py-2" required />
        </div>
      </div>

      <div>
        <label className="block text-sm mb-1">在庫数（空欄=管理対象外）</label>
        <input name="stock" type="number" min={0} defaultValue={product?.stock ?? ""} className="border w-full px-3 py-2" />
        <p className="text-xs text-gray-500 mt-1">0=売切れ、1〜3=残りわずか、4以上=在庫あり。</p>
      </div>

      <div>
        <label className="block text-sm mb-1">画像URL（1行に1つ、または ; 区切り）</label>
        <textarea name="images" defaultValue={(product?.images ?? []).join("\n")} className="border w-full px-3 py-2" rows={5} />
      </div>

      <div>
        <label className="block text-sm mb-1">商品説明HTML</label>
        <textarea name="description_html" defaultValue={product?.description_html ?? ""} className="border w-full px-3 py-2 font-mono text-xs" rows={12} />
      </div>

      <div className="flex gap-6">
        <label className="flex items-center gap-2 text-sm">
          <input type="checkbox" name="is_new" defaultChecked={product?.is_new ?? false} />
          NEW表示
        </label>
        <label className="flex items-center gap-2 text-sm">
          <input type="checkbox" name="is_published" defaultChecked={product?.is_published ?? true} />
          公開する
        </label>
      </div>

      <div className="flex gap-3">
        <button type="submit" className="bg-black text-white px-6 py-2">{mode === "edit" ? "更新する" : "登録する"}</button>
        <a href="/admin/inventory" className="border px-6 py-2">戻る</a>
      </div>
    </form>
  );
}
