#!/usr/bin/env python3
"""
Sync localized App Store Connect metadata (whatsNew, promotionalText, description)
and optional TestFlight "What to Test" notes directly via App Store Connect API v1.

Environment variables required:
  - APPSTORE_KEY_ID
  - APPSTORE_ISSUER_ID
  - APPSTORE_API_KEY_BASE64  (either Base64-encoded .p8 or raw PEM content)

Optional environment variables / CLI args:
  - --bundle-id          (default: com.codex.story.official)
  - --metadata           (default: store_metadata/app_store_metadata.json)
  - --version            (default: auto-parsed from pubspec.yaml)
  - --create-version     (create new PREPARE_FOR_SUBMISSION version if none editable exists)
  - --sync-testflight    (also sync betaBuildLocalizations for the latest build of this version)
  - --testflight-only    (only sync TestFlight betaBuildLocalizations, skip App Store version)
  - --dry-run            (validate metadata and API access without mutating App Store Connect)
"""

from __future__ import annotations

import argparse
import base64
import binascii
import json
import os
import re
import sys
import time
from pathlib import Path
from typing import Any

import jwt
import requests

API_BASE = "https://api.appstoreconnect.apple.com/v1"
DEFAULT_BUNDLE_ID = "com.codex.story.official"
DEFAULT_SUPPORT_URL = "https://codexstories.com/help"
DEFAULT_MARKETING_URL = "https://codexstories.com"

EDITABLE_STATES = {
    "PREPARE_FOR_SUBMISSION",
    "DEVELOPER_REJECTED",
    "REJECTED",
    "METADATA_REJECTED",
    "INVALID_BINARY",
}

PROMO_ONLY_EDITABLE_STATES = {
    "WAITING_FOR_REVIEW",
    "IN_REVIEW",
    "PENDING_DEVELOPER_RELEASE",
    "READY_FOR_SALE",
    "READY_FOR_DISTRIBUTION",
}


def decode_private_key(raw_value: str) -> str:
    stripped = raw_value.strip()
    if "-----BEGIN PRIVATE KEY-----" in stripped:
        return stripped
    compact = re.sub(r"\s+", "", stripped)
    if len(compact) >= 2 and compact[0] == compact[-1] and compact[0] in ("'", '"'):
        compact = compact[1:-1]
    compact_padded = compact + ("=" * ((-len(compact)) % 4))
    try:
        decoded = base64.b64decode(compact_padded, validate=True).decode("utf-8")
    except (binascii.Error, ValueError, UnicodeDecodeError) as exc:
        raise SystemExit(f"ERROR: Could not decode APPSTORE_API_KEY_BASE64: {exc}") from exc
    if "-----BEGIN PRIVATE KEY-----" not in decoded:
        raise SystemExit("ERROR: Decoded APPSTORE_API_KEY_BASE64 does not contain a PEM private key.")
    return decoded


def read_pubspec_version(repo_root: Path) -> str:
    pubspec = repo_root / "pubspec.yaml"
    if not pubspec.exists():
        return ""
    text = pubspec.read_text(encoding="utf-8")
    match = re.search(r"^version:\s*([^\s+#]+)", text, re.MULTILINE)
    return match.group(1).strip() if match else ""


