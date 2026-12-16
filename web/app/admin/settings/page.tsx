import Link from "next/link";
import { requireAdmin } from "@/lib/admin";
import { signOutAction } from "../actions";
import { AdminNav } from "../AdminNav";
import { getCustomerOrderReplyTemplate, MAIL_TEMPLATE_PLACEHOLDERS } from "@/lib/mail-settings";
import { resetCustomerOrderReplySettingsAction, saveCustomerOrderReplySettingsAction } from "./actions";

export const runtime = "edge";
export const dynamic = "force-dynamic";

type Props = {
  searchParams: Promise<{ saved?: string; reset?: string }>;
};

export default async function AdminSettingsPage({ searchParams }: Props) {
  const sp = await searchParams;
  const { supabase, profile } = await requireAdmin();
  const template = await getCustomerOrderReplyTemplate(supabase);

  return (
    <div>
      <div className="flex items-center justify-between gap-4 mb-6">
        <div>
          <h1 className="text-2xl font-bold">管理画面</h1>
          <p className="text-sm text-gray-600 mt-1">ログイン中: {profile.display_name ?? profile.role}</p>
        </div>
        <div className="flex items-center gap-3">
          <Link href="/admin/inventory" className="border px-4 py-2 text-sm">在庫管理へ</Link>
          <form action={signOutAction}>
            <button type="submit" className="border px-4 py-2 text-sm">ログアウト</button>
          </form>
        </div>
      </div>

      <AdminNav current="settings" />

      <div className="max-w-3xl">
        <h2 className="text-xl font-bold mb-2">顧客向け自動返信メール設定</h2>
        <p className="text-sm text-gray-600 mb-4">
          注文受付時にお客様へ送信する自動返信メールの件名と本文を編集できます。
        </p>

        {sp.saved === "1" && (
          <p className="mb-4 border border-green-300 bg-green-50 text-green-800 px-3 py-2 text-sm">
            メール設定を保存しました。
          </p>
        )}
        {sp.reset === "1" && (
          <p className="mb-4 border border-green-300 bg-green-50 text-green-800 px-3 py-2 text-sm">
            メール設定を初期値に戻しました。
          </p>
        )}

        <div className="mb-6 border bg-gray-50 p-4">
          <p className="text-sm font-medium mb-2">使用できるプレースホルダー</p>
          <p className="text-xs text-gray-600 mb-2">
            本文・件名にそのまま貼り付けると、送信時に注文情報へ置き換わります。
          </p>
          <div className="flex flex-wrap gap-2">
            {MAIL_TEMPLATE_PLACEHOLDERS.map((p) => (
              <code key={p.key} className="text-xs bg-white border px-2 py-1">
                {p.key}
              </code>
            ))}
          </div>
        </div>

        <form action={saveCustomerOrderReplySettingsAction} className="space-y-4">
          <div>
            <label htmlFor="subject" className="block text-sm mb-1">件名 *</label>
            <input
              id="subject"
              name="subject"
              defaultValue={template.subject}
              className="border w-full px-3 py-2"
              required
            />
          </div>

          <div>
            <label htmlFor="body" className="block text-sm mb-1">本文（プレーンテキスト） *</label>
            <textarea
              id="body"
              name="body"
              defaultValue={template.body}
              className="border w-full px-3 py-2 font-mono text-sm"
              rows={24}
              required
            />
          </div>

          <div className="flex items-center gap-3">
            <button type="submit" className="bg-black text-white px-6 py-2">保存する</button>
          </div>
        </form>

        <form action={resetCustomerOrderReplySettingsAction} className="mt-3">
          <button type="submit" className="border px-4 py-2 text-sm">
            初期値に戻す
          </button>
        </form>
      </div>
    </div>
  );
}
