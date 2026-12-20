# -*- coding: utf-8 -*-
"""Sync Codex Google Play Store One-Time Products (coin_50/100/500/1000): Option A prices (174 regions) + 71-locale listings."""
import concurrent.futures
import html
import json
import os
import re
import time
import urllib.parse
import urllib.request
from pathlib import Path
from google.oauth2 import service_account
from googleapiclient.discovery import build

ROOT = Path(__file__).resolve().parent.parent
META_PATH = ROOT / "store_metadata" / "play_store_metadata.json"

# Dual-Region Zero-Loss Coin Packs (TR: 3.00 TL/coin anchor; US/Global: $0.25/coin anchor; remaining 172 regions converted via Google Play convertRegionPrices)
COIN_PACKS = [
    {"id": "coin_50", "amount": 50, "tr_units": "149", "tr_nanos": 990000000, "us_units": "12", "us_nanos": 490000000},
    {"id": "coin_100", "amount": 100, "tr_units": "284", "tr_nanos": 990000000, "us_units": "23", "us_nanos": 990000000},
    {"id": "coin_500", "amount": 500, "tr_units": "1349", "tr_nanos": 990000000, "us_units": "112", "us_nanos": 490000000},
    {"id": "coin_1000", "amount": 1000, "tr_units": "2549", "tr_nanos": 990000000, "us_units": "209", "us_nanos": 990000000},
]

# Reuse exact Play locale -> Google Translate code map
GTX_LANG_MAP = {
    "en-US": "en", "en-GB": "en", "en-AU": "en", "en-CA": "en", "en-IN": "en", "en-SG": "en",
    "tr-TR": "tr", "de-DE": "de", "fr-FR": "fr", "fr-CA": "fr", "es-ES": "es", "es-419": "es",
    "es-US": "es", "it-IT": "it", "pt-BR": "pt", "pt-PT": "pt", "nl-NL": "nl", "ru-RU": "ru",
    "uk": "uk", "pl-PL": "pl", "cs-CZ": "cs", "sk": "sk", "ro": "ro", "hu-HU": "hu", "bg": "bg",
    "hr": "hr", "sr": "sr", "sl": "sl", "el-GR": "el", "sq": "sq", "sv-SE": "sv", "no-NO": "no",
    "da-DK": "da", "fi-FI": "fi", "et": "et", "lt": "lt", "lv": "lv", "ca": "ca", "be": "be",
    "ar": "ar", "fa": "fa", "iw-IL": "iw", "ur": "ur", "az-AZ": "az", "kk": "kk", "ky-KG": "ky",
    "ka-GE": "ka", "hi-IN": "hi", "bn-BD": "bn", "ta-IN": "ta", "te-IN": "te", "mr-IN": "mr",
    "gu": "gu", "kn-IN": "kn", "ml-IN": "ml", "pa": "pa", "zh-CN": "zh-CN", "zh-TW": "zh-TW",
    "zh-HK": "zh-TW", "ja-JP": "ja", "ko-KR": "ko", "id": "id", "ms": "ms", "fil": "tl",
    "vi": "vi", "th": "th", "km-KH": "km", "my-MM": "my", "af": "af", "sw": "sw", "am": "am",
}

DESC_TEMPLATE_EN = "Unlock chapters, support favorite authors & enjoy stories with 77777 ZXBRAND."
DESC_TEMPLATE_TR = "77777 Codex Coin ile bölümlerin kilidini aç, sevdiğin yazarları destekle."


def gtx_translate(tl: str, text: str) -> str:
    url = (
        "https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl="
        + urllib.parse.quote(tl)
        + "&dt=t&q="
        + urllib.parse.quote(text)
    )
    last_err = None
    for attempt in range(4):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
            with urllib.request.urlopen(req, timeout=25) as resp:
                data = json.loads(resp.read().decode("utf-8"))
            out = "".join(part[0] for part in data[0] if part and isinstance(part[0], str))
            return html.unescape(out).strip()
        except Exception as e:
            last_err = e
            time.sleep(0.7 * (2 ** attempt))
    raise last_err


def build_desc_templates():
    unique_tls = sorted(set(GTX_LANG_MAP.values()))
    templates = {}

    def work(tl):
        if tl == "en":
            return "Unlock chapters, support favorite authors & enjoy stories with {AMOUNT} Codex Coins."
        if tl == "tr":
            return "{AMOUNT} Codex Coin ile bölümlerin kilidini aç, sevdiğin yazarları destekle."
        raw = gtx_translate(tl, DESC_TEMPLATE_EN)
        raw = html.unescape(raw).replace("& amp;", "&").replace("&amp;", "&")
        raw = re.sub(r"ZXBRAND", "Codex Coin", raw, flags=re.I)
        raw = raw.replace("77,777", "{AMOUNT}").replace("77.777", "{AMOUNT}").replace("77 777", "{AMOUNT}").replace("77777", "{AMOUNT}")
        if "{AMOUNT}" not in raw:
            raw = "{AMOUNT} Codex Coin — " + raw
        if "Codex" not in raw:
            raw = raw.replace("{AMOUNT}", "{AMOUNT} Codex Coin", 1)
        return re.sub(r"\s+", " ", raw).strip()

    with concurrent.futures.ThreadPoolExecutor(max_workers=5) as ex:
        futs = {ex.submit(work, tl): tl for tl in unique_tls}
        for fut in concurrent.futures.as_completed(futs):
            templates[futs[fut]] = fut.result()
    return templates


