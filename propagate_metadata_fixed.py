
import json
import os

def propagate_metadata_fixed(source_path, target_paths):
    try:
        # Load source (template)
        with open(source_path, 'r', encoding='utf-8') as f:
            source_data = json.load(f)
            
        source_metadata = {k: v for k, v in source_data.items() if k.startswith('@')}
        
        for target_path in target_paths:
            if not os.path.exists(target_path):
                print(f"Target not found: {target_path}")
                continue
                
            with open(target_path, 'r', encoding='utf-8') as f:
                target_data = json.load(f)
            
            # Step 1: Keep only NON-metadata keys from target
            # This strips all existing metadata effectively
            final_data = {k: v for k, v in target_data.items() if not k.startswith('@')}
            
            # Step 2: Inject metadata from source for keys that exist in target
            # We iterate through the CLEAN final_data to find keys
            # We create a new dict for output to try to keep near the keys (interleaved) if possible, 
            # or just dump at end. ARB doesn't strictly require order, but readability helps.
            # Flutter gen-l10n doesn't care about order.
            
            # Let's rebuild the dict
            output_data = {}
            for k, v in final_data.items():
                output_data[k] = v
                meta_key = f"@{k}"
                if meta_key in source_metadata:
                    output_data[meta_key] = source_metadata[meta_key]
            
            # Step 3: Add any Global metadata (like @@locale) if strictly needed?
            # Usually we don't propagate @@ keys, just @key for placeholders.
            # But let's check if target had any global @@ keys we stripped.
            for k, v in target_data.items():
                if k.startswith('@@'):
                     output_data[k] = v
            
            with open(target_path, 'w', encoding='utf-8') as f:
                json.dump(output_data, f, indent=2, ensure_ascii=False)
            print(f"Propagated metadata (fixed) to {target_path}")
            
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    base_dir = r"c:/flutter_projeler/hikaye_uygulamasi/hikaye_uygulamasi/lib/l10n"
    propagate_metadata_fixed(
        os.path.join(base_dir, "app_en.arb"),
        [
            os.path.join(base_dir, "app_tr.arb"), 
            os.path.join(base_dir, "app_de.arb")
        ]
    )
