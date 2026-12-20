# -*- coding: utf-8 -*-
"""Sync Codex iOS In-App Purchases (coin_50/100/500/1000) & Subscription (codex_premium_monthly) to App Store Connect.

- Matches Play Store v3 Dual-Region prices identically (USA: $12.49/$23.99/$112.49/$209.99, TUR: 149.99/284.99/1349.99/2549.99 TRY;
  Premium monthly USA: $14.99, TUR: 219.99 TRY) with automatic equalization across all App Store territories.
- Creates/updates all 39 official App Store Connect localizations for every IAP, Subscription Group, and Subscription.
- NEVER touches active App Store version reviews or screenshots.
"""
import json
import os
import time
from pathlib import Path
import jwt
import requests

API1 = "https://api.appstoreconnect.apple.com/v1"
API2 = "https://api.appstoreconnect.apple.com/v2"
ROOT = Path(__file__).resolve().parent.parent
META_PATH = ROOT / "store_metadata" / "app_store_metadata.json"

APP_ID = "6803292693"
SG_ID = "22648503"
SUB_ID = "6841353105"

COIN_IAPS = [
    {"id": "6841332538", "productId": "coin_50", "amount": 50, "usa": 12.49, "tur": 149.99},
    {"id": "6841351060", "productId": "coin_100", "amount": 100, "usa": 23.99, "tur": 284.99},
    {"id": "6841352572", "productId": "coin_500", "amount": 500, "usa": 112.49, "tur": 1349.99},
    {"id": "6846212337", "productId": "coin_1000", "amount": 1000, "usa": 209.99, "tur": 2549.99},
]


def make_session() -> requests.Session:
    cfg_path = Path(os.environ["USERPROFILE"]) / ".gemini" / "secrets" / "appstore_connect.json"
    cfg = json.loads(cfg_path.read_text(encoding="utf-8"))
    pem = Path(cfg["p8_path"]).read_text(encoding="utf-8")
    tok = jwt.encode(
        {
            "iss": cfg["issuer_id"],
            "iat": int(time.time()) - 10,
            "exp": int(time.time()) + 1080,
            "aud": "appstoreconnect-v1",
        },
        pem,
        algorithm="ES256",
        headers={"kid": cfg["key_id"], "typ": "JWT"},
    )
    s = requests.Session()
    s.headers["Authorization"] = f"Bearer {tok}"
    s.headers["Content-Type"] = "application/json"
    return s


def get_all(s: requests.Session, url: str, params=None):
    out = []
    while url:
        r = s.get(url, params=params, timeout=30)
        r.raise_for_status()
        jd = r.json()
        out.extend(jd.get("data", []))
        url = (jd.get("links") or {}).get("next")
        params = None
    return out


def find_price_point(s: requests.Session, url: str, territory: str, target: float) -> tuple[str, str]:
    pts = get_all(s, url, {"filter[territory]": territory, "limit": "200"})
    vals = [(float(x["attributes"]["customerPrice"]), x["attributes"]["customerPrice"], x["id"]) for x in pts]
    best = min(vals, key=lambda x: abs(x[0] - target))
    return best[2], best[1]


def sync_iap_availability(s: requests.Session, iap_id: str, territory_ids: list[str]):
    # Check if already available
    r = s.get(f"{API2}/inAppPurchases/{iap_id}/inAppPurchaseAvailability", timeout=25)
    if r.ok:
        return "already_set"
    payload = {
        "data": {
            "type": "inAppPurchaseAvailabilities",
            "attributes": {"availableInNewTerritories": True},
            "relationships": {
                "inAppPurchase": {"data": {"type": "inAppPurchases", "id": iap_id}},
                "availableTerritories": {
                    "data": [{"type": "territories", "id": tid} for tid in territory_ids]
                },
            },
        }
    }
    resp = s.post(f"{API1}/inAppPurchaseAvailabilities", json=payload, timeout=30)
    if resp.ok:
        return f"created({len(territory_ids)})"
    return f"err({resp.status_code}):{resp.text[:160]}"


def sync_iap_price_schedule(s: requests.Session, iap_id: str, usa_target: float, tur_target: float):
    pp_url = f"{API2}/inAppPurchases/{iap_id}/pricePoints"
    usa_pp_id, usa_price = find_price_point(s, pp_url, "USA", usa_target)
    tur_pp_id, tur_price = find_price_point(s, pp_url, "TUR", tur_target)

    payload = {
        "data": {
            "type": "inAppPurchasePriceSchedules",
            "relationships": {
                "inAppPurchase": {"data": {"type": "inAppPurchases", "id": iap_id}},
                "baseTerritory": {"data": {"type": "territories", "id": "USA"}},
                "manualPrices": {
                    "data": [
                        {"type": "inAppPurchasePrices", "id": "${usa-price}"},
                        {"type": "inAppPurchasePrices", "id": "${tur-price}"},
                    ]
                },
            },
        },
        "included": [
            {
                "type": "inAppPurchasePrices",
                "id": "${usa-price}",
                "attributes": {"startDate": None},
                "relationships": {
                    "inAppPurchaseV2": {"data": {"type": "inAppPurchases", "id": iap_id}},
                    "inAppPurchasePricePoint": {"data": {"type": "inAppPurchasePricePoints", "id": usa_pp_id}},
                },
            },
            {
                "type": "inAppPurchasePrices",
                "id": "${tur-price}",
                "attributes": {"startDate": None},
                "relationships": {
                    "inAppPurchaseV2": {"data": {"type": "inAppPurchases", "id": iap_id}},
                    "inAppPurchasePricePoint": {"data": {"type": "inAppPurchasePricePoints", "id": tur_pp_id}},
                },
            },
        ],
    }
    resp = s.post(f"{API1}/inAppPurchasePriceSchedules", json=payload, timeout=30)
    if resp.ok:
        return f"OK (USA=${usa_price}, TUR={tur_price} TRY)"
    return f"ERR({resp.status_code}): {resp.text[:220]}"


