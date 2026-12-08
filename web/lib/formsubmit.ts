export const FORMSUBMIT_BLACKLIST = "casino,viagra,cryptocurrency,loan,出会い系,アダルト";

export const FORMSUBMIT_ENDPOINT =
  process.env.NEXT_PUBLIC_FORMSUBMIT_ENDPOINT ??
  "https://formsubmit.co/ajax/britzjp@gmail.com";

export const FORMSUBMIT_CC = process.env.NEXT_PUBLIC_FORMSUBMIT_CC;

/**
 * Google Apps Script 注文エンドポイント（在庫確認・減算・通知メール送信を担当）。
 * 設定されている場合は FormSubmit ではなくこちらへ注文を送信する。
 */
export const ORDER_ENDPOINT = process.env.NEXT_PUBLIC_ORDER_ENDPOINT;