class AppStoreConnectClient:
    def __init__(self, key_id: str, issuer_id: str, private_key_pem: str) -> None:
        self.key_id = re.sub(r"\s+", "", key_id)
        self.issuer_id = re.sub(r"\s+", "", issuer_id)
        self.private_key_pem = private_key_pem
        self._token: str = ""
        self._token_exp: float = 0.0
        self.session = requests.Session()

    def _get_token(self) -> str:
        now = time.time()
        if self._token and now < self._token_exp - 60:
            return self._token
        exp = int(now) + 1080
        payload = {
            "iss": self.issuer_id,
            "iat": int(now) - 10,
            "exp": exp,
            "aud": "appstoreconnect-v1",
        }
        token = jwt.encode(
            payload,
            self.private_key_pem,
            algorithm="ES256",
            headers={"kid": self.key_id, "typ": "JWT"},
        )
        self._token = token if isinstance(token, str) else token.decode("utf-8")
        self._token_exp = float(exp)
        return self._token

    def request(
        self,
        method: str,
        path_or_url: str,
        params: dict[str, Any] | None = None,
        json_body: dict[str, Any] | None = None,
    ) -> requests.Response:
        url = path_or_url if path_or_url.startswith("http") else f"{API_BASE}{path_or_url}"
        for attempt in range(4):
            headers = {
                "Authorization": f"Bearer {self._get_token()}",
                "Content-Type": "application/json",
            }
            resp = self.session.request(
                method,
                url,
                headers=headers,
                params=params,
                json=json_body,
                timeout=30,
            )
            if resp.status_code in (429, 500, 502, 503, 504) and attempt < 3:
                wait = 2 ** (attempt + 1)
                print(f"  [retry {attempt + 1}] HTTP {resp.status_code} on {method} {url}; sleeping {wait}s...")
                time.sleep(wait)
                continue
            return resp
        return resp

    def paginate(self, path: str, params: dict[str, Any] | None = None) -> list[dict[str, Any]]:
        items: list[dict[str, Any]] = []
        next_url: str | None = path
        next_params = dict(params or {})
        while next_url:
            resp = self.request("GET", next_url, params=next_params)
            if not resp.ok:
                raise RuntimeError(f"GET {next_url} failed ({resp.status_code}): {resp.text[:500]}")
            data = resp.json()
            items.extend(data.get("data", []))
            next_url = data.get("links", {}).get("next")
            next_params = None
        return items


def format_api_error(resp: requests.Response) -> str:
    try:
        payload = resp.json()
        errs = payload.get("errors") or []
        parts = []
        for err in errs:
            code = err.get("code", "")
            detail = err.get("detail") or err.get("title") or ""
            pointer = (err.get("source") or {}).get("pointer", "")
            parts.append(f"{code} {pointer}: {detail}".strip())
        if parts:
            return "; ".join(parts)
    except Exception:
        pass
    return resp.text[:400]


def validate_metadata(metadata: dict[str, dict[str, str]]) -> None:
    if not metadata:
        raise SystemExit("ERROR: Metadata JSON is empty.")
    errors: list[str] = []
    for locale, fields in metadata.items():
        if not isinstance(fields, dict):
            errors.append(f"{locale}: value must be an object")
            continue
        promo = fields.get("promotionalText", "")
        whats_new = fields.get("whatsNew", "")
        desc = fields.get("description", "")
        if promo and len(promo) > 170:
            errors.append(f"{locale}: promotionalText exceeds 170 chars ({len(promo)})")
        if whats_new and len(whats_new) > 4000:
            errors.append(f"{locale}: whatsNew exceeds 4000 chars ({len(whats_new)})")
        if desc and len(desc) > 4000:
            errors.append(f"{locale}: description exceeds 4000 chars ({len(desc)})")
        if not desc.strip():
            errors.append(f"{locale}: missing description")
        if not whats_new.strip():
            errors.append(f"{locale}: missing whatsNew")
    if errors:
        raise SystemExit("Metadata validation failed:\n  - " + "\n  - ".join(errors))


