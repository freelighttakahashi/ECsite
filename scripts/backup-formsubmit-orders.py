#!/usr/bin/env python3
"""Back up FormSubmit submissions locally and optionally to Cloudflare R2.

Environment variables:
  FORMSUBMIT_API_KEY (required)
    FormSubmit API key. Request it with:
    https://formsubmit.co/api/get-apikey/<shop-email>

  R2_ACCOUNT_ID, R2_ACCESS_KEY_ID, R2_SECRET_ACCESS_KEY, R2_BUCKET (optional)
    When all four are set, the backup is also uploaded to R2.

  R2_PREFIX (optional)
    Key prefix in the bucket. Defaults to "orders".

Usage:
  FORMSUBMIT_API_KEY=... python3 scripts/backup-formsubmit-orders.py
"""
from __future__ import annotations

import csv
import hashlib
import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "data" / "orders"
JSON_PATH = OUT_DIR / "formsubmit-submissions.json"
CSV_PATH = OUT_DIR / "formsubmit-submissions.csv"
API_BASE = "https://formsubmit.co/api/get-submissions"

CSV_FIELDS = [
    "order_number",
    "submitted_at",
    "name",
    "email",
    "phone",
    "address",
    "note",
    "order_total_ex_tax",
    "order_total_incl_tax",
    "order_items",
    "message",
    "form_url",
]


def fetch_submissions(api_key: str) -> list[dict[str, Any]]:
    url = f"{API_BASE}/{urllib.parse.quote(api_key, safe='')}"
    request = urllib.request.Request(
        url,
        headers={
            "Accept": "application/json",
            "User-Agent": "freelight-order-backup/1.0",
        },
    )
    try:
        with urllib.request.urlopen(request, timeout=30) as response:
            payload = json.load(response)
    except (urllib.error.URLError, json.JSONDecodeError) as exc:
        raise SystemExit(f"FormSubmit API の取得に失敗しました: {exc}") from exc

    if not payload.get("success"):
        raise SystemExit("FormSubmit API が success=false を返しました。APIキーを確認してください。")

    submissions = payload.get("submissions")
    if not isinstance(submissions, list):
        raise SystemExit("FormSubmit API の submissions が配列ではありません。")

    return submissions


def load_existing(path: Path) -> list[dict[str, Any]]:
    if not path.exists():
        return []
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as exc:
        raise SystemExit(f"既存バックアップの読み込みに失敗しました: {path}: {exc}") from exc

    if isinstance(data, dict):
        data = data.get("submissions", [])

    if not isinstance(data, list):
        raise SystemExit(f"既存バックアップの形式が不正です: {path}")

    return data


def form_data(item: dict[str, Any]) -> dict[str, Any]:
    value = item.get("form_data")
    return value if isinstance(value, dict) else {}


def submitted_at_text(item: dict[str, Any]) -> str:
    value = item.get("submitted_at")
    if isinstance(value, dict):
        return str(value.get("date") or "")
    return str(value or "")


def submission_key(item: dict[str, Any]) -> str:
    data = form_data(item)
    order_number = str(data.get("order_number") or data.get("注文番号") or "").strip()
    if order_number:
        return f"order:{order_number}"

    raw = json.dumps(
        {"submitted_at": item.get("submitted_at"), "form_data": data},
        ensure_ascii=False,
        sort_keys=True,
    )
    return "hash:" + hashlib.sha256(raw.encode("utf-8")).hexdigest()


def merge_submissions(
    existing: list[dict[str, Any]],
    incoming: list[dict[str, Any]],
) -> tuple[list[dict[str, Any]], int, int]:
    by_key: dict[str, dict[str, Any]] = {}
    for item in existing:
        key = submission_key(item)
        by_key[key] = item

    added = 0
    updated = 0
    for item in incoming:
        key = submission_key(item)
        if key in by_key:
            if by_key[key] != item:
                updated += 1
            by_key[key] = item
        else:
            added += 1
            by_key[key] = item

    merged = sorted(by_key.values(), key=submitted_at_text, reverse=True)
    return merged, added, updated


