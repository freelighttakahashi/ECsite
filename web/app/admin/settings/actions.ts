"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { requireAdmin } from "@/lib/admin";
import {
  CUSTOMER_ORDER_REPLY_DEFAULT_BODY,
  CUSTOMER_ORDER_REPLY_DEFAULT_SUBJECT,
  CUSTOMER_ORDER_REPLY_KEY,
} from "@/lib/mail-settings";

export async function saveCustomerOrderReplySettingsAction(formData: FormData) {
  const { supabase } = await requireAdmin();

  const subject = String(formData.get("subject") ?? "").trim();
  const body = String(formData.get("body") ?? "").trim();

  if (!subject) throw new Error("件名を入力してください。");
  if (!body) throw new Error("本文を入力してください。");

  const { error } = await supabase.from("mail_settings").upsert({
    key: CUSTOMER_ORDER_REPLY_KEY,
    subject,
    body,
    updated_at: new Date().toISOString(),
  });

  if (error) throw new Error(`メール設定の保存に失敗しました: ${error.message}`);

  revalidatePath("/admin/settings");
  redirect("/admin/settings?saved=1");
}

export async function resetCustomerOrderReplySettingsAction() {
  const { supabase } = await requireAdmin();

  const { error } = await supabase.from("mail_settings").upsert({
    key: CUSTOMER_ORDER_REPLY_KEY,
    subject: CUSTOMER_ORDER_REPLY_DEFAULT_SUBJECT,
    body: CUSTOMER_ORDER_REPLY_DEFAULT_BODY,
    updated_at: new Date().toISOString(),
  });

  if (error) throw new Error(`メール設定の初期化に失敗しました: ${error.message}`);

  revalidatePath("/admin/settings");
  redirect("/admin/settings?reset=1");
}
