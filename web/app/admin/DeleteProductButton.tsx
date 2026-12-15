"use client";

import { useFormStatus } from "react-dom";

export function DeleteProductButton({ title }: { title: string }) {
  const { pending } = useFormStatus();
  return (
    <button
      type="submit"
      disabled={pending}
      onClick={(e) => {
        if (!confirm(`「${title}」を削除しますか？この操作は元に戻せません。`)) e.preventDefault();
      }}
      className="text-red-600 text-sm underline disabled:opacity-50"
    >
      {pending ? "削除中..." : "削除"}
    </button>
  );
}
