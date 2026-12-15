export type Product = {
  id: number;
  title: string;
  description_html: string;
  category_id: number;
  category: string;
  price_ex_tax: number;
  price_incl_tax: number;
  is_new: boolean;
  images: string[];
  /**
   * 在庫数（DBの実数）。
   * - null: 在庫管理対象外（販売可）
   * - 0: 売切れ
   * - 1以上: 在庫あり（公開表示は 1〜3 を「残りわずか」扱い）
   */
  stock?: number | null;
};

export type Category = {
  id: string;
  name: string;
  slug?: string | null;
  sort_order?: number;
};

export function isSoldOut(product: Pick<Product, "stock"> | undefined | null) {
  if (!product) return false;
  return product.stock === 0;
}

export function isLowStock(product: Pick<Product, "stock"> | undefined | null) {
  if (!product) return false;
  if (typeof product.stock === "number" && product.stock >= 1 && product.stock <= 3) return true;
  return false;
}
