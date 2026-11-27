import json
import os

arb_dir = r"c:\Projeler\Codex Surumler Kaynak Dosyalar\Codex_V3.1.13+42_Mac\lib\l10n"
with open(os.path.join(arb_dir, "app_tr.arb"), "r", encoding="utf-8") as f:
    tr = json.load(f)

with open(os.path.join(arb_dir, "app_en.arb"), "r", encoding="utf-8") as f:
    en = json.load(f)

keys_to_check = [
    'loginNeededTitle',
    'loginNeededSubtitle',
    'otherLoginOptions',
    'signInWithGoogle',
    'signInWithApple',
    'appleGirisHatasiE',
    'appleSignInAdminTitle',
    'appleSignInAdminSubtitle',
    'secureAuthNote'
]

for k in keys_to_check:
    print(f"{k}: TR='{tr.get(k)}' | EN='{en.get(k)}'")