def write_json(path: Path, submissions: list[dict[str, Any]]) -> None:
    temp_path = path.with_suffix(path.suffix + ".tmp")
    temp_path.write_text(
        json.dumps(submissions, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    temp_path.replace(path)


def write_csv(path: Path, submissions: list[dict[str, Any]]) -> None:
    temp_path = path.with_suffix(path.suffix + ".tmp")
    with temp_path.open("w", encoding="utf-8-sig", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=CSV_FIELDS)
        writer.writeheader()
        for item in submissions:
            data = form_data(item)
            writer.writerow(
                {
                    "order_number": data.get("order_number") or data.get("注文番号") or "",
                    "submitted_at": submitted_at_text(item),
                    "name": data.get("name") or "",
                    "email": data.get("email") or "",
                    "phone": data.get("phone") or "",
                    "address": data.get("address") or "",
                    "note": data.get("note") or "",
                    "order_total_ex_tax": data.get("order_total_ex_tax") or "",
                    "order_total_incl_tax": data.get("order_total_incl_tax") or "",
                    "order_items": data.get("order_items") or "",
                    "message": data.get("message") or "",
                    "form_url": item.get("form_url") or "",
                }
            )
    temp_path.replace(path)


def upload_to_r2(paths: list[Path]) -> None:
    required = (
        "R2_ACCOUNT_ID",
        "R2_ACCESS_KEY_ID",
        "R2_SECRET_ACCESS_KEY",
        "R2_BUCKET",
    )
    if not all(os.environ.get(name) for name in required):
        print("R2 環境変数が未設定のため、R2 へのアップロードをスキップしました。")
        return

    try:
        import boto3
        from botocore.config import Config
    except ImportError:
        print("boto3 がインストールされていないため、R2 へのアップロードをスキップしました。")
        return

    account_id = os.environ["R2_ACCOUNT_ID"]
    bucket = os.environ["R2_BUCKET"]
    prefix = os.environ.get("R2_PREFIX", "orders").strip("/")
    day = datetime.now(timezone.utc).date().isoformat()

    client = boto3.client(
        "s3",
        endpoint_url=f"https://{account_id}.r2.cloudflarestorage.com",
        aws_access_key_id=os.environ["R2_ACCESS_KEY_ID"],
        aws_secret_access_key=os.environ["R2_SECRET_ACCESS_KEY"],
        region_name="auto",
        config=Config(signature_version="s3v4"),
    )

    for path in paths:
        content_type = "application/json" if path.suffix == ".json" else "text/csv; charset=utf-8"
        for key in (f"{prefix}/latest/{path.name}", f"{prefix}/{day}/{path.name}"):
            client.upload_file(
                str(path),
                bucket,
                key,
                ExtraArgs={"ContentType": content_type},
            )
            print(f"R2 へアップロード: {key}")


def main() -> int:
    api_key = os.environ.get("FORMSUBMIT_API_KEY", "").strip()
    if not api_key:
        print(
            "FORMSUBMIT_API_KEY が未設定です。FormSubmit API キーを取得して設定してください。",
            file=sys.stderr,
        )
        return 1

    OUT_DIR.mkdir(parents=True, exist_ok=True)

    incoming = fetch_submissions(api_key)
    existing = load_existing(JSON_PATH)
    merged, added, updated = merge_submissions(existing, incoming)

    write_json(JSON_PATH, merged)
    write_csv(CSV_PATH, merged)

    print(
        f"取得: {len(incoming)}件 / 追加: {added}件 / 更新: {updated}件 "
        f"/ 保存合計: {len(merged)}件"
    )
    print(f"保存先: {JSON_PATH}")
    print(f"保存先: {CSV_PATH}")

    upload_to_r2([JSON_PATH, CSV_PATH])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
