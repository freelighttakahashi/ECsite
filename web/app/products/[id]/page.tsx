import { getProduct, isLowStock, isSoldOut, products } from "@/lib/products";
import Link from "next/link";
import { notFound } from "next/navigation";
import ProductGallery from "./ProductGallery";

export function generateStaticParams() {
  return products.map((p) => ({ id: String(p.id) }));
}

export default async function ProductPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const product = getProduct(id);
  if (!product) notFound();

  return (
    <div className="grid md:grid-cols-2 gap-8">
      <div>
        <ProductGallery images={product.images ?? []} title={product.title} />
      </div>
      <div>
        <h1 className="text-2xl font-bold">{product.title}</h1>
        <p className="mt-2 text-sm text-gray-500">Category: {product.category}</p>
        <div className="mt-4 price-two-line">
          <span className="ex">{product.price_ex_tax.toLocaleString()}円</span>
          <span className="inc">（税込 {product.price_incl_tax.toLocaleString()}円）</span>
        </div>
        {!isSoldOut(product) && isLowStock(product) && (
          <p className="mt-3 text-sm font-bold text-amber-700">残りわずか</p>
        )}
        <div
          className="mt-6 prose prose-sm"
          dangerouslySetInnerHTML={{ __html: product.description_html ?? "" }}
        />
        {isSoldOut(product) ? (
          <div className="mt-6">
            <p className="inline-block border border-gray-400 px-6 py-2 text-sm font-bold tracking-widest text-gray-700">
              SOLD OUT
            </p>
            <p className="mt-2 text-xs text-gray-500">現在この商品は売り切れです。</p>
          </div>
        ) : (
          <form action="/cart" method="get" className="mt-6">
            <input type="hidden" name="add" value={product.id} />
            <label className="block mb-2">
              数量:
              <input
                type="number"
                name="qty"
                defaultValue={1}
                min={1}
                className="border ml-2 w-20 px-2 py-1"
              />
            </label>
            <button type="submit" className="bg-black text-white px-6 py-2">
              カートに入れる
            </button>
          </form>
        )}
        <p className="mt-4 text-xs text-gray-500">
          <Link href="/legal" className="underline">特定商取引法に基づく表記</Link>
        </p>
      </div>
    </div>
  );
}