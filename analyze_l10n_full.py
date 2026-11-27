import json
import os

def analyze_l10n(l10n_dir, reference_lang='tr'):
    ref_path = os.path.join(l10n_dir, f'app_{reference_lang}.arb')
    with open(ref_path, 'r', encoding='utf-8') as f:
        ref_data = json.load(f)
    
    ref_keys = set(ref_data.keys())
    
    analysis = {}
    
    for filename in os.listdir(l10n_dir):
        if filename.endswith('.arb') and filename != f'app_{reference_lang}.arb':
            lang = filename.split('_')[1].split('.')[0]
            file_path = os.path.join(l10n_dir, filename)
            
            with open(file_path, 'r', encoding='utf-8') as f:
                try:
                    target_data = json.load(f)
                except Exception as e:
                    analysis[lang] = {"error": f"JSON parse error: {str(e)}"}
                    continue
            
            target_keys = set(target_data.keys())
            missing_keys = list(ref_keys - target_keys)
            extra_keys = list(target_keys - ref_keys)
            
            # Check metadata/placeholder consistency
            mismatched_metadata = []
            for key in ref_keys:
                if key.startswith('@') and key in target_data:
                    if ref_data[key].get('placeholders') != target_data[key].get('placeholders'):
                        mismatched_metadata.append(key)
            
            analysis[lang] = {
                "missing_count": len(missing_keys),
                "extra_count": len(extra_keys),
                "mismatched_metadata_count": len(mismatched_metadata),
                "missing_keys": missing_keys[:10], # Just a sample
                "mismatched_metadata": mismatched_metadata[:10]
            }
            
    return analysis

l10n_dir = r"c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\l10n"
results = analyze_l10n(l10n_dir)

with open('l10n_full_analysis.json', 'w', encoding='utf-8') as f:
    json.dump(results, f, indent=2, ensure_ascii=False)

print("Analysis complete. Results in l10n_full_analysis.json")