def find_or_create_editable_version(
    client: AppStoreConnectClient,
    app_id: str,
    target_version: str,
    create_if_missing: bool,
    dry_run: bool,
) -> tuple[dict[str, Any] | None, str]:
    versions = client.paginate(
        f"/apps/{app_id}/appStoreVersions",
        params={"filter[platform]": "IOS", "limit": "50"},
    )
    print(f"Found {len(versions)} iOS App Store version(s):")
    for v in versions[:8]:
        attrs = v.get("attributes", {})
        print(f"  - id={v['id']} version={attrs.get('versionString')} state={attrs.get('appStoreState')}")

    # 1. Exact version match in an editable state
    for v in versions:
        attrs = v.get("attributes", {})
        if attrs.get("versionString") == target_version and attrs.get("appStoreState") in EDITABLE_STATES:
            return v, attrs.get("appStoreState", "")

    # 2. Any editable version (e.g. existing PREPARE_FOR_SUBMISSION draft)
    for v in versions:
        attrs = v.get("attributes", {})
        state = attrs.get("appStoreState", "")
        if state in EDITABLE_STATES:
            current_ver = attrs.get("versionString", "")
            if target_version and current_ver != target_version and not dry_run:
                print(f"Updating editable draft version string {current_ver} -> {target_version}...")
                patch_resp = client.request(
                    "PATCH",
                    f"/appStoreVersions/{v['id']}",
                    json_body={
                        "data": {
                            "type": "appStoreVersions",
                            "id": v["id"],
                            "attributes": {"versionString": target_version},
                        }
                    },
                )
                if patch_resp.ok:
                    print(f"Updated versionString to {target_version}.")
                else:
                    print(f"WARNING: Could not rename versionString ({patch_resp.status_code}): {format_api_error(patch_resp)}")
            return v, state

    # 3. Create new PREPARE_FOR_SUBMISSION version if allowed
    if create_if_missing and target_version:
        if dry_run:
            print(f"[dry-run] Would create new iOS App Store version {target_version}.")
            return None, "DRY_RUN_NEW"
        print(f"No editable iOS draft found; creating App Store version {target_version}...")
        create_resp = client.request(
            "POST",
            "/appStoreVersions",
            json_body={
                "data": {
                    "type": "appStoreVersions",
                    "attributes": {
                        "platform": "IOS",
                        "versionString": target_version,
                    },
                    "relationships": {
                        "app": {
                            "data": {"type": "apps", "id": app_id},
                        }
                    },
                }
            },
        )
        if create_resp.ok:
            created = create_resp.json()["data"]
            state = created.get("attributes", {}).get("appStoreState", "PREPARE_FOR_SUBMISSION")
            print(f"Created new App Store version {target_version} (id={created['id']}, state={state}).")
            return created, state
        print(f"WARNING: Could not create version {target_version} ({create_resp.status_code}): {format_api_error(create_resp)}")

    # 4. Fallback: latest live/in-review version (can still update promotionalText only!)
    for v in versions:
        attrs = v.get("attributes", {})
        state = attrs.get("appStoreState", "")
        if state in PROMO_ONLY_EDITABLE_STATES:
            print(
                f"NOTE: Version {attrs.get('versionString')} is in state '{state}'. "
                "Only promotionalText can be updated on non-editable versions."
            )
            return v, state

    return None, ""


