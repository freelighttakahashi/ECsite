# FREELIGHT ECサイト移行プロジェクト

最終更新: 2026-11-23  
作業フォルダ: `~/Desktop/ECsite`（macOS。旧環境は Windows の `C:\Users\britz\Desktop\ECsite`）

## 概要

| 項目 | 内容 |
|---|---|
| 移行元 | ColorMe Shop（freelight.shop-pro.jp） |
| 移行先 | 自前ECサイト（Next.js 15 + Cloudflare Pages） |
| 優先目的 | コスト削減（なるべく無料） |
| 商品数 | 89 点 |
| カテゴリ数 | 8 |
| 月間注文数 | 50〜200 件 |
| 会員機能 | なし（ゲスト注文のみ） |
| 在庫管理 | なし |
| データベース | なし（静的構成） |
| メール送信 | FormSubmit（AJAX）。現在はテスト用アドレス |
| 公開状況 | 未デプロイ |

---

## 現在の状態

| 項目 | 状態 | 補足 |
|---|---|---|
| 商品データの静的化 | 完了 | `web/data/products.json` / `web/public/data/products.json` |
| 商品画像のR2移行 | 完了 | 画像なし2商品も追加済み。404だった `W01.jpg` の古い参照は削除 |
| トップ / 商品詳細 / カテゴリ | 完了 | 89商品 + 8カテゴリを静的生成 |
| カート | 完了 | 追加・数量変更・削除・合計表示。空カート時のレジ無効化と checkout 側ガードを追加 |
| 注文フォーム | 方式Aで実装 | FormSubmit（現在はテスト用アドレス）。注文バックアップは今回スキップ（本番アドレス切替時に再検討）。明細項目・完了画面文言は対応済み |
| 注文完了ページ | 実装済み | 自動確認メールを送らないことを明記。振込先・送料は手動メール案内 |
| 法務ページ | プレースホルダー | 特商法の住所・電話等が未記入。公開不可 |
| 静的ビルド | 成功 | `npm run build` で `web/out` を生成 |
| Cloudflare Pages | プレビュー公開済み | https://freelight-preview.pages.dev （UI確認用）。本番ドメイン未設定 |
| FormSubmit 最終テスト | 本番切替時に実施 | 現在はテスト用アドレス。初回確認・テスト注文は本番アドレスで行う |
| ColorMe との並行運用 | 未開始 | 公開後に数か月並行運用する予定 |

---

## 公開前 Blocker（必須）

公開前に、以下の6項目を必ず解消してください。

### Blocker 1: 注文データがメール1通に依存している

**今回は最小構成でデプロイするため、注文履歴バックアップ（日次退避）はスキップする。** 本番用メールアドレスへ差し替える際に、自動返信とあわせて必要性を再検討する。現在の送信先は**テスト用アドレス**です。

- [x] `_cc` による控え送信に対応（`NEXT_PUBLIC_FORMSUBMIT_CC` 設定時のみ）
- [x] 注文メールに商品ID・単価・数量・小計を含める
- [x] 完了画面の「注文確認メール」文言を実態に合わせ、「自動確認メールは送信されない」と明記
- [ ] 顧客への自動確認メールは未実装（方式Aのため）
- [ ] 本番用メールアドレスへ差し替え、FormSubmit の初回確認・テスト注文を実施する

補足:
- バックアップ用の `scripts/backup-formsubmit-orders.py` は**任意実装として残置**（今回の公開スコープ外・実行しない）。不要なら削除してよい。
- 自動返信を実装する場合は、FormSubmit の `_autoresponse` は AJAX 送信では使えないため Resend / Brevo 等の別サービスが必要。
- バックアップを再開する場合、FormSubmit のアーカイブは30日保持・API 5回/日まで。1日1回を目安にする。

### 本番メールアドレス切替時のTODO（必ずユーザーに確認）

現在の送信先はテスト用です。本番用アドレスへ差し替える際は、以下を実施してください。

