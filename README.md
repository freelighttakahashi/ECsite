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
- **管理画面**: `/admin/login` ログイン、middleware 保護、商品一覧、在庫数の即時更新、商品追加/編集/削除、注文一覧/詳細/ステータス更新、メール設定（`web/app/admin/*`、`web/middleware.ts`）
- **DB定義**: スキーマ/RPC/初期投入SQLあり（`docs/supabase-schema.sql`、`docs/supabase-order-rpc.sql`、`docs/supabase-mail-settings.sql`、`docs/supabase-seed.sql`）

### 未実装・要確認
- **注文通知メール**: `/api/orders` で `create_order` 成功後に、ショップ通知（FormSubmit）と顧客向け自動返信（Resend設定時）を送信する実装を追加済み。本番の通知先（`NEXT_PUBLIC_FORMSUBMIT_ENDPOINT` / `NEXT_PUBLIC_FORMSUBMIT_CC`）と Resend 設定（`RESEND_API_KEY` / `ORDER_MAIL_FROM` / `ORDER_MAIL_REPLY_TO`）の確認が必要。
- **Resendドメイン設定（後で対応）**: `freelight.jp` のDNS設定が未確認のため、Resendの送信ドメイン認証と `ORDER_MAIL_FROM` の本設定は後回し。`ORDER_MAIL_FROM` 未設定の間は顧客向け自動返信はスキップされる（注文処理・ショップ通知は継続）。
- **本番環境の通し確認**: デプロイ後のE2E確認（注文〜在庫減算〜通知〜管理画面確認）は未完了。FormSubmit初回Activation確認も必要。

### 現在の設定状況（ユーザー報告ベース）
- **Cloudflare Pages**: `freelight-preview` にデプロイ済み（https://freelight-preview.pages.dev）
- **Cloudflare Variables/Secrets（設定済み）**: `NEXT_PUBLIC_SUPABASE_URL` / `NEXT_PUBLIC_SUPABASE_ANON_KEY` / `SUPABASE_SERVICE_ROLE_KEY` / `NEXT_PUBLIC_FORMSUBMIT_ENDPOINT`（`https://formsubmit.co/ajax/britzjp@gmail.com`）/ `RESEND_API_KEY` / `NODE_VERSION`
- **Cloudflare Variables/Secrets（未設定）**: `NEXT_PUBLIC_FORMSUBMIT_CC`（任意）、`ORDER_MAIL_FROM`、`ORDER_MAIL_REPLY_TO`（Resendドメイン未設定のため後回し）
- **Supabase（報告あり）**: `docs/supabase-schema.sql` / `docs/supabase-order-rpc.sql` / `docs/supabase-mail-settings.sql` をSQL Editorで実行済み（エラーなし）。管理者ユーザー作成と `profiles` 登録も実施済みの認識

### 現在起きている問題
- **管理画面ログイン後にサーバーエラー**: `https://freelight-preview.pages.dev/admin/login` はシークレットウィンドウで表示できるが、ログイン後に `Application error: a server-side exception has occurred...`（Digest: `2725773484`）が発生する。通常ブラウザではログイン画面表示時にも同Digestのエラーが出たことがある。
- **疑い（要確認）**: デプロイ済みビルドが参照している Supabase プロジェクト（`https://fhfdrgxzltamicicyddv.supabase.co`）と、SQL適用・管理者登録を行った Supabase プロジェクトが一致していない可能性。
- **次の確認ポイント**: CloudflareのSupabase系変数（URL/ANON KEY/SERVICE ROLE KEY）がSQLを実行したSupabaseプロジェクトと同一か確認する。Supabase Table Editorで同一プロジェクト内に `profiles` / `orders` / `mail_settings` が存在するか、`profiles` にログインユーザーの `user_id` と `role`（`owner` or `staff`）があるか確認する。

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
web/app/admin/           # 管理画面（在庫管理・メール設定）
web/app/api/orders/      # 注文作成API（RPC呼び出し + 通知）
web/lib/products.ts      # Supabaseから商品/カテゴリ取得
web/lib/mail-settings.ts # 自動返信メール設定（既定値/読込/プレースホルダー）
web/lib/supabase/        # Supabaseクライアント（public/service/ssr/browser）
docs/                    # DBスキーマ/RPC/seed/履歴
scripts/                 # 現行運用で使うスクリプト（Supabase投入など）
scripts/legacy/          # 旧静的サイト/GAS/スプレッドシート運用のスクリプト（参照用）
data/                    # 旧スクレイプ/移行用データ（参照用）
```

---

## 次に着手すること（優先順）

1. **管理画面ログインエラーの解消**（最優先）  
   Cloudflare の Supabase系 Variables/Secrets（`NEXT_PUBLIC_SUPABASE_URL` / `NEXT_PUBLIC_SUPABASE_ANON_KEY` / `SUPABASE_SERVICE_ROLE_KEY`）が、SQL適用・管理者登録を行った Supabase プロジェクトと同一か確認する。`profiles` / `orders` / `mail_settings` の存在と、ログインユーザーの `profiles.role`（`owner` or `staff`）を確認する。
2. **注文通知の本番確認**  
   FormSubmit のショップ通知先（初回Activation含む）を確認し、テスト注文でショップ通知が届くことを確認する。顧客向け自動返信は `ORDER_MAIL_FROM` 設定後に確認する。
3. **本番環境の通し確認**  
   注文〜在庫減算〜通知〜管理画面（注文/在庫/メール設定）までのE2E確認を行う。

---

## メモ（レガシー/注意点）

- `scripts/legacy/` は旧静的サイト/GAS/スプレッドシート運用のスクリプト置き場（現行のSupabase構成では未使用）。
- `web/.env.local` などの秘密情報はコミットしない（`.gitignore` で除外）。
- `web/.next` / `web/out` / `web/.wrangler` / `node_modules` は生成物・ローカル環境物が含まれるため、扱いに注意する。
