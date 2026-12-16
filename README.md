# FREELIGHT ECサイト

最終更新: 2026-03-16  
作業フォルダ: `~/Desktop/ECsite`

## 概要

| 項目 | 内容 |
|---|---|
| サイト | FREELIGHT ONLINE STORE |
| フレームワーク | Next.js 15（App Router） |
| ホスティング想定 | Cloudflare Pages（`@cloudflare/next-on-pages`） |
| データベース | Supabase（商品・カテゴリ・管理者・注文の正本） |
| 注文処理 | `/api/orders` → Supabase RPC `create_order`（在庫確認・在庫減算・注文保存）+ ショップ通知（FormSubmit）+ 顧客向け自動返信（Resend設定時） |
| お問い合わせ | FormSubmit（`web/app/contact/page.tsx`） |
| 画像 | Cloudflare R2（`next.config.ts` で remotePatterns 設定） |
| 会員機能 | なし（ゲスト注文） |

---

## 現在の実装状況

### 実装済み
- **公開ページ**: トップ、商品詳細、カテゴリ一覧、カート、チェックアウト、注文完了、お問い合わせ、特商法、プライバシーポリシー、利用規約（`web/app/*`）
- **商品表示**: Supabase から公開商品・カテゴリを取得して表示（`web/lib/products.ts`）
- **在庫表示**: `stock` に応じて販売可 / 残りわずか（1〜3）/ SOLD OUT（0）を表示。`null` は在庫管理対象外（販売可）
- **カート/注文**: localStorage カート、入力バリデーション、売切れチェック、注文API呼び出し（`web/app/cart/page.tsx`、`web/app/checkout/page.tsx`）
- **注文API**: Supabase RPC `create_order` を service role で実行し、在庫確認・在庫減算・注文レコード作成をトランザクションで実施。ショップ通知（FormSubmit）と顧客向け自動返信（Resend設定時）を送信（`web/app/api/orders/route.ts`、`docs/supabase-order-rpc.sql`）
- **管理画面**: `/admin/login` ログイン、middleware 保護、商品一覧、在庫数の即時更新、商品追加/編集/削除、メール設定（`web/app/admin/*`、`web/middleware.ts`）
- **DB定義**: スキーマ/RPC/初期投入SQLあり（`docs/supabase-schema.sql`、`docs/supabase-order-rpc.sql`、`docs/supabase-mail-settings.sql`、`docs/supabase-seed.sql`）

### 未実装・要確認
- **注文通知メール**: `/api/orders` で `create_order` 成功後に、ショップ通知（FormSubmit）と顧客向け自動返信（Resend設定時）を送信する実装を追加済み。本番の通知先（`NEXT_PUBLIC_FORMSUBMIT_ENDPOINT` / `NEXT_PUBLIC_FORMSUBMIT_CC`）と Resend 設定（`RESEND_API_KEY` / `ORDER_MAIL_FROM` / `ORDER_MAIL_REPLY_TO`）の確認が必要。
- **注文管理画面**: `orders` テーブルはあるが、管理画面での注文一覧・詳細・ステータス更新UIは未作成（現状はSupabaseダッシュボードで確認）。
- **本番環境のセットアップ確認**: Supabase SQL適用、管理者ユーザー/`profiles` 登録、Cloudflare Pages の環境変数設定、実データ投入の実施状況は要確認。
- **旧データ/旧スクリプトの整理**: 静的JSONやGAS/スプレッドシート同期スクリプトが残っている（現行のSupabase構成とは別系統）。

---

## アーキテクチャ（現行）

```text
Next.js (Cloudflare Pages / edge runtime)
├── 商品・カテゴリ表示: Supabase (products / categories) をサーバー側で取得
├── カート: ブラウザ localStorage
├── 注文送信: POST /api/orders
│   ├── Supabase RPC create_order (service_role)
│   │   ├── 在庫確認
│   │   ├── 在庫減算
│   │   └── orders へ注文保存
│   ├── FormSubmit でショップへ注文通知メール送信
│   └── Resend で顧客へ自動確認メール送信（設定時）
├── 管理画面: Supabase Auth + profiles.role(owner/staff)
└── お問い合わせ: FormSubmit（注文フローとは別）
```

