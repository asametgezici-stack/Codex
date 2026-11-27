import json
import os

def sync_arb(reference_path, target_path):
    print(f"Syncing {target_path} using {reference_path}...")
    
    with open(reference_path, 'r', encoding='utf-8') as f:
        ref_data = json.load(f)
        
    with open(target_path, 'r', encoding='utf-8') as f:
        target_data = json.load(f)
        
    updated = False
    for key, value in target_data.items():
        if key.startswith('@') and key in ref_data:
            ref_value = ref_data[key]
            if 'placeholders' in value and 'placeholders' in ref_value:
                for ph_name, ph_data in value['placeholders'].items():
                    if ph_name in ref_value['placeholders']:
                        ref_ph_data = ref_value['placeholders'][ph_name]
                        if 'type' in ref_ph_data:
                            # If target ph_data is empty or missing type, update it
                            if not ph_data or 'type' not in ph_data:
                                if type(ph_data) is not dict:
                                    value['placeholders'][ph_name] = {}
                                value['placeholders'][ph_name]['type'] = ref_ph_data['type']
                                updated = True
                                print(f"  Updated {key} placeholder {ph_name} with type {ref_ph_data['type']}")

    if updated:
        with open(target_path, 'w', encoding='utf-8') as f:
            json.dump(target_data, f, ensure_ascii=False, indent=2)
        print(f"Finished updating {target_path}")
    else:
        print(f"No changes needed for {target_path}")

en_path = r"c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\l10n\app_en.arb"
ja_path = r"c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\l10n\app_ja.arb"
fr_path = r"c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\l10n\app_fr.arb"

sync_arb(en_path, ja_path)
sync_arb(en_path, fr_path)