def sync_iap_localizations(s: requests.Session, iap_id: str, amount: int, meta: dict):
    existing = {
        x["attributes"]["locale"]: x["id"]
        for x in get_all(s, f"{API2}/inAppPurchases/{iap_id}/inAppPurchaseLocalizations", {"limit": "200"})
    }
    ok = 0
    fail = 0
    for loc, item in meta.items():
        name = f"{amount} Codex Coins" if loc.startswith("en-") else f"{amount} Codex Coin"
        desc = item["iapDescTemplate"].replace("{AMOUNT}", str(amount))[:45]
        if loc in existing:
            r = s.patch(
                f"{API1}/inAppPurchaseLocalizations/{existing[loc]}",
                json={
                    "data": {
                        "type": "inAppPurchaseLocalizations",
                        "id": existing[loc],
                        "attributes": {"name": name[:30], "description": desc},
                    }
                },
                timeout=25,
            )
        else:
            r = s.post(
                f"{API1}/inAppPurchaseLocalizations",
                json={
                    "data": {
                        "type": "inAppPurchaseLocalizations",
                        "attributes": {"locale": loc, "name": name[:30], "description": desc},
                        "relationships": {
                            "inAppPurchaseV2": {"data": {"type": "inAppPurchases", "id": iap_id}}
                        },
                    }
                },
                timeout=25,
            )
        if r.ok:
            ok += 1
        else:
            fail += 1
            if fail <= 3:
                print(f"    [IAP LOC FAIL] {loc}: {r.status_code} {r.text[:160]}")
    return ok, fail


