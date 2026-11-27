import json
import os
import re

l10n_dir = 'lib/l10n'
arb_files = [f for f in os.listdir(l10n_dir) if f.endswith('.arb')]

for arb_file in arb_files:
    file_path = os.path.join(l10n_dir, arb_file)
    print(f"Processing {arb_file}...")
    
    with open(file_path, 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    # List of keys to fix/ensure are strings
    keys_to_string = ['authorLabel', 'added', 'uploading', 'noNarrations']
    
    for key in keys_to_string:
        if key in data:
            val = data[key]
            if isinstance(val, str):
                # Remove any placeholders like {name}
                new_val = re.sub(r':?\s*\{.*?\}', '', val).strip()
                data[key] = new_val
            
            # Remove metadata for these keys if they have placeholders
            meta_key = f"@{key}"
            if meta_key in data:
                if 'placeholders' in data[meta_key]:
                    del data[meta_key]
                elif not data[meta_key]: # If empty object
                    del data[meta_key]
    
    # Remove specific duplicates identified
    # If the key exists twice in the JSON, json.load takes the LAST one.
    # However, we might have added them in different sections and want to consolidate.
    
    # Ensure important keys are correct
    if 'authorLabel' in data:
        # Some languages might have localized it differently, but we want it to be just the word for Author.
        pass 
        
    with open(file_path, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)

print("Finished cleaning ARB files.")
