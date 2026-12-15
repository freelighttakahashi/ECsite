import { createPublicServerClient } from "@/lib/supabase/server";
import type { Category, Product } from "@/lib/product-shared";

export type { Category, Product } from "@/lib/product-shared";
export { isLowStock, isSoldOut } from "@/lib/product-shared";

type ProductRow = {
  id: number;
  title: string;
  description_html: string | null;
  category_id: number;
  price_ex_tax: number;
  price_incl_tax: number;
  stock: number | null;
  is_new: boolean;
  images: string[] | null;
  is_published: boolean;
  categories?: { id: number; name: string; slug: string | null; sort_order: number } | { id: number; name: string; slug: string | null; sort_order: number }[] | null;
};

function normalizeCategory(row: ProductRow): { id: number; name: string; slug: string | null; sort_order: number } | null {
  const c = row.categories;
  if (!c) return null;
  if (Array.isArray(c)) return c[0] ?? null;
  return c;
}

function toProduct(row: ProductRow): Product {
  const cat = normalizeCategory(row);
  return {
    id: Number(row.id),
    title: row.title,
    description_html: row.description_html ?? "",
    category_id: Number(row.category_id),
    category: cat?.name ?? "",
    price_ex_tax: Number(row.price_ex_tax),
    price_incl_tax: Number(row.price_incl_tax),
    is_new: Boolean(row.is_new),
    images: Array.isArray(row.images) ? row.images.filter(Boolean) : [],
    stock: row.stock === null || row.stock === undefined ? null : Number(row.stock),
  };
}

const PRODUCT_SELECT = "id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published,categories(id,name,slug,sort_order)";

export async function getCategories(): Promise<Category[]> {
  const supabase = createPublicServerClient();
  const { data, error } = await supabase
    .from("categories")
    .select("id,name,slug,sort_order")
    .order("sort_order", { ascending: true });
  if (error) throw new Error(`categories fetch failed: ${error.message}`);
  return (data ?? []).map((c) => ({
    id: String(c.id),
    name: c.name,
    slug: c.slug,
    sort_order: c.sort_order ?? 0,
  }));
}

export async function getProducts(): Promise<Product[]> {
  const supabase = createPublicServerClient();
  const { data, error } = await supabase
    .from("products")
    .select(PRODUCT_SELECT)
    .eq("is_published", true)
    .order("id", { ascending: false });
  if (error) throw new Error(`products fetch failed: ${error.message}`);
  return ((data ?? []) as unknown as ProductRow[]).map(toProduct);
}

export async function getProduct(id: string | number): Promise<Product | undefined> {
  const supabase = createPublicServerClient();
  const { data, error } = await supabase
    .from("products")
    .select(PRODUCT_SELECT)
    .eq("id", Number(id))
    .eq("is_published", true)
    .maybeSingle();
  if (error) throw new Error(`product fetch failed: ${error.message}`);
  return data ? toProduct(data as unknown as ProductRow) : undefined;
}

export async function getProductsByCategory(categoryId: string | number): Promise<Product[]> {
  const supabase = createPublicServerClient();
  const { data, error } = await supabase
    .from("products")
    .select(PRODUCT_SELECT)
    .eq("category_id", Number(categoryId))
    .eq("is_published", true)
    .order("id", { ascending: false });
  if (error) throw new Error(`category products fetch failed: ${error.message}`);
  return ((data ?? []) as unknown as ProductRow[]).map(toProduct);
}