def sync_subscription_group_and_sub(s: requests.Session, meta: dict, territory_ids: list[str]):
    # 1. Subscription Group Localizations (all 39 locales)
    existing_sg = {
        x["attributes"]["locale"]: x["id"]
        for x in get_all(s, f"{API1}/subscriptionGroups/{SG_ID}/subscriptionGroupLocalizations", {"limit": "200"})
    }
    sg_ok = 0
    for loc in meta.keys():
        attrs = {"name": "Codex Premium", "customAppName": "Codex"}
        if loc in existing_sg:
            r = s.patch(
                f"{API1}/subscriptionGroupLocalizations/{existing_sg[loc]}",
                json={"data": {"type": "subscriptionGroupLocalizations", "id": existing_sg[loc], "attributes": attrs}},
                timeout=25,
            )
        else:
            r = s.post(
                f"{API1}/subscriptionGroupLocalizations",
                json={
                    "data": {
                        "type": "subscriptionGroupLocalizations",
                        "attributes": {"locale": loc, **attrs},
                        "relationships": {
                            "subscriptionGroup": {"data": {"type": "subscriptionGroups", "id": SG_ID}}
                        },
                    }
                },
                timeout=25,
            )
        if r.ok:
            sg_ok += 1
    print(f"[SG] subscriptionGroupLocalizations synced: {sg_ok}/{len(meta)}")

    # 2. Subscription Localizations (all 39 locales)
    existing_sub = {
        x["attributes"]["locale"]: x["id"]
        for x in get_all(s, f"{API1}/subscriptions/{SUB_ID}/subscriptionLocalizations", {"limit": "200"})
    }
    sub_ok = 0
    sub_fail = 0
    for loc, item in meta.items():
        desc = item["subDesc"][:55]
        if loc in existing_sub:
            r = s.patch(
                f"{API1}/subscriptionLocalizations/{existing_sub[loc]}",
                json={
                    "data": {
                        "type": "subscriptionLocalizations",
                        "id": existing_sub[loc],
                        "attributes": {"name": "Codex Premium", "description": desc},
                    }
                },
                timeout=25,
            )
        else:
            r = s.post(
                f"{API1}/subscriptionLocalizations",
                json={
                    "data": {
                        "type": "subscriptionLocalizations",
                        "attributes": {"locale": loc, "name": "Codex Premium", "description": desc},
                        "relationships": {
                            "subscription": {"data": {"type": "subscriptions", "id": SUB_ID}}
                        },
                    }
                },
                timeout=25,
            )
        if r.ok:
            sub_ok += 1
        else:
            sub_fail += 1
            if sub_fail <= 3:
                print(f"    [SUB LOC FAIL] {loc}: {r.status_code} {r.text[:160]}")
    print(f"[SUB] codex_premium_monthly localizations synced: {sub_ok}/{len(meta)} (fail={sub_fail})")

    # 3. Subscription Availability across all territories
    r_av = s.get(f"{API1}/subscriptions/{SUB_ID}/subscriptionAvailability", timeout=25)
    if not r_av.ok:
        r_set_av = s.post(
            f"{API1}/subscriptionAvailabilities",
            json={
                "data": {
                    "type": "subscriptionAvailabilities",
                    "attributes": {"availableInNewTerritories": True},
                    "relationships": {
                        "subscription": {"data": {"type": "subscriptions", "id": SUB_ID}},
                        "availableTerritories": {
                            "data": [{"type": "territories", "id": tid} for tid in territory_ids]
                        },
                    },
                }
            },
            timeout=30,
        )
        print(f"[SUB] availability: {r_set_av.status_code} {'' if r_set_av.ok else r_set_av.text[:180]}")
    else:
        print("[SUB] availability: already_set")

    # 4. Subscription Prices (USA=$14.99 base + equalizations for all territories + TUR=219.99 TRY override)
    usa_pp_id, usa_price = find_price_point(s, f"{API1}/subscriptions/{SUB_ID}/pricePoints", "USA", 14.99)
    tur_pp_id, tur_price = find_price_point(s, f"{API1}/subscriptions/{SUB_ID}/pricePoints", "TUR", 219.99)

    # Fetch Apple's official equalized price points from USA $14.99 across all other territories
    eq_pts = get_all(s, f"{API1}/subscriptionPricePoints/{usa_pp_id}/equalizations", {"include": "territory", "limit": "200"})
    price_pairs = [("USA", usa_pp_id), ("TUR", tur_pp_id)]
    for ep in eq_pts:
        t_id = (ep.get("relationships", {}).get("territory", {}).get("data") or {}).get("id")
        if t_id and t_id not in ("USA", "TUR"):
            price_pairs.append((t_id, ep["id"]))

    # Check already existing prices on subscription
    existing_prices = get_all(s, f"{API1}/subscriptions/{SUB_ID}/prices", {"include": "territory", "limit": "200"})
    existing_terrs = {
        (x.get("relationships", {}).get("territory", {}).get("data") or {}).get("id")
        for x in existing_prices
    }
    p_ok = 0
    p_skip = 0
    p_fail = 0
    for t_id, pp_id in price_pairs:
        if t_id in existing_terrs and t_id not in ("USA", "TUR"):
            p_skip += 1
            continue
        r = s.post(
            f"{API1}/subscriptionPrices",
            json={
                "data": {
                    "type": "subscriptionPrices",
                    "attributes": {"startDate": None, "preserveCurrentPrice": False},
                    "relationships": {
                        "subscription": {"data": {"type": "subscriptions", "id": SUB_ID}},
                        "subscriptionPricePoint": {"data": {"type": "subscriptionPricePoints", "id": pp_id}},
                    },
                }
            },
            timeout=25,
        )
        if r.ok:
            p_ok += 1
        else:
            p_fail += 1
            if p_fail <= 3:
                print(f"    [SUB PRICE FAIL] {t_id}: {r.status_code} {r.text[:160]}")
    print(f"[SUB] prices set (USA=${usa_price}, TUR={tur_price} TRY + equalized): ok={p_ok}, skip={p_skip}, fail={p_fail}")


def main():
    meta = json.loads(META_PATH.read_text(encoding="utf-8"))
    s = make_session()
    territories = [x["id"] for x in get_all(s, f"{API1}/territories", {"limit": "200"})]
    print(f"Loaded {len(meta)} App Store locales & {len(territories)} territories.")

    for pack in COIN_IAPS:
        pid = pack["id"]
        prod = pack["productId"]
        print(f"\n--- Syncing {prod} ({pid}) ---")
        ok, fail = sync_iap_localizations(s, pid, pack["amount"], meta)
        av = sync_iap_availability(s, pid, territories)
        ps = sync_iap_price_schedule(s, pid, pack["usa"], pack["tur"])
        print(f"  [{prod}] locs={ok}/{len(meta)} (fail={fail}) | avail={av} | price={ps}")

    print("\n--- Syncing Subscription Group & codex_premium_monthly ---")
    sync_subscription_group_and_sub(s, meta, territories)

    # Final live state check
    print("\n=== FINAL LIVE iOS IAP & SUBSCRIPTION STATES ===")
    for pack in COIN_IAPS:
        r = s.get(f"{API2}/inAppPurchases/{pack['id']}", timeout=25).json()["data"]["attributes"]
        print(f"  {pack['productId']:24s} -> state={r.get('state')}")
    r_sub = s.get(f"{API1}/subscriptions/{SUB_ID}", timeout=25).json()["data"]["attributes"]
    print(f"  {'codex_premium_monthly':24s} -> state={r_sub.get('state')}")


if __name__ == "__main__":
    main()