- [ ] 本番用の送信先メールアドレスを確認し、`NEXT_PUBLIC_FORMSUBMIT_ENDPOINT`（またはコード内の既定値）を差し替える
- [ ] 控え送信先を使う場合は `NEXT_PUBLIC_FORMSUBMIT_CC` を設定する
- [ ] FormSubmit の初回確認メールを開き、テスト注文を送信する
- [ ] **顧客への自動確認メールを実装するか、必ずユーザーに確認する**
  - 実装する場合: Resend / Brevo 等のメール送信サービスとドメイン認証が必要
  - 実装しない場合: 完了画面と運用を「手動連絡のみ」で統一する
- [ ] **注文履歴バックアップ（`scripts/backup-formsubmit-orders.py`）を実装・運用するか、必ずユーザーに確認する**
  - 実装する場合: FormSubmit API キーを取得し、日次バックアップを設定する
  - 実装しない場合: 通知メール（必要なら `_cc`）のみで運用する

### Blocker 2: スパム対策が実質ゼロ

- [x] `_captcha: "false"` をやめ、FormSubmit 側のスパム判定に任せる
- [x] `_honey` を実際の hidden 入力フィールドとして設置する
- [ ] FormSubmit の Invisible emails（ランダム文字列エンドポイント）でメールアドレスを隠す（取得後に `NEXT_PUBLIC_FORMSUBMIT_ENDPOINT` を設定）
- [x] `_blacklist` を設定する
- [ ] メールアドレスがクライアントJS・公開GitHubリポジトリに出ていることを踏まえ、専用アドレス／エイリアスを検討する

### Blocker 3: 画像が `r2.dev` のまま

- [ ] Cloudflare 公式は `r2.dev` を「非本番・レート制限あり」と明記している
- [ ] R2 にカスタムドメインを接続する、または Worker でプロキシする
- [ ] 画像に `Cache-Control` を設定する
- [ ] URL変更後、`data/raw/products.json` / `web/data/products.json` / `web/public/data/products.json` / `next.config.ts` を更新する
- [ ] 変更後に全商品ページの画像表示を確認する

### Blocker 4: 法務ページが公開できる状態ではない

- [ ] 特商法の「運営統括責任者・所在地・電話番号・メールアドレス」を実文に置換する
- [ ] 送料を注文前に認識できる形で表示する（サイズ別表など）。「個別案内」だけにしない
- [x] プライバシーポリシーに委託先（FormSubmit / Cloudflare / R2）、越境移転、保存期間、問い合わせ窓口を追記する（下地のみ）
- [ ] `legal` / `privacy` / `terms` の黄色い注意書きを削除する
- [x] お問い合わせページ（`/contact`）を追加し、フッター・注文完了画面・エラー表示からリンクする
- [ ] インボイス登録事業者なら登録番号を追記する
- [ ] 必要に応じて専門家に確認する

**オーナーへ確認する情報（実文の反映に必要）**

- 運営統括責任者の氏名
- 所在地
- 電話番号
- 公開用メールアドレス（フォームの送信先も本番用に差し替え）
- 送料（サイズ別の金額表。例: 60サイズ / 80サイズ / 100サイズ など）
- インボイス登録番号（登録している場合）
- 上記の反映後に黄色い注意書きを削除する

### Blocker 5: 商品ページのコンテンツが壊れている

- [x] YouTube iframe が4商品（`111096933` / `106429984` / `108522310` / `104803216`）で R2 の `/embed/...` に置換され、動画が表示されない。`data/raw/r2-url-mapping.json` から元URLを復元する
- [x] `W01.jpg`（商品 `102131754`）の404は、元サイトで未使用の古い参照のため削除する
- [x] 画像なし商品 `161541779` / `183664654` に商品画像を追加する（R2 にアップロード済み）
- [x] 旧 `freelight.shop-pro.jp` リンクを内部リンク化／削除する（商品リンクは `/products/<id>`、カテゴリは `/categories/<id>`、対応ページなしはリンク解除）
- [x] `111096933` の壊れた `<br </strong>` を修正する（React #418 の原因候補）
- [x] 「年内の発送」など旧運用の文言を削除する
- [x] サムネイルの縦横比・スマホでの iframe はみ出しを修正する（`object-contain` / `max-width:100%`）

