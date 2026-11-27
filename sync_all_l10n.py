import json
import os
import re

def sync_all(l10n_dir, reference_lang='tr', fallback_lang='en'):
    ref_path = os.path.join(l10n_dir, f'app_{reference_lang}.arb')
    with open(ref_path, 'r', encoding='utf-8') as f:
        ref_data = json.load(f)
    
    fallback_path = os.path.join(l10n_dir, f'app_{fallback_lang}.arb')
    with open(fallback_path, 'r', encoding='utf-8') as f:
        fallback_data = json.load(f)
        
    ref_keys = list(ref_data.keys())
    
    for filename in os.listdir(l10n_dir):
        if filename.endswith('.arb') and filename != f'app_{reference_lang}.arb':
            lang = filename.split('_')[1].split('.')[0]
            file_path = os.path.join(l10n_dir, filename)
            
            with open(file_path, 'r', encoding='utf-8') as f:
                target_data = json.load(f)
            
            new_data = {}
            # We want to preserve the order of keys from ref_data
            for key in ref_keys:
                if key in target_data:
                    # Key exists, check if it's metadata and ensure it matches ref
                    if key.startswith('@'):
                        # Copy placeholders and description from ref to ensure consistency
                        ref_meta = ref_data[key]
                        target_meta = target_data[key]
                        
                        # Merge: keep target's description if it has one, but enforce placeholders
                        merged_meta = ref_meta.copy()
                        if 'description' in target_meta:
                            merged_meta['description'] = target_meta['description']
                        new_data[key] = merged_meta
                    else:
                        new_data[key] = target_data[key]
                else:
                    # Key is missing, use fallback or ref
                    if key.startswith('@'):
                        new_data[key] = ref_data[key]
                    else:
                        # For missing translation, use fallback (en) or reference (tr)
                        val = fallback_data.get(key, ref_data[key])
                        new_data[key] = val
                        print(f"[{lang}] Added missing key: {key}")

            # Also check for values that might be copies of Turkish (untranslated)
            # This is hard to automate perfectly, but we can ensure placeholders match
            
            # Save the new data
            with open(file_path, 'w', encoding='utf-8') as f:
                json.dump(new_data, f, indent=2, ensure_ascii=False)
                
    print("Synchronization complete.")

l10n_dir = r"c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\l10n"
sync_all(l10n_dir)
