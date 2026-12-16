#!/usr/bin/env node
/**
 * Googleスプレッドシート（CSV公開URL）から在庫数を読み取り、
 * products.json の stock フィールドを更新する。
 *
 * 使い方:
 *   node scripts/sync-stock-from-sheet.mjs --csv "https://docs.google.com/spreadsheets/d/.../export?format=csv&gid=0"
 *   # または
 *   STOCK_CSV_URL="..." node scripts/sync-stock-from-sheet.mjs
 *
 * シート列:
 *   product_id (または id) , stock , (任意: title)
 *
 * 注意:
 * - 在庫数は非公開のため、公開JSONには実数を書き込みません。
 * - stock <= 0: stock: 0（売切れ）
 * - stock 1〜3: stock: -1（残りわずか。実数は公開しない）
 * - stock > 3 または空欄: stock: null（在庫あり/管理対象外）
 * - シートに存在しない商品は stock を変更しません。
 */
import fs from "node:fs";
import path from "node:path";

const ROOT = path.resolve(path.dirname(new URL(import.meta.url).pathname), "..");
const FILES = [
  "web/data/products.json",
  "web/public/data/products.json",
  "data/raw/products.json",
];

function arg(name) {
  const i = process.argv.indexOf(name);
  return i >= 0 ? process.argv[i + 1] : undefined;
}

function parseCsv(text) {
  // Simple CSV parser (handles quoted fields and commas/newlines inside quotes)
  const rows = [];
  let row = [];
  let field = "";
  let inQuotes = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    const next = text[i + 1];
    if (inQuotes) {
      if (c === '"' && next === '"') { field += '"'; i++; continue; }
      if (c === '"') { inQuotes = false; continue; }
      field += c;
      continue;
    }
    if (c === '"') { inQuotes = true; continue; }
    if (c === ',') { row.push(field); field = ""; continue; }
    if (c === '\n') { row.push(field); rows.push(row); row = []; field = ""; continue; }
    if (c === '\r') continue;
    field += c;
  }
  if (field.length > 0 || row.length > 0) { row.push(field); rows.push(row); }
  return rows;
}

function normalizeHeader(h) {
  return String(h || "").trim().toLowerCase().replace(/^\uFEFF/, "");
}

async function main() {
  const csvUrl = arg("--csv") || process.env.STOCK_CSV_URL;
  if (!csvUrl) {
    console.error("ERROR: CSV URL が必要です。--csv または STOCK_CSV_URL を指定してください。");
    process.exit(1);
  }

  const res = await fetch(csvUrl);
  if (!res.ok) {
    console.error(`ERROR: CSV取得に失敗しました (${res.status})`);
    process.exit(1);
  }
  const csvText = await res.text();
  const rows = parseCsv(csvText);
  if (rows.length < 2) {
    console.error("ERROR: CSVにデータがありません。");
    process.exit(1);
  }

  const headers = rows[0].map(normalizeHeader);
  const idIdx = headers.findIndex((h) => ["product_id", "id", "商品id"].includes(h));
  const stockIdx = headers.findIndex((h) => ["stock", "在庫数", "在庫"].includes(h));
  if (idIdx < 0 || stockIdx < 0) {
    console.error("ERROR: CSVに product_id/id と stock 列が必要です。");
    process.exit(1);
  }

  const stockMap = new Map();
  for (const row of rows.slice(1)) {
    const id = String(row[idIdx] ?? "").trim();
    if (!id) continue;
    const rawStock = String(row[stockIdx] ?? "").trim();
    if (rawStock === "") {
      stockMap.set(id, null); // 管理対象外
    } else {
      const n = Number(rawStock);
      if (!Number.isFinite(n)) {
        console.warn(`WARN: product_id=${id} の stock が数値ではありません: "${rawStock}"`);
        continue;
      }
      // 公開JSONには実数を入れない（在庫数は非公開）。
      const v = Math.floor(n);
      if (v <= 0) stockMap.set(id, 0);       // 売切れ
      else if (v <= 3) stockMap.set(id, -1);  // 残りわずか（実数は出さない）
      else stockMap.set(id, null);            // 在庫あり
    }
    }
  }

  console.log(`CSVから ${stockMap.size} 件の在庫情報を読み込みました。`);

  for (const rel of FILES) {
    const file = path.join(ROOT, rel);
    if (!fs.existsSync(file)) {
      console.warn(`SKIP: ${rel} が見つかりません`);
      continue;
    }
    const json = JSON.parse(fs.readFileSync(file, "utf-8").replace(/^\uFEFF/, ""));
    let changed = 0;
    for (const p of json) {
      const id = String(p.id);
      if (!stockMap.has(id)) continue;
      const next = stockMap.get(id);
      if (p.stock !== next) {
        p.stock = next;
        changed++;
      }
    }
    fs.writeFileSync(file, JSON.stringify(json, null, 2) + "\n");
    console.log(`UPDATED: ${rel} (${changed}件変更)`);
  }
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