### Blocker 6: カート・注文フォームのバグ

- [x] 空カートでも「レジに進む」から0円注文を送信できる。空カート時はボタンを非表示/無効化し、checkout 側でもガードする
- [x] `checkout/page.tsx` の `fetch("/data/products.json")` が `try` の外にある。失敗時に「送信中...」で固まるため、`try/finally` に移動する
- [x] 二重送信ガードを追加する
- [x] `email` を `type="email"`、`phone` を `type="tel"` にし、`autoComplete` を設定する
- [x] ラベルと入力の関連付け（`htmlFor` / `id`）を追加する（Lighthouse Accessibility 93）
- [ ] `alert` だけでなく、画面内エラー表示と問い合わせ先を用意する（画面内エラー表示は実装済み。連絡先の実体は Blocker 4 で整備）

### 完了条件

- [ ] 上記6項目のチェックがすべて完了している
- [ ] `npm run build` が成功し、89商品 + 8カテゴリが生成される
- [ ] スマホ実機でホーム・商品詳細・カート・checkout・完了画面を確認する
- [ ] FormSubmit の最終テスト注文で、受信・返信・完了画面・エラー表示を確認する
- [ ] 法務ページにプレースホルダーや黄色い注意書きが残っていない

---

## 次のアクション

**公開前は「公開前 Blocker」の6項目を最優先で解消する。**

1. 本番メールアドレスへ差し替え、自動返信・注文バックアップの要否をユーザーに確認して最終テスト（Blocker 1）
2. スパム対策の残り（Blocker 2）
3. R2 の本番配信への切り替え（Blocker 3）
4. 法務ページの実文・送料表示・お問い合わせの整備（Blocker 4）
5. 商品コンテンツの修復（Blocker 5）
6. Cloudflare Pages へのデプロイ（接続・ビルド設定・カスタムドメイン）
7. スマホ実機での表示・操作確認
8. ColorMe データの退避（顧客データ・注文履歴・NEWS）と並行運用
9. ColorMe の閉店処理

---

## アーキテクチャ / 注文フロー

```text
Next.js (Cloudflare Pages / 静的エクスポート)
├── 商品データ: data/products.json（静的）
├── 注文送信: FormSubmit API へ直接 POST
│   ├── ショップへ: 注文通知メール
│   └── 控え: _cc（NEXT_PUBLIC_FORMSUBMIT_CC 設定時のみ）
├── 注文バックアップ（任意・今回は未運用）: scripts/backup-formsubmit-orders.py
│   └── 本番アドレス切替時に必要なら実装 / data/orders/（個人情報・gitignore） / R2（任意）
└── 注文完了ページ: 「注文受付・担当者より連絡」を表示
    → 自動確認メールは送信せず、振込先・送料・振込期限は手動でメール返信
```

- **顧客への自動確認メール**: 現状なし（方式A）。本番アドレス切替時に実装可否を再検討
- **注文データの保存**: 今回はスキップ（メール通知のみ）。本番アドレス切替時にバックアップの要否を再検討。FormSubmit のアーカイブは30日・API 5回/日
- **送信先メールアドレス**: 現在はテスト用。本番アドレスへの差し替えが必要
- **手動返信フロー**: 受注 → 振込案内 → 入金確認 → 発送
- **送料**: 一律ではなく個別に案内（特商法の表示方法は要確認）
- **振込期限**: 返信時に設定（目安は7日後）

---

## 決定事項

