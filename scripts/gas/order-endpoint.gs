/**
 * FREELIGHT 注文エンドポイント（Google Apps Script Web App）
 *
 * 役割:
 * - 在庫確認
 * - 在庫減算（スプレッドシート）
 * - 注文通知メール送信
 * - 通知メール送信に失敗した場合は、減算した在庫を元に戻す（ロールバック）
 *
 * デプロイ:
 * 1. Googleスプレッドシートに紐づくApps Scriptプロジェクトとして配置
 * 2. 「デプロイ」>「新しいデプロイ」> 種類: ウェブアプリ
 *    - 実行するユーザー: 自分
 *    - アクセスできるユーザー: 全員
 * 3. 発行されたURLをフロント側の NEXT_PUBLIC_ORDER_ENDPOINT に設定
 *
 * シート構成（"stock" シート）:
 *   A列: product_id
 *   B列: stock（整数）
 *   C列: title（任意・管理用）
 * 1行目はヘッダー。
 */

const CONFIG = {
  STOCK_SHEET_NAME: 'stock',
  NOTIFY_TO: 'your-shop@example.com', // TODO: 本番の受信先メールアドレスに変更
  NOTIFY_SUBJECT_PREFIX: '【FREELIGHT】新規注文',
  SHOP_NAME: 'FREELIGHT',
};

function doPost(e) {
  try {
    const body = JSON.parse((e && e.postData && e.postData.contents) || '{}');
    if (body.action !== 'order') {
      return json_({ ok: false, error: 'BAD_REQUEST', message: 'Unknown action' });
    }
    return json_(handleOrder_(body.order || {}));
  } catch (err) {
    return json_({ ok: false, error: 'SERVER_ERROR', message: String(err && err.message || err) });
  }
}

function doGet() {
  // 簡易ヘルスチェック（在庫数は非公開）
  return json_({ ok: true, service: 'freelight-order-endpoint' });
}

function handleOrder_(order) {
  // --- 入力チェック ---
  const honeypot = String(order.honeypot || '');
  if (honeypot) {
    return { ok: false, error: 'BAD_REQUEST', message: '送信できませんでした。' };
  }

  const orderNumber = String(order.orderNumber || ('FL-' + Date.now()));
  const customerName = String(order.customerName || '').trim();
  const email = String(order.email || '').trim();
  const address = String(order.address || '').trim();
  const items = Array.isArray(order.items) ? order.items : [];

  if (!customerName || !email || !address || items.length === 0) {
    return { ok: false, error: 'BAD_REQUEST', message: '注文情報が不足しています。' };
  }

  // --- 排他ロック（同時注文による在庫の二重減算を防ぐ） ---
  const lock = LockService.getScriptLock();
  lock.waitLock(30 * 1000);
  try {
    const sheet = getStockSheet_();
    const table = readStockTable_(sheet); // { rows, indexById }

    // --- 在庫確認 ---
    const shortages = [];
    for (const item of items) {
      const id = String(item.id);
      const qty = toInt_(item.qty);
      if (qty <= 0) return { ok: false, error: 'BAD_REQUEST', message: '数量が不正です。' };

      const rowIndex = table.indexById[id];
      if (rowIndex === undefined) {
        // シートに行がない商品は在庫管理対象外として扱う（減算しない）
        continue;
      }
      const currentStock = toInt_(table.rows[rowIndex].stock);
      if (currentStock < qty) {
        shortages.push({ id: id, title: String(item.title || id), requested: qty, available: Math.max(0, currentStock) });
      }
    }

    if (shortages.length > 0) {
      const detail = shortages.map(s => `${s.title}（残り${s.available}）`).join('、');
      return {
        ok: false,
        error: 'STOCK_SHORTAGE',
        message: `在庫が不足している商品があります: ${detail}`,
        soldOutIds: shortages.filter(s => s.available <= 0).map(s => s.id),
      };
    }

    // --- 在庫減算（変更前の値を保持） ---
    const changes = []; // { rowIndex, prevStock, nextStock, id }
    for (const item of items) {
      const id = String(item.id);
      const qty = toInt_(item.qty);
      const rowIndex = table.indexById[id];
      if (rowIndex === undefined) continue; // 管理対象外
      const prevStock = toInt_(table.rows[rowIndex].stock);
      const nextStock = prevStock - qty;
      table.rows[rowIndex].stock = nextStock;
      changes.push({ rowIndex: rowIndex, prevStock: prevStock, nextStock: nextStock, id: id });
    }

    // シートへ反映（減算）
    applyStockChanges_(sheet, table, changes);

    // --- 注文通知メール送信（失敗したら減算をロールバック） ---
    try {
      sendOrderMail_(order, orderNumber);
    } catch (mailErr) {
      // ロールバック: 減算を元に戻す
      try {
        rollbackStockChanges_(sheet, table, changes);
      } catch (rollbackErr) {
        // ロールバック自体も失敗した場合は重大エラーとして返す
        return {
          ok: false,
          error: 'MAIL_AND_ROLLBACK_FAILED',
          message: '注文通知メール送信に失敗し、在庫の自動復元にも失敗しました。至急ショップへ連絡してください。',
          detail: String(mailErr && mailErr.message || mailErr),
          rollbackDetail: String(rollbackErr && rollbackErr.message || rollbackErr),
        };
      }
      return {
        ok: false,
        error: 'MAIL_FAILED',
        message: '注文通知メールの送信に失敗したため、在庫を元に戻して注文をキャンセルしました。時間をおいて再度お試しください。',
        detail: String(mailErr && mailErr.message || mailErr),
      };
    }

    return { ok: true, orderNumber: orderNumber };
  } finally {
    lock.releaseLock();
  }
}