補足:
- 注文作成はサーバー経由（`SUPABASE_SERVICE_ROLE_KEY` 使用）。クライアントから `orders` を直接insertしない設計。
- `stock` の扱い: `NULL` = 管理対象外、`0` = 売切れ、`1〜3` = 残りわずか、`4以上` = 在庫あり（実数はDBで管理）。

---

## セットアップ

### 1. 依存関係

```bash
cd web
npm install
```

- Node.js: 22 推奨

### 2. 環境変数

`web/.env.local.example` をもとに `web/.env.local` を作成:

```bash
NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key

# 注文通知（任意/運用に応じて設定）
# NEXT_PUBLIC_FORMSUBMIT_ENDPOINT=https://formsubmit.co/ajax/your-shop@example.com
# NEXT_PUBLIC_FORMSUBMIT_CC=backup@example.com
# RESEND_API_KEY=re_xxxxxxxxx
# ORDER_MAIL_FROM="FREELIGHT <shop@example.com>"
# ORDER_MAIL_REPLY_TO=shop@example.com
```

### 3. Supabase セットアップ

Supabase SQL Editor で以下を順に実行:

1. `docs/supabase-schema.sql`
2. `docs/supabase-order-rpc.sql`
3. `docs/supabase-mail-settings.sql`（顧客向け自動返信メール設定）
4. （必要に応じて）`docs/supabase-seed.sql`

その後:
- Supabase Auth で管理者ユーザーを作成
- `profiles` テーブルに `user_id` / `role`（`owner` or `staff`）を登録

### 4. 開発サーバー

```bash
cd web
npm run dev
# http://localhost:3000
```

### 5. ビルド / Cloudflare Pages

```bash
cd web
npm run build
npm run pages:build
```

`wrangler` を使う場合:

```bash
cd web
npm run preview
npm run deploy
```

---

## 主要ディレクトリ

```text
web/app/                 # 画面・API（App Router）
web/app/admin/           # 管理画面
web/app/api/orders/      # 注文作成API（RPC呼び出し）
web/lib/products.ts      # Supabaseから商品/カテゴリ取得
web/lib/supabase/        # Supabaseクライアント（public/service/ssr/browser）
docs/                    # DBスキーマ/RPC/seed/履歴
scripts/                 # 画像移行・旧GAS/バックアップ等のスクリプト
data/                    # 旧スクレイプ/移行用データ
```

---

## 次に着手すること（優先順）

1. **注文通知の本番確認**（最優先）  
   FormSubmit のショップ通知先と Resend（顧客向け自動返信）を設定し、テスト注文で両方のメールが届くことを確認する。
2. **管理画面の注文対応**  
   注文一覧・詳細・ステータス更新（入金確認/発送済みなど）を追加する。
3. **本番環境の通し確認**  
   Supabase SQL適用、管理者登録、env設定、注文〜在庫減算〜通知までのE2E確認を行う。
4. **ドキュメント/旧資産の整理**  
   現行運用に合わせてREADME・運用メモを更新し、旧静的/スプレッドシート系スクリプトの位置づけを明確化する。

---

## メモ（レガシー/注意点）

- `scripts/gas/order-endpoint.gs` はスプレッドシート在庫 + メール送信の旧/別フロー用。現行のSupabase注文フローとはそのままでは接続されていない。
- `web/data/products.json` / `web/public/data/products.json` は旧静的構成の名残。現行表示はSupabase参照。
- `web/.env.local` などの秘密情報はコミットしない（`.gitignore` で除外）。
- `web/.next` / `web/out` / `web/.wrangler` / `node_modules` は生成物・ローカル環境物が含まれるため、扱いに注意する。
