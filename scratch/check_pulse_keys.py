import json
import glob
import os

arb_dir = r"c:\Projeler\Codex Surumler Kaynak Dosyalar\Codex_V3.1.13+42_Mac\lib\l10n"
en_file = os.path.join(arb_dir, "app_en.arb")
tr_file = os.path.join(arb_dir, "app_tr.arb")

with open(en_file, "r", encoding="utf-8") as f:
    en_data = json.load(f)

with open(tr_file, "r", encoding="utf-8") as f:
    tr_data = json.load(f)

print(f"Total keys in app_en.arb: {len(en_data)}")
print(f"Total keys in app_tr.arb: {len(tr_data)}")

# Search for any existing pulse or 60 or similar keys
matches = [k for k, v in tr_data.items() if isinstance(v, str) and any(x in v.lower() for x in ["60 dil", "sesli hikaye", "interaktif", "kulüp", "yazar & okur"])]
print(f"Potential matching keys in tr: {matches}")
