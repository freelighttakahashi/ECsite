export const ORDER_STATUS_OPTIONS = [
  { value: "pending_payment", label: "入金待ち" },
  { value: "paid", label: "入金確認済み" },
  { value: "shipped", label: "発送済み" },
  { value: "cancelled", label: "キャンセル" },
] as const;

export type OrderStatus = (typeof ORDER_STATUS_OPTIONS)[number]["value"];

export function orderStatusLabel(status: string) {
  return ORDER_STATUS_OPTIONS.find((s) => s.value === status)?.label ?? status;
}
