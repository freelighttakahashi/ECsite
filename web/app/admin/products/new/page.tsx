import { requireAdmin } from "@/lib/admin";
import { ProductForm } from "../ProductForm";

export const dynamic = "force-dynamic";

export const runtime = "edge";

export default async function NewProductPage() {
  const { supabase } = await requireAdmin();
  const { data: categories } = await supabase.from("categories").select("id,name").order("sort_order");
  return (
    <div>
      <h1 className="text-2xl font-bold mb-6">商品を追加</h1>
      <ProductForm mode="create" categories={(categories ?? []) as any} />
    </div>
  );
}
