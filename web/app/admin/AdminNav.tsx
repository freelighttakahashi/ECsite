import Link from "next/link";

type Props = {
  current: "inventory" | "orders" | "settings";
};

export function AdminNav({ current }: Props) {
  const base = "px-4 py-2 text-sm border-b-2";
  const active = "border-black font-semibold";
  const inactive = "border-transparent text-gray-500 hover:text-black";

  return (
    <div className="flex gap-2 border-b mb-6">
      <Link href="/admin/orders" className={`${base} ${current === "orders" ? active : inactive}`}>
        注文管理
      </Link>
      <Link href="/admin/inventory" className={`${base} ${current === "inventory" ? active : inactive}`}>
        在庫管理
      </Link>
      <Link href="/admin/settings" className={`${base} ${current === "settings" ? active : inactive}`}>
        自動返信メール設定
      </Link>
    </div>
  );
}
