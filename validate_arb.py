
import json

files = [
    r"c:/flutter_projeler/hikaye_uygulamasi/hikaye_uygulamasi/lib/l10n/app_en.arb",
    r"c:/flutter_projeler/hikaye_uygulamasi/hikaye_uygulamasi/lib/l10n/app_tr.arb",
    r"c:/flutter_projeler/hikaye_uygulamasi/hikaye_uygulamasi/lib/l10n/app_de.arb"
]

for fpath in files:
    try:
        with open(fpath, 'r', encoding='utf-8') as f:
            data = json.load(f)
        print(f"VALID: {fpath}")
        # Check error key specifically
        if 'error' in data:
            print(f"  error: {data['error']}")
        if '@error' in data:
            print(f"  @error: {data['@error']}")
    except Exception as e:
        print(f"INVALID: {fpath} -> {e}")