def sync_app_store_localizations(
    client: AppStoreConnectClient,
    version_obj: dict[str, Any],
    version_state: str,
    metadata: dict[str, dict[str, str]],
    dry_run: bool,
) -> tuple[int, int, int]:
    version_id = version_obj["id"]
    existing_list = client.paginate(
        f"/appStoreVersions/{version_id}/appStoreVersionLocalizations",
        params={"limit": "200"},
    )
    existing_by_locale: dict[str, dict[str, Any]] = {
        item.get("attributes", {}).get("locale", ""): item for item in existing_list
    }
    print(f"Existing localizations on version {version_id}: {len(existing_by_locale)} -> {sorted(existing_by_locale.keys())}")

    promo_only = version_state not in EDITABLE_STATES
    updated = 0
    created = 0
    failed = 0

    for locale, fields in metadata.items():
        whats_new = fields.get("whatsNew", "").strip()
        promo = fields.get("promotionalText", "").strip()
        desc = fields.get("description", "").strip()
        keywords = fields.get("keywords", "").strip()
        support_url = fields.get("supportUrl", "").strip() or DEFAULT_SUPPORT_URL
        marketing_url = fields.get("marketingUrl", "").strip() or DEFAULT_MARKETING_URL

        if locale in existing_by_locale:
            loc_item = existing_by_locale[locale]
            loc_id = loc_item["id"]
            attrs: dict[str, Any] = {}
            if promo_only:
                if promo:
                    attrs["promotionalText"] = promo
            else:
                if desc:
                    attrs["description"] = desc
                if promo:
                    attrs["promotionalText"] = promo
                if keywords:
                    attrs["keywords"] = keywords[:100]
                if whats_new:
                    attrs["whatsNew"] = whats_new
                attrs["supportUrl"] = support_url
                attrs["marketingUrl"] = marketing_url

            if not attrs:
                continue
            if dry_run:
                print(f"  [dry-run] PATCH {locale} (id={loc_id}) keys={list(attrs.keys())}")
                updated += 1
                continue

            resp = client.request(
                "PATCH",
                f"/appStoreVersionLocalizations/{loc_id}",
                json_body={
                    "data": {
                        "type": "appStoreVersionLocalizations",
                        "id": loc_id,
                        "attributes": attrs,
                    }
                },
            )
            # First-ever App Store version rejects `whatsNew`; retry cleanly without `whatsNew`.
            if not resp.ok and "whatsNew" in attrs and resp.status_code in (409, 422):
                err_txt = format_api_error(resp)
                if "whatsNew" in err_txt or "first version" in err_txt.lower() or "ENTITY_ERROR.ATTRIBUTE" in err_txt:
                    retry_attrs = {k: v for k, v in attrs.items() if k != "whatsNew"}
                    resp = client.request(
                        "PATCH",
                        f"/appStoreVersionLocalizations/{loc_id}",
                        json_body={
                            "data": {
                                "type": "appStoreVersionLocalizations",
                                "id": loc_id,
                                "attributes": retry_attrs,
                            }
                        },
                    )
                    if resp.ok:
                        print(f"  [PATCH OK (no whatsNew)] {locale}")
                        updated += 1
                        continue
            if resp.ok:
                print(f"  [PATCH OK] {locale}")
                updated += 1
            else:
                print(f"  [PATCH FAIL] {locale} ({resp.status_code}): {format_api_error(resp)}")
                failed += 1
        else:
            if promo_only:
                print(f"  [SKIP CREATE in {version_state}] {locale}")
                continue
            attrs = {
                "locale": locale,
                "description": desc,
                "promotionalText": promo,
                "whatsNew": whats_new,
                "supportUrl": support_url,
                "marketingUrl": marketing_url,
            }
            if keywords:
                attrs["keywords"] = keywords[:100]
            if dry_run:
                print(f"  [dry-run] POST {locale} keys={list(attrs.keys())}")
                created += 1
                continue

            resp = client.request(
                "POST",
                "/appStoreVersionLocalizations",
                json_body={
                    "data": {
                        "type": "appStoreVersionLocalizations",
                        "attributes": attrs,
                        "relationships": {
                            "appStoreVersion": {
                                "data": {
                                    "type": "appStoreVersions",
                                    "id": version_id,
                                }
                            }
                        },
                    }
                },
            )
            if not resp.ok and resp.status_code in (409, 422):
                err_txt = format_api_error(resp)
                if "whatsNew" in err_txt or "first version" in err_txt.lower() or "ENTITY_ERROR.ATTRIBUTE" in err_txt:
                    retry_attrs = {k: v for k, v in attrs.items() if k != "whatsNew"}
                    resp = client.request(
                        "POST",
                        "/appStoreVersionLocalizations",
                        json_body={
                            "data": {
                                "type": "appStoreVersionLocalizations",
                                "attributes": retry_attrs,
                                "relationships": {
                                    "appStoreVersion": {
                                        "data": {
                                            "type": "appStoreVersions",
                                            "id": version_id,
                                        }
                                    }
                                },
                            }
                        },
                    )
                    if resp.ok:
                        print(f"  [POST OK (no whatsNew)] {locale}")
                        created += 1
                        continue
            if resp.ok:
                print(f"  [POST OK] {locale}")
                created += 1
            else:
                print(f"  [POST FAIL] {locale} ({resp.status_code}): {format_api_error(resp)}")
                failed += 1

    return updated, created, failed


