-- 顧客向け自動返信メール設定
-- Supabase SQL Editor で実行してください。

create table if not exists public.mail_settings (
  key text primary key,
  subject text not null,
  body text not null,
  updated_at timestamptz not null default now()
);

drop trigger if exists mail_settings_set_updated_at on public.mail_settings;
create trigger mail_settings_set_updated_at
before update on public.mail_settings
for each row execute function public.set_updated_at();

alter table public.mail_settings enable row level security;

drop policy if exists "admin read mail_settings" on public.mail_settings;
create policy "admin read mail_settings"
on public.mail_settings for select
to authenticated
using (public.is_admin());

drop policy if exists "admin insert mail_settings" on public.mail_settings;
create policy "admin insert mail_settings"
on public.mail_settings for insert
to authenticated
with check (public.is_admin());

drop policy if exists "admin update mail_settings" on public.mail_settings;
create policy "admin update mail_settings"
on public.mail_settings for update
to authenticated
using (public.is_admin())
with check (public.is_admin());

insert into public.mail_settings (key, subject, body)
values (
  'customer_order_reply',
  '【FREELIGHT】ご注文を受け付けました（{{注文番号}}）',
  $body${{お名前}} 様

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
FREELIGHT ONLINE STORE$body$
)
on conflict (key) do nothing;