| 項目 | 決定 |
|---|---|
| ホスティング | Cloudflare Pages（無料・商用可） |
| データベース | なし（静的構成）／Supabase は不採用 |
| メール送信 | FormSubmit（Resend 不使用・アカウント作成不要） |
| 会員機能 | 不要（ゲスト注文のみ） |
| 在庫管理 | 不要 |
| 送料 | 個別連絡で決定（一律送料なし） |
| 価格表示 | 税抜＋税込の二段表示 |
| SEO/リダイレクト | 不要 |
| コンテンツ | 外部リンク（note） |
| レスポンシブ | 必須 |

---

## セットアップ

```bash
cd web
npm install
npm run dev
# http://localhost:3000
```

- Node.js: 22 推奨（Cloudflare Pages の `NODE_VERSION` に合わせる）
- `.env.local` は任意。Invisible emails の取得後は `NEXT_PUBLIC_FORMSUBMIT_ENDPOINT` を設定（未設定時はコード内の既定エンドポイント）
- 本番メールアドレス切替時は `NEXT_PUBLIC_FORMSUBMIT_ENDPOINT` を本番用に変更する。控え送信先を使う場合は `NEXT_PUBLIC_FORMSUBMIT_CC` を設定する
- 本番ビルド:

```bash
cd web
npm run build
# web/out に静的ファイルを出力
npx serve out
```

> `npm start` は `output: "export"` では動作しません。静的サーバーで `out` を配信してください。

### 注文バックアップ（FormSubmit API）※今回の公開スコープ外

**現在は最小構成でデプロイするため、このバックアップは運用しません。** 本番用メールアドレスへ差し替える際に、自動返信とあわせて必要性を再検討します。以下は再開する場合の手順です。

FormSubmit の API キーを取得し、日次でバックアップを取得します。

```bash
cd /Users/satoshi/Desktop/ECsite
export FORMSUBMIT_API_KEY="..."
python3 scripts/backup-formsubmit-orders.py
```

- API キーは `https://formsubmit.co/api/get-apikey/<ショップのメールアドレス>` で取得する
- 保存先: `data/orders/formsubmit-submissions.json` / `.csv`（個人情報を含むため gitignore 済み）
- R2 にも退避する場合は `R2_ACCOUNT_ID` / `R2_ACCESS_KEY_ID` / `R2_SECRET_ACCESS_KEY` / `R2_BUCKET` を設定する（`boto3` が必要。`R2_PREFIX` は任意）
- FormSubmit API は 5回/日まで。cron 等で1日1回実行する
- API キーは crontab に直書きせず、権限を絞った環境ファイル等で管理する
- 本番メールアドレス切替後、自動返信の要否をユーザーに確認する（下記 Blocker 1 参照）

---

## デプロイ（Cloudflare Pages）

### 最短でUI確認用プレビューを出す（Direct Upload・推奨）

UIを先に確認したい場合は、Git連携より先に **Direct Upload** で公開できます（Cloudflareアカウントが必要）。

1. `cd web && npm run build` で `web/out` を最新にする
2. https://dash.cloudflare.com → **Workers & Pages** → **Create** → **Pages** → **Upload assets**
3. プロジェクト名を決める（例: `freelight-preview`。URLは `https://<name>.pages.dev`）
4. `web/out` フォルダの中身をアップロード
5. 発行された `*.pages.dev` のURLでUIを確認する

現在のプレビュー: **https://freelight-preview.pages.dev**（Wrangler CLI でデプロイ済み）

再デプロイ:

```bash
cd web
npm run build
npx wrangler pages deploy out --project-name freelight-preview --branch main
```

注意:
- 更新のたびに再アップロードが必要（Git連携ではない）
- 法務ページのプレースホルダー・テスト用メールは公開状態になるため、URLは広く共有しない
- 確認後、本番用にGit連携へ切り替える

### Git連携で本番デプロイ

