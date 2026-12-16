"use server";

import { revalidatePath } from "next/cache";
import { requireAdmin } from "@/lib/admin";
import { ORDER_STATUS_OPTIONS, type OrderStatus } from "@/lib/orders";

function isOrderStatus(value: string): value is OrderStatus {
  return ORDER_STATUS_OPTIONS.some((s) => s.value === value);
}

export async function updateOrderStatusAction(formData: FormData) {
  const { supabase } = await requireAdmin();
  const id = String(formData.get("id") ?? "").trim();
  const status = String(formData.get("status") ?? "").trim();

  if (!id) throw new Error("注文IDが不正です。");
  if (!isOrderStatus(status)) throw new Error("ステータスが不正です。");

  const { error } = await supabase.from("orders").update({ status }).eq("id", id);
  if (error) throw new Error(`注文ステータスの更新に失敗しました: ${error.message}`);

  revalidatePath("/admin/orders");
  revalidatePath(`/admin/orders/${id}`);
}