def sync_testflight_notes(
    client: AppStoreConnectClient,
    app_id: str,
    target_version: str,
    metadata: dict[str, dict[str, str]],
    dry_run: bool,
) -> None:
    builds = client.paginate(
        "/builds",
        params={
            "filter[app]": app_id,
            "sort": "-uploadedDate",
            "limit": "10",
            "include": "preReleaseVersion",
        },
    )
    if not builds:
        print("TestFlight: No builds found yet for this app.")
        return

    chosen_build = builds[0]
    build_id = chosen_build["id"]
    build_num = chosen_build.get("attributes", {}).get("version", "")
    state = chosen_build.get("attributes", {}).get("processingState", "")
    print(f"TestFlight: Syncing What to Test notes onto latest build id={build_id} (build={build_num}, state={state}, target={target_version})")

    existing = client.paginate(
        f"/builds/{build_id}/betaBuildLocalizations",
        params={"limit": "200"},
    )
    existing_map = {item.get("attributes", {}).get("locale", ""): item for item in existing}

    ok_count = 0
    fail_count = 0
    for locale, fields in metadata.items():
        whats_new = fields.get("whatsNew", "").strip()
        if not whats_new:
            continue
        if dry_run:
            ok_count += 1
            continue
        if locale in existing_map:
            loc_id = existing_map[locale]["id"]
            resp = client.request(
                "PATCH",
                f"/betaBuildLocalizations/{loc_id}",
                json_body={
                    "data": {
                        "type": "betaBuildLocalizations",
                        "id": loc_id,
                        "attributes": {"whatsNew": whats_new},
                    }
                },
            )
        else:
            resp = client.request(
                "POST",
                "/betaBuildLocalizations",
                json_body={
                    "data": {
                        "type": "betaBuildLocalizations",
                        "attributes": {"locale": locale, "whatsNew": whats_new},
                        "relationships": {
                            "build": {"data": {"type": "builds", "id": build_id}},
                        },
                    }
                },
            )
        if resp.ok:
            ok_count += 1
        else:
            fail_count += 1
            print(f"  [TF FAIL] {locale} ({resp.status_code}): {format_api_error(resp)}")

    print(f"TestFlight notes summary: ok={ok_count}, failed={fail_count}")


def sync_app_info_localizations(
    client: AppStoreConnectClient,
    app_id: str,
    metadata: dict[str, dict[str, str]],
    dry_run: bool,
) -> tuple[int, int, int]:
    """Sync editable App Info localizations (name, subtitle, privacyPolicyUrl) without touching screenshots."""
    infos = client.paginate(f"/apps/{app_id}/appInfos", params={"limit": "20"})
    editable = None
    for inf in infos:
        st = inf.get("attributes", {}).get("appStoreState", "")
        if st in EDITABLE_STATES:
            editable = inf
            break
    if editable is None:
        states = [i.get("attributes", {}).get("appStoreState", "") for i in infos]
        print(f"NOTE: No editable App Info found (states={states}); skipping appInfoLocalizations (name/subtitle/privacy).")
        return 0, 0, 0

    info_id = editable["id"]
    existing_list = client.paginate(f"/appInfos/{info_id}/appInfoLocalizations", params={"limit": "200"})
    existing_by_locale = {x.get("attributes", {}).get("locale", ""): x for x in existing_list}
    updated = created = failed = 0

    for locale, fields in metadata.items():
        name = fields.get("name", "").strip()
        subtitle = fields.get("subtitle", "").strip()
        privacy_url = fields.get("privacyPolicyUrl", "").strip() or "https://codexstories.com/privacy"
        if not name and not subtitle:
            continue
        attrs: dict[str, Any] = {}
        if name:
            attrs["name"] = name[:30]
        if subtitle:
            attrs["subtitle"] = subtitle[:30]
        if privacy_url:
            attrs["privacyPolicyUrl"] = privacy_url

        if locale in existing_by_locale:
            loc_id = existing_by_locale[locale]["id"]
            if dry_run:
                print(f"  [dry-run] PATCH appInfo {locale} name={attrs.get('name')!r}")
                updated += 1
                continue
            resp = client.request(
                "PATCH",
                f"/appInfoLocalizations/{loc_id}",
                json_body={"data": {"type": "appInfoLocalizations", "id": loc_id, "attributes": attrs}},
            )
            if resp.ok:
                updated += 1
            else:
                failed += 1
                print(f"  [APPINFO PATCH FAIL] {locale} ({resp.status_code}): {format_api_error(resp)}")
        else:
            if dry_run:
                print(f"  [dry-run] POST appInfo {locale} name={attrs.get('name')!r}")
                created += 1
                continue
            resp = client.request(
                "POST",
                "/appInfoLocalizations",
                json_body={
                    "data": {
                        "type": "appInfoLocalizations",
                        "attributes": {"locale": locale, **attrs},
                        "relationships": {"appInfo": {"data": {"type": "appInfos", "id": info_id}}},
                    }
                },
            )
            if resp.ok:
                created += 1
            else:
                failed += 1
                print(f"  [APPINFO POST FAIL] {locale} ({resp.status_code}): {format_api_error(resp)}")

    print(f"App Info localizations sync: updated={updated}, created={created}, failed={failed}")
    return updated, created, failed


