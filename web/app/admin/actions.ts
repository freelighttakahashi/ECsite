"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { requireAdmin } from "@/lib/admin";

function parseIntOrNull(v: FormDataEntryValue | null): number | null {
  const s = String(v ?? "").trim();
  if (s === "") return null;
  const n = Number(s);
  if (!Number.isFinite(n) || n < 0) throw new Error("在庫数は0以上の整数、または空欄にしてください。");
  return Math.floor(n);
}

export async function signOutAction() {
  const { supabase } = await requireAdmin();
  await supabase.auth.signOut();
  redirect("/admin/login");
}

export async function updateStockAction(formData: FormData) {
  const { supabase } = await requireAdmin();
  const id = Number(formData.get("id"));
  const stock = parseIntOrNull(formData.get("stock"));
  if (!Number.isFinite(id)) throw new Error("商品IDが不正です。");

  const { error } = await supabase.from("products").update({ stock }).eq("id", id);
  if (error) throw new Error(`在庫更新に失敗しました: ${error.message}`);
  revalidatePath("/admin/inventory");
  revalidatePath("/");
}

export async function deleteProductAction(formData: FormData) {
  const { supabase } = await requireAdmin();
  const id = Number(formData.get("id"));
  if (!Number.isFinite(id)) throw new Error("商品IDが不正です。");
  const { error } = await supabase.from("products").delete().eq("id", id);
  if (error) throw new Error(`削除に失敗しました: ${error.message}`);
  revalidatePath("/admin/inventory");
  revalidatePath("/");
}

export async function upsertProductAction(formData: FormData) {
  const { supabase } = await requireAdmin();
  const mode = String(formData.get("mode") || "create");
  const id = Number(formData.get("id"));
  const title = String(formData.get("title") || "").trim();
  const description_html = String(formData.get("description_html") || "");
  const category_id = Number(formData.get("category_id"));
  const price_ex_tax = Number(formData.get("price_ex_tax"));
  const price_incl_tax = Number(formData.get("price_incl_tax"));
  const stock = parseIntOrNull(formData.get("stock"));
  const is_new = formData.get("is_new") === "on";
  const is_published = formData.get("is_published") === "on";
  const imagesRaw = String(formData.get("images") || "");
  const images = imagesRaw.split(/\n|;/).map((s) => s.trim()).filter(Boolean);

  if (!title) throw new Error("商品名は必須です。");
  if (!Number.isFinite(id) || id <= 0) throw new Error("商品IDは正の数値で入力してください。");
  if (!Number.isFinite(category_id)) throw new Error("カテゴリを選択してください。");
  if (!Number.isFinite(price_ex_tax) || price_ex_tax < 0) throw new Error("税抜価格が不正です。");
  if (!Number.isFinite(price_incl_tax) || price_incl_tax < 0) throw new Error("税込価格が不正です。");

  const payload = {
    id,
    title,
    description_html,
    category_id,
    price_ex_tax: Math.floor(price_ex_tax),
    price_incl_tax: Math.floor(price_incl_tax),
    stock,
    is_new,
    is_published,
    images,
  };

  const q = mode === "edit"
    ? supabase.from("products").update(payload).eq("id", id)
    : supabase.from("products").insert(payload);

  const { error } = await q;
  if (error) throw new Error(`保存に失敗しました: ${error.message}`);

  revalidatePath("/admin/inventory");
  revalidatePath("/");
  revalidatePath(`/products/${id}`);
  redirect("/admin/inventory");
}