| 設定 | 値 |
|---|---|
| リポジトリ | `github.com/freelighttakahashi/ECsite` |
| Root directory | `web` |
| Build command | `npm run build` |
| Output directory | `out` |
| Node version | `22`（`NODE_VERSION`） |

- カスタムドメインを設定する
- 環境変数 `NEXT_PUBLIC_FORMSUBMIT_ENDPOINT` を本番用に設定する。控え送信先を使う場合は `NEXT_PUBLIC_FORMSUBMIT_CC` も設定する
- R2 はカスタムドメインまたは Worker 経由で配信する（`r2.dev` は本番非対応）
- `public/_headers` でセキュリティヘッダーを設定済み（`X-Content-Type-Options` / `X-Frame-Options` / `Referrer-Policy` / `Permissions-Policy` / `HSTS`）
- 商品画像の URL を変更した場合は、3つの `products.json` と `next.config.ts` を更新する

---

## データ更新

商品データは現在、次の3箇所に同じ内容を置いています。

- `data/raw/products.json` … 元データ
- `web/data/products.json` … ビルド時の import 用
- `web/public/data/products.json` … checkout の fetch 用

更新時は3つを同期してください。将来的には1箇所を正として自動コピーする仕組みが安全です。

- 商品画像は Cloudflare R2 で配信
- 画像 URL を変更する場合は3つの JSON と `next.config.ts` を更新
- カテゴリ一覧は `web/lib/products.ts` に直書き（`data/raw/categories.json` と二重管理）
- `data/raw/products.csv` は R2 移行前の古い URL のまま。必要に応じて再生成
- JSON は UTF-8 BOM 付き。ツールによっては `utf-8-sig` が必要

---

## 運用ルール

- **注文対応**: FormSubmit の通知メールを確認 → 振込先・送料・期限を手動返信
- **注文バックアップ**: 今回はスキップ（`scripts/backup-formsubmit-orders.py` は任意実装として残置）。本番アドレス切替時に必要なら `_cc` 併用または日次退避を再検討
- **送料**: 個別見積もり。特商法の表示義務を満たす方法を公開前に確定する
- **法務**: 特商法・プライバシーポリシー・利用規約の実文を公開前に確定する
- **画像**: ColorMe 閉店前に `W01.jpg` と旧ショップリンクを解消する
- **並行運用**: 新サイト完成後も数か月 ColorMe と併用し、問題がないことを確認してから閉店する
- **個人情報**: 公開リポジトリにメールアドレスを載せない。FormSubmit の Invisible emails や専用アドレスを検討する
- **Git**: `.env.local`、`node_modules/`、`.next/`、`web/out/`、`data/images/`、`data/orders/` はコミットしない

---

## フォルダ構成

```text
ECsite/
├── README.md              # 現在の状況・セットアップ・運用（このファイル）
├── 進捗.md                # docs/history.md への案内
├── docs/
│   ├── history.md         # 作業履歴（アーカイブ）
│   └── supabase-schema.sql # 参考・不採用
├── data/
│   ├── raw/               # products.json / csv / categories.json / r2-url-mapping.json
│   ├── images/            # 現在は未使用（画像はR2で配信）
│   └── orders/            # FormSubmitバックアップ（個人情報・gitignore）
├── scripts/
│   ├── scrape-freelight.ps1
│   ├── migrate-images-to-r2.py
│   ├── backup-formsubmit-orders.py
│   └── import-to-supabase.ps1 # 参考・不採用
└── web/                   # Next.js プロジェクト（Cloudflare Pages デプロイ対象）
    ├── app/
    ├── lib/
    ├── data/products.json
    ├── public/data/products.json
    └── package.json
```

---

## 履歴

過去の作業履歴・決定の経緯は [`docs/history.md`](docs/history.md) を参照してください。

**運用ルール**: 現在の状況・次のアクション・Blocker はこの README に集約し、`docs/history.md` には現在のタスクを書きません（履歴の追記のみ）。
