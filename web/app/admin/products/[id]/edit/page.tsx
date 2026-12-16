import { notFound } from "next/navigation";
import { requireAdmin } from "@/lib/admin";
import { ProductForm } from "../../ProductForm";

export const dynamic = "force-dynamic";

export const runtime = "edge";

export default async function EditProductPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const { supabase } = await requireAdmin();
  const [{ data: categories }, { data: product }] = await Promise.all([
    supabase.from("categories").select("id,name").order("sort_order"),
    supabase.from("products").select("id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published").eq("id", Number(id)).maybeSingle(),
  ]);
  if (!product) notFound();

  return (
    <div>
      <h1 className="text-2xl font-bold mb-6">商品を編集</h1>
      <ProductForm mode="edit" categories={(categories ?? []) as any} product={product as any} />
    </div>
  );
}