def main() -> int:
    repo_root = Path(__file__).resolve().parent.parent
    parser = argparse.ArgumentParser(description="Sync App Store Connect localized metadata.")
    parser.add_argument("--bundle-id", default=DEFAULT_BUNDLE_ID)
    parser.add_argument("--metadata", default=str(repo_root / "store_metadata" / "app_store_metadata.json"))
    parser.add_argument("--version", default="")
    parser.add_argument("--create-version", action="store_true", default=True)
    parser.add_argument("--no-create-version", action="store_false", dest="create_version")
    parser.add_argument("--sync-testflight", action="store_true", default=False)
    parser.add_argument("--testflight-only", action="store_true", default=False)
    parser.add_argument("--dry-run", action="store_true", default=False)
    args = parser.parse_args()

    metadata_path = Path(args.metadata)
    if not metadata_path.exists():
        raise SystemExit(f"ERROR: Metadata file not found: {metadata_path}")
    metadata = json.loads(metadata_path.read_text(encoding="utf-8"))
    validate_metadata(metadata)
    print(f"Validated {len(metadata)} App Store locales from {metadata_path}.")

    target_version = args.version.strip() or read_pubspec_version(repo_root)
    print(f"Target App Store versionString: {target_version or '(auto)'}")

    key_id = os.environ.get("APPSTORE_KEY_ID", "").strip()
    issuer_id = os.environ.get("APPSTORE_ISSUER_ID", "").strip()
    key_b64 = os.environ.get("APPSTORE_API_KEY_BASE64", "").strip()
    if not (key_id and issuer_id and key_b64):
        local_cfg = Path.home() / ".gemini" / "secrets" / "appstore_connect.json"
        if local_cfg.exists():
            cfg = json.loads(local_cfg.read_text(encoding="utf-8"))
            key_id = cfg.get("key_id", "").strip()
            issuer_id = cfg.get("issuer_id", "").strip()
            p8 = Path(cfg.get("p8_path", ""))
            if p8.exists():
                key_b64 = p8.read_text(encoding="utf-8")
    if not (key_id and issuer_id and key_b64):
        raise SystemExit("ERROR: Missing APPSTORE_KEY_ID, APPSTORE_ISSUER_ID, or APPSTORE_API_KEY_BASE64.")

    private_key_pem = decode_private_key(key_b64)
    client = AppStoreConnectClient(key_id, issuer_id, private_key_pem)

    apps = client.paginate("/apps", params={"filter[bundleId]": args.bundle_id})
    if not apps:
        raise SystemExit(f"ERROR: No App Store Connect app found for bundleId={args.bundle_id}")
    app = apps[0]
    app_id = app["id"]
    app_name = app.get("attributes", {}).get("name", args.bundle_id)
    print(f"Connected to App Store Connect app: {app_name} (id={app_id}, bundleId={args.bundle_id})")

    if not args.testflight_only:
        sync_app_info_localizations(client, app_id, metadata, dry_run=args.dry_run)
        version_obj, version_state = find_or_create_editable_version(
            client,
            app_id,
            target_version,
            create_if_missing=args.create_version,
            dry_run=args.dry_run,
        )
        if version_obj is None:
            print("WARNING: No suitable iOS App Store version found to update.")
        else:
            updated, created, failed = sync_app_store_localizations(
                client,
                version_obj,
                version_state,
                metadata,
                dry_run=args.dry_run,
            )
            print(
                f"App Store Connect localization sync complete: "
                f"updated={updated}, created={created}, failed={failed}, total={len(metadata)}"
            )
            if updated == 0 and created == 0 and failed > 0:
                return 1

    if args.sync_testflight or args.testflight_only:
        sync_testflight_notes(client, app_id, target_version, metadata, dry_run=args.dry_run)

    return 0


if __name__ == "__main__":
    sys.exit(main())
