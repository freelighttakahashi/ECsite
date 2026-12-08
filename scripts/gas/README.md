# 注文・在庫管理（Google Apps Script）

## 構成

- **Googleスプレッドシート**: 在庫の正本（オーナー/スタッフが編集）
- **Apps Script Web App (`order-endpoint.gs`)**: 注文受付エンドポイント
  - 在庫確認 → 在庫減算 → 注文通知メール送信
  - **メール送信に失敗した場合は在庫減算をロールバック**（注文は確定しない）
- **`scripts/sync-stock-from-sheet.mjs`**: シートの在庫を `web/data/products.json` 等へ反映（サイト表示用）

## スプレッドシート準備

1. Googleスプレッドシートを作成
2. `stock` シートを作り、1行目にヘッダーを置く

| product_id | stock | title（任意） |
|---|---:|---|
| 118899200 | 5 | UL.Manta |
| 102131754 | 0 | wrapta 3.5 |

- `stock` が `0` 以下: 売切れ（サイトで SOLD OUT 表示・購入不可）
- `stock` が `1〜3`: 販売可（サイトでは「残りわずか」を表示。実数は公開しない）
- `stock` が `4` 以上: 販売可（実数はシート上で管理。サイト側には公開しない）
- `stock` が空欄: 在庫管理対象外（販売可）
- 行がない商品: 在庫管理対象外（販売可）

## Apps Script デプロイ

1. スプレッドシートの「拡張機能」>「Apps Script」を開く
2. `order-endpoint.gs` の内容を貼り付け
3. `CONFIG.NOTIFY_TO` を本番の通知先メールアドレスに変更
4. 「デプロイ」>「新しいデプロイ」> 種類「ウェブアプリ」
   - 実行ユーザー: 自分
   - アクセスできるユーザー: 全員
5. 表示された Web App URL を控える

## フロントエンド設定

`web/.env.local`（または Cloudflare Pages の環境変数）に設定:

```bash
NEXT_PUBLIC_ORDER_ENDPOINT="https://script.google.com/macros/s/XXXX/exec"
```

設定すると、チェックアウトは FormSubmit ではなく Apps Script に注文を送信します。
未設定の場合は従来どおり FormSubmit に送信します（在庫自動減算なし）。

## 在庫をサイト表示に反映する

Apps Script がシートの在庫を自動減算しても、静的サイトの表示は再ビルドまで更新されません。
在庫表示を更新したいときは:

```bash
node scripts/sync-stock-from-sheet.mjs --csv "https://docs.google.com/spreadsheets/d/<ID>/export?format=csv&gid=0"
```

その後、変更された `products.json` をコミット&プッシュしてデプロイします。

> CSV URL はスプレッドシートを「リンクを知っている全員が閲覧可」で共有した場合の公開CSV形式を想定しています。
> 公開JSONには在庫の実数は書き出されません。売切れは `stock: 0`、残りわずか（1〜3）は `stock: -1`、それ以外は `stock: null` として反映されます。実数はスプレッドシート上でのみ管理してください。
