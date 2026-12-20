# -*- coding: utf-8 -*-
"""Upload signed AAB, 83-locale store listings, and 83-locale release notes to Google Play Production."""
import argparse
import json
import os
import sys
from pathlib import Path
import httplib2
from google.oauth2 import service_account
from google_auth_httplib2 import AuthorizedHttp
from googleapiclient.discovery import build
from googleapiclient.errors import HttpError
from googleapiclient.http import MediaFileUpload

ROOT = Path(__file__).resolve().parent.parent
META_PATH = ROOT / "store_metadata" / "play_store_metadata.json"
DEFAULT_AAB = ROOT / "build" / "app" / "outputs" / "bundle" / "release" / "app-release.aab"


def get_key_path() -> str:
    env_p = os.environ.get("PLAY_SERVICE_ACCOUNT_JSON") or os.environ.get("GOOGLE_APPLICATION_CREDENTIALS")
    if env_p and os.path.exists(env_p):
        return env_p
    default_p = os.path.join(os.environ.get("USERPROFILE", ""), ".gemini", "secrets", "ga-service-account.json")
    if os.path.exists(default_p):
        return default_p
    raise FileNotFoundError("Play Store service account JSON not found.")


def main():
    parser = argparse.ArgumentParser(description="Deploy Codex AAB + localized listings & release notes to Play Store")
    parser.add_argument("--aab", default=str(DEFAULT_AAB), help="Path to signed release .aab")
    parser.add_argument("--track", default="production", help="Target track (default: production)")
    parser.add_argument("--release-name", default="", help="Override release name (default: V<version>+<vc>)")
    parser.add_argument("--status", default="completed", choices=["completed", "draft", "inProgress"], help="Release status")
    parser.add_argument("--dry-run", action="store_true", help="Validate everything without committing")
    parser.add_argument("--skip-listings", action="store_true", help="Skip updating store listings")
    parser.add_argument("--sync-subscription", action="store_true", help="Also localize codex_premium_monthly subscription")
    args = parser.parse_args()

    aab_path = Path(args.aab)
    if not aab_path.exists():
        raise FileNotFoundError(f"AAB not found: {aab_path}")
    aab_mb = aab_path.stat().st_size / (1024 * 1024)
    print(f"AAB ready: {aab_path} ({aab_mb:.2f} MB)")

    meta = json.loads(META_PATH.read_text(encoding="utf-8"))
    pkg = meta["packageName"]
    listings = meta["listings"]
    details = meta["details"]
    ver_name = meta.get("releaseVersionName", "4.0.0")

    creds = service_account.Credentials.from_service_account_file(
        get_key_path(),
        scopes=["https://www.googleapis.com/auth/androidpublisher"],
    )
    # 600s socket timeout so Play's server-side verification of 180+ MB AAB never hits the 60s default,
    # and exclude HTTP 308 (Resume Incomplete) from httplib2 redirect handling for resumable uploads.
    import socket
    socket.setdefaulttimeout(600)
    raw_http = httplib2.Http(timeout=600)
    raw_http.redirect_codes = set(raw_http.redirect_codes) - {308}
    authed_http = AuthorizedHttp(creds, http=raw_http)
    svc = build("androidpublisher", "v3", http=authed_http, cache_discovery=False)

    edit = svc.edits().insert(packageName=pkg, body={}).execute()
    eid = edit["id"]
    print(f"Opened Play edit {eid} for {pkg}")

    ok_locales = []
    failed_locales = []
    try:
        # 1. Update App Details
        svc.edits().details().update(
            packageName=pkg,
            editId=eid,
            body=details,
        ).execute()
        print(f"Updated app details: {details}")

        # 2. Update/Create ALL Store Listings (never touches screenshots or feature graphics!)
        if not args.skip_listings:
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
                    print(f"  [LISTING SKIP] {loc}: {e.status_code} {e._get_reason()}")
            print(f"Listings updated: {len(ok_locales)} OK, {len(failed_locales)} skipped")
        else:
            ok_locales = list(listings.keys())

        # 3. Upload signed AAB bundle
        print(f"Uploading AAB ({aab_mb:.2f} MB) to Play Store...")
        media = MediaFileUpload(
            str(aab_path),
            mimetype="application/octet-stream",
            resumable=True,
            chunksize=10 * 1024 * 1024,
        )
        req = svc.edits().bundles().upload(
            packageName=pkg,
            editId=eid,
            media_body=media,
        )
        bundle_resp = None
        while bundle_resp is None:
            status, bundle_resp = req.next_chunk(num_retries=3)
            if status:
                print(f"  Upload progress: {int(status.progress() * 100)}%", flush=True)
        uploaded_vc = int(bundle_resp["versionCode"])
        print(f"Bundle uploaded! versionCode={uploaded_vc}, sha256={bundle_resp.get('sha256', '')[:16]}...", flush=True)

        # 4. Build localized releaseNotes for all accepted locales (<= 500 chars each)
        release_notes = []
        for loc in ok_locales:
            rn = listings[loc].get("releaseNotes", "").strip()
            if rn:
                assert len(rn) <= 500, f"Release note for {loc} exceeds 500 chars ({len(rn)})"
                release_notes.append({"language": loc, "text": rn})

        rel_name = args.release_name or f"V{ver_name}+{uploaded_vc}"
        track_body = {
            "track": args.track,
            "releases": [
                {
                    "name": rel_name,
                    "versionCodes": [str(uploaded_vc)],
                    "status": args.status,
                    "releaseNotes": release_notes,
                }
            ],
        }
        track_resp = svc.edits().tracks().update(
            packageName=pkg,
            editId=eid,
            track=args.track,
            body=track_body,
        ).execute()
        print(
            f"Track '{args.track}' updated: release='{rel_name}', "
            f"versionCode={uploaded_vc}, status={args.status}, "
            f"releaseNotes={len(release_notes)} locales"
        )

        # 5. Validate edit
        svc.edits().validate(packageName=pkg, editId=eid).execute()
        print("Play edit validation PASSED!")

        if args.dry_run:
            svc.edits().delete(packageName=pkg, editId=eid).execute()
            print("Dry-run complete (edit deleted without committing).")
        else:
            commit_mode = "sentForReview"
            try:
                svc.edits().commit(packageName=pkg, editId=eid).execute()
                print("Play edit COMMITTED cleanly and submitted to production!")
            except HttpError as commit_err:
                if "changesNotSentForReview" in str(commit_err):
                    svc.edits().commit(
                        packageName=pkg,
                        editId=eid,
                        changesNotSentForReview=True,
                    ).execute()
                    commit_mode = "changesNotSentForReview"
                    print("Play edit COMMITTED (changesNotSentForReview=True; ready in Play Console Publishing Overview)!")
                else:
                    raise
            print(f"COMMIT_SUMMARY: track={args.track} versionCode={uploaded_vc} release={rel_name} listings={len(ok_locales)} releaseNotes={len(release_notes)} mode={commit_mode}")
    except Exception:
        try:
            svc.edits().delete(packageName=pkg, editId=eid).execute()
        except Exception:
            pass
        raise

    # 6. Optional Subscription localization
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
