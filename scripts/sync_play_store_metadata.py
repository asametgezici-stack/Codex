# -*- coding: utf-8 -*-
"""Sync Codex Google Play Store listings, details, TR feature graphic, and subscription listings via official API."""
import argparse
import json
import os
import sys
from pathlib import Path
from google.oauth2 import service_account
from googleapiclient.discovery import build
from googleapiclient.errors import HttpError
from googleapiclient.http import MediaFileUpload

ROOT = Path(__file__).resolve().parent.parent
META_PATH = ROOT / "store_metadata" / "play_store_metadata.json"
TR_GRAPHIC_CANDIDATES = [
    ROOT / "store_metadata" / "feature_graphics" / "codex_feature_graphic_tr.png",
    ROOT / "store_metadata" / "feature_graphics" / "feature_graphic_tr.png",
]


def get_key_path() -> str:
    env_p = os.environ.get("PLAY_SERVICE_ACCOUNT_JSON") or os.environ.get("GOOGLE_APPLICATION_CREDENTIALS")
    if env_p and os.path.exists(env_p):
        return env_p
    default_p = os.path.join(os.environ.get("USERPROFILE", ""), ".gemini", "secrets", "ga-service-account.json")
    if os.path.exists(default_p):
        return default_p
    raise FileNotFoundError("Play Store service account JSON not found.")


def main():
    parser = argparse.ArgumentParser(description="Sync Google Play Store metadata for Codex")
    parser.add_argument("--dry-run", action="store_true", help="Validate edit without committing")
    parser.add_argument("--upload-tr-graphic", action="store_true", help="Upload Turkish 1024x500 feature graphic to tr-TR")
    parser.add_argument("--sync-subscription", action="store_true", help="Localize codex_premium_monthly subscription listings")
    args = parser.parse_args()

    meta = json.loads(META_PATH.read_text(encoding="utf-8"))
    pkg = meta["packageName"]
    listings = meta["listings"]
    details = meta["details"]

    creds = service_account.Credentials.from_service_account_file(
        get_key_path(),
        scopes=["https://www.googleapis.com/auth/androidpublisher"],
    )
    svc = build("androidpublisher", "v3", credentials=creds, cache_discovery=False)

    edit = svc.edits().insert(packageName=pkg, body={}).execute()
    eid = edit["id"]
    print(f"Opened Play edit {eid} for {pkg}")

    ok_locales = []
    failed_locales = []
    try:
        # 1. Update App Details (fix http:// -> https://codexstories.com)
        svc.edits().details().update(
            packageName=pkg,
            editId=eid,
            body=details,
        ).execute()
        print(f"Updated app details: {details}")

        # 2. Update/Create Store Listings across all locales
        for loc, item in listings.items():
            body = {
                "language": loc,
                "title": item["title"],
                "shortDescription": item["shortDescription"],
                "fullDescription": item["fullDescription"],
            }
            try:
                svc.edits().listings().update(
                    packageName=pkg,
                    editId=eid,
                    language=loc,
                    body=body,
                ).execute()
                ok_locales.append(loc)
            except HttpError as e:
                failed_locales.append((loc, str(e)[:180]))
                print(f"  [SKIP] {loc}: {e.status_code} {e._get_reason()}")

        print(f"Listings updated: {len(ok_locales)} OK, {len(failed_locales)} skipped")

        # 3. Upload Turkish Feature Graphic to tr-TR (if requested & present)
        if args.upload_tr_graphic:
            tr_png = next((p for p in TR_GRAPHIC_CANDIDATES if p.exists()), None)
            if not tr_png:
                fg_dir = ROOT / "store_metadata" / "feature_graphics"
                if fg_dir.exists():
                    matches = [p for p in fg_dir.glob("*tr*.png")]
                    if matches:
                        tr_png = matches[0]
            if tr_png and tr_png.exists():
                media = MediaFileUpload(str(tr_png), mimetype="image/png")
                svc.edits().images().upload(
                    packageName=pkg,
                    editId=eid,
                    language="tr-TR",
                    imageType="featureGraphic",
                    media_body=media,
                ).execute()
                print(f"Uploaded TR feature graphic ({tr_png.name}) to tr-TR")
            else:
                print("TR feature graphic not found; skipped")

        # 4. Validate or Commit
        svc.edits().validate(packageName=pkg, editId=eid).execute()
        print("Play edit validation PASSED!")

        if args.dry_run:
            svc.edits().delete(packageName=pkg, editId=eid).execute()
            print("Dry-run complete (edit deleted without committing).")
        else:
            try:
                svc.edits().commit(packageName=pkg, editId=eid).execute()
                print("Play edit COMMITTED cleanly!")
            except HttpError as commit_err:
                if "changesNotSentForReview" in str(commit_err):
                    svc.edits().commit(
                        packageName=pkg,
                        editId=eid,
                        changesNotSentForReview=True,
                    ).execute()
                    print("Play edit COMMITTED (changesNotSentForReview=True; ready in Play Console)!")
                else:
                    raise
    except Exception:
        try:
            svc.edits().delete(packageName=pkg, editId=eid).execute()
        except Exception:
            pass
        raise

    # 5. Optional Subscription localization (codex_premium_monthly)
    if args.sync_subscription and not args.dry_run:
        try:
            sub = svc.monetization().subscriptions().get(
                packageName=pkg, productId="codex_premium_monthly"
            ).execute()
            sub_listings = []
            for loc in ok_locales:
                item = listings[loc]
                sub_listings.append({
                    "languageCode": loc,
                    "title": item["subTitle"][:40],
                    "description": item["subDescription"][:80],
                    "benefits": item["subBenefits"][:4],
                })
            sub["listings"] = sub_listings
            svc.monetization().subscriptions().patch(
                packageName=pkg,
                productId="codex_premium_monthly",
                updateMask="listings",
                regionsVersion_version="2022/02",
                body=sub,
            ).execute()
            print(f"Updated codex_premium_monthly subscription listings across {len(sub_listings)} locales!")
        except HttpError as sub_err:
            print(f"[INFO] Subscription localization skipped ({sub_err.status_code}): {sub_err._get_reason()}")

    if failed_locales:
        print("Skipped locales detail:", json.dumps(failed_locales, ensure_ascii=False))


if __name__ == "__main__":
    main()