def get_service():
    key = os.path.join(os.environ["USERPROFILE"], ".gemini", "secrets", "ga-service-account.json")
    creds = service_account.Credentials.from_service_account_file(
        key, scopes=["https://www.googleapis.com/auth/androidpublisher"]
    )
    return build("androidpublisher", "v3", credentials=creds, cache_discovery=False)


def main():
    meta = json.loads(META_PATH.read_text(encoding="utf-8"))
    locales = list(meta["listings"].keys())
    print(f"Building clean descriptions across {len(locales)} Play Store locales...")
    templates = build_desc_templates()

    svc = get_service()
    pkg = "com.codex.story.official"

    for pack in COIN_PACKS:
        pid = pack["id"]
        amt = pack["amount"]
        cur = svc.monetization().onetimeproducts().get(packageName=pkg, productId=pid).execute()

        # 1. Convert USD anchor into all 174 Play regions using Google Play's official converter
        usd_price = {"currencyCode": "USD", "units": pack["us_units"], "nanos": pack["us_nanos"]}
        conv = svc.monetization().convertRegionPrices(
            packageName=pkg, body={"price": usd_price}
        ).execute()
        conv_map = conv.get("convertedRegionPrices", {})
        other_usd = conv.get("convertedOtherRegionsPrice", {}).get("usdPrice", usd_price)
        other_eur = conv.get("convertedOtherRegionsPrice", {}).get("eurPrice")

        # 2. Update regional prices on purchaseOptions while preserving purchaseOptionId, buyOption, state, tax settings
        new_opts = []
        for opt in cur.get("purchaseOptions", []):
            opt_copy = dict(opt)
            new_cfgs = []
            for cfg in opt.get("regionalPricingAndAvailabilityConfigs", []):
                rc = cfg["regionCode"]
                cfg_copy = dict(cfg)
                if rc == "TR":
                    cfg_copy["price"] = {
                        "currencyCode": "TRY",
                        "units": pack["tr_units"],
                        "nanos": pack["tr_nanos"],
                    }
                elif rc == "US":
                    cfg_copy["price"] = usd_price
                elif rc in conv_map and conv_map[rc].get("price"):
                    cfg_copy["price"] = conv_map[rc]["price"]
                new_cfgs.append(cfg_copy)
            opt_copy["regionalPricingAndAvailabilityConfigs"] = new_cfgs
            if opt_copy.get("newRegionsConfig"):
                nrc = dict(opt_copy["newRegionsConfig"])
                nrc["usdPrice"] = other_usd
                if other_eur:
                    nrc["eurPrice"] = other_eur
                opt_copy["newRegionsConfig"] = nrc
            new_opts.append(opt_copy)

        # 3. Build 71-locale clean listings
        new_listings = []
        for loc in locales:
            tl = GTX_LANG_MAP[loc]
            title = f"{amt} Codex Coins" if loc.startswith("en-") else f"{amt} Codex Coin"
            desc = templates[tl].replace("{AMOUNT}", str(amt))[:200]
            new_listings.append({
                "languageCode": loc,
                "title": title[:55],
                "description": desc,
            })

        body = dict(cur)
        body["listings"] = new_listings
        body["purchaseOptions"] = new_opts
        regions_ver = (cur.get("regionsVersion") or {}).get("version", "2026/01")

        updated = svc.monetization().onetimeproducts().patch(
            packageName=pkg,
            productId=pid,
            updateMask="listings,purchaseOptions",
            regionsVersion_version=regions_ver,
            body=body,
        ).execute()

        # Summarize live result
        cfgs = updated["purchaseOptions"][0]["regionalPricingAndAvailabilityConfigs"]
        sample_p = {
            c["regionCode"]: f"{c['price']['currencyCode']} {int(c['price'].get('units',0))}.{int(c['price'].get('nanos',0))//10000000:02d}"
            for c in cfgs
            if c["regionCode"] in ("TR", "US", "DE")
        }
        ar_l = next((l for l in updated["listings"] if l["languageCode"] == "ar"), {})
        en_l = next((l for l in updated["listings"] if l["languageCode"] == "en-US"), {})
        tr_l = next((l for l in updated["listings"] if l["languageCode"] == "tr-TR"), {})
        print(f"[OK] {pid:10s} | langs={len(updated['listings'])} | prices={sample_p}")
        print(f"     en-US={en_l.get('title')} / {en_l.get('description')}")
        print(f"     tr-TR={tr_l.get('title')} / {tr_l.get('description')}")
        print(f"     ar   ={ar_l.get('title')} / {ar_l.get('description')}")


if __name__ == "__main__":
    main()