function getStockSheet_() {
  const ss = SpreadsheetApp.getActiveSpreadsheet();
  const sheet = ss.getSheetByName(CONFIG.STOCK_SHEET_NAME);
  if (!sheet) throw new Error('Stock sheet not found: ' + CONFIG.STOCK_SHEET_NAME);
  return sheet;
}

function readStockTable_(sheet) {
  const values = sheet.getDataRange().getValues();
  if (values.length < 2) return { rows: [], indexById: {} };
  const headers = values[0].map(h => String(h).trim().toLowerCase());
  const idCol = findHeader_(headers, ['product_id', 'id', '商品id']);
  const stockCol = findHeader_(headers, ['stock', '在庫数', '在庫']);
  if (idCol === -1 || stockCol === -1) {
    throw new Error('stockシートに product_id / stock 列が必要です');
  }

  const rows = [];
  const indexById = {};
  for (let i = 1; i < values.length; i++) {
    const id = String(values[i][idCol]).trim();
    if (!id) continue;
    const row = {
      sheetRow: i + 1, // 1-based
      id: id,
      stock: toInt_(values[i][stockCol]),
    };
    indexById[id] = rows.length;
    rows.push(row);
  }
  return { rows: rows, indexById: indexById };
}

function findHeader_(headers, candidates) {
  for (const c of candidates) {
    const idx = headers.indexOf(c);
    if (idx !== -1) return idx;
  }
  return -1;
}

function toInt_(v) {
  const n = Number(v);
  if (!Number.isFinite(n)) return 0;
  return Math.floor(n);
}

function applyStockChanges_(sheet, table, changes) {
  // stock列を特定して個別セル更新（他の列を壊さない）
  const headers = sheet.getRange(1, 1, 1, sheet.getLastColumn()).getValues()[0]
    .map(h => String(h).trim().toLowerCase());
  const stockCol = findHeader_(headers, ['stock', '在庫数', '在庫']);
  if (stockCol === -1) throw new Error('stock列が見つかりません');
  for (const ch of changes) {
    const row = table.rows[ch.rowIndex];
    sheet.getRange(row.sheetRow, stockCol + 1).setValue(ch.nextStock);
  }
}

function rollbackStockChanges_(sheet, table, changes) {
  const headers = sheet.getRange(1, 1, 1, sheet.getLastColumn()).getValues()[0]
    .map(h => String(h).trim().toLowerCase());
  const stockCol = findHeader_(headers, ['stock', '在庫数', '在庫']);
  if (stockCol === -1) throw new Error('stock列が見つかりません（ロールバック）');
  for (const ch of changes) {
    const row = table.rows[ch.rowIndex];
    sheet.getRange(row.sheetRow, stockCol + 1).setValue(ch.prevStock);
  }
}

function sendOrderMail_(order, orderNumber) {
  const to = CONFIG.NOTIFY_TO;
  if (!to || to.indexOf('example.com') !== -1) {
    throw new Error('通知先メールアドレス(CONFIG.NOTIFY_TO)が未設定です');
  }

  const subject = `${CONFIG.NOTIFY_SUBJECT_PREFIX} ${orderNumber}`;
  const lines = [];
  lines.push(`ショップ: ${CONFIG.SHOP_NAME}`);
  lines.push(`注文番号: ${orderNumber}`);
  lines.push(`日時: ${new Date().toLocaleString('ja-JP')}`);
  lines.push('');
  lines.push('【お客様情報】');
  lines.push(`お名前: ${order.customerName || ''}`);
  lines.push(`メール: ${order.email || ''}`);
  lines.push(`電話: ${order.phone || '-'}`);
  lines.push(`住所: ${order.address || ''}`);
  lines.push(`備考: ${order.note || '-'}`);
  lines.push('');
  lines.push('【注文商品】');
  const items = Array.isArray(order.items) ? order.items : [];
  for (const item of items) {
    lines.push(`- [商品ID: ${item.id}] ${item.title}`);
    lines.push(`  単価: ${Number(item.price_ex_tax || 0).toLocaleString()}円（税抜）/ ${Number(item.price_incl_tax || 0).toLocaleString()}円（税込） × ${item.qty}`);
    lines.push(`  小計: ${Number(item.subtotal_ex_tax || 0).toLocaleString()}円（税抜）/ ${Number(item.subtotal_incl_tax || 0).toLocaleString()}円（税込）`);
  }
  lines.push('');
  lines.push(`合計（税抜）: ${Number(order.totalExTax || 0).toLocaleString()}円`);
  lines.push(`合計（税込）: ${Number(order.totalInclTax || 0).toLocaleString()}円`);
  lines.push('');
  lines.push('---');
  lines.push('このメールは注文受付エンドポイントから自動送信されました。');

  const body = lines.join('\n');

  // MailApp.sendEmail は Apps Script からの送信。失敗時は例外になる。
  MailApp.sendEmail({
    to: to,
    replyTo: String(order.email || ''),
    subject: subject,
    body: body,
  });
}

function json_(obj) {
  return ContentService
    .createTextOutput(JSON.stringify(obj))
    .setMimeType(ContentService.MimeType.JSON);
}
