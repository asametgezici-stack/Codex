import json
import os

def check_arb(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    issues = []
    for key, value in data.items():
        if key.startswith('@'):
            if 'placeholders' in value:
                for ph_name, ph_data in value['placeholders'].items():
                    if not ph_data or 'type' not in ph_data:
                        issues.append({"key": key, "placeholder": ph_name})
    return issues

paths = {
    "ja": r"c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\l10n\app_ja.arb",
    "fr": r"c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\l10n\app_fr.arb"
}

results = {}
for lang, p in paths.items():
    if os.path.exists(p):
        results[lang] = check_arb(p)
    else:
        results[lang] = f"File not found: {p}"

with open("l10n_issues.json", "w", encoding="utf-8") as f:
    json.dump(results, f, indent=2)

print("Results written to l10n_issues.json")
