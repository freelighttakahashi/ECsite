export const CUSTOMER_ORDER_REPLY_KEY = "customer_order_reply";

export const CUSTOMER_ORDER_REPLY_DEFAULT_SUBJECT =
  "【FREELIGHT】ご注文を受け付けました（{{注文番号}}）";

export const CUSTOMER_ORDER_REPLY_DEFAULT_BODY = `{{お名前}} 様

この度はFREELIGHT ONLINE STOREをご利用いただきありがとうございます。
以下の内容でご注文を受け付けました（本メールは自動送信です）。

ご注文番号: {{注文番号}}

【今後のご案内】
・5営業日以内に送料を確認のうえ、送料込みの合計金額と振込先を記載したメールをお送りします。
・7日を過ぎてもご案内メールが届かない場合は、迷惑メールフォルダをご確認ください。
・確認後も見当たらない場合は、お手数ですがご注文番号・お名前を記載のうえ、お問い合わせページよりご連絡ください。

※本メールはご注文受付のご案内です。ご入金確認後に発送手続きを行います。

【ご注文内容】
{{注文内容}}

商品合計(税抜): {{商品合計税抜}}
商品合計(税込): {{商品合計税込}}
※送料は別途ご案内いたします。

【お届け先・ご連絡先】
お名前: {{お名前}}
メールアドレス: {{メールアドレス}}
電話番号: {{電話番号}}
住所: {{住所}}
備考: {{備考}}

――――――――――
FREELIGHT ONLINE STORE`;

export const MAIL_TEMPLATE_PLACEHOLDERS = [
  { key: "{{注文番号}}", label: "注文番号" },
  { key: "{{お名前}}", label: "お名前" },
  { key: "{{メールアドレス}}", label: "メールアドレス" },
  { key: "{{電話番号}}", label: "電話番号" },
  { key: "{{住所}}", label: "住所" },
  { key: "{{備考}}", label: "備考" },
  { key: "{{注文内容}}", label: "注文内容（明細）" },
  { key: "{{商品合計税抜}}", label: "商品合計（税抜）" },
  { key: "{{商品合計税込}}", label: "商品合計（税込）" },
] as const;

export type MailTemplateValues = {
  注文番号: string;
  お名前: string;
  メールアドレス: string;
  電話番号: string;
  住所: string;
  備考: string;
  注文内容: string;
  商品合計税抜: string;
  商品合計税込: string;
};

export function renderMailTemplate(template: string, values: MailTemplateValues): string {
  let out = template;
  for (const [key, value] of Object.entries(values)) {
    out = out.replaceAll(`{{${key}}}`, value);
  }
  return out;
}

export type CustomerOrderReplyTemplate = {
  subject: string;
  body: string;
};

export async function getCustomerOrderReplyTemplate(
  supabase: any
): Promise<CustomerOrderReplyTemplate> {
  const { data, error } = await supabase
    .from("mail_settings")
    .select("subject,body")
    .eq("key", CUSTOMER_ORDER_REPLY_KEY)
    .maybeSingle();

  if (error || !data) {
    return {
      subject: CUSTOMER_ORDER_REPLY_DEFAULT_SUBJECT,
      body: CUSTOMER_ORDER_REPLY_DEFAULT_BODY,
    };
  }

  return {
    subject: typeof data.subject === "string" && data.subject.trim() ? data.subject : CUSTOMER_ORDER_REPLY_DEFAULT_SUBJECT,
    body: typeof data.body === "string" && data.body.trim() ? data.body : CUSTOMER_ORDER_REPLY_DEFAULT_BODY,
  };
}
