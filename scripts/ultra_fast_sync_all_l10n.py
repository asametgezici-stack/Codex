import json
import os
import re
import sys
import time
import urllib.request
import urllib.parse
from concurrent.futures import ThreadPoolExecutor

if sys.platform == "win32":
    try:
        sys.stdout.reconfigure(encoding='utf-8')
        sys.stderr.reconfigure(encoding='utf-8')
    except Exception:
        pass

L10N_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'lib', 'l10n')

SUPPORTED_LANGS = [
    'tr', 'en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'zh', 'ja', 'ko', 'hi', 'ar'
]

DELIMITER = "\n___SEP___\n"

def translate_batch(texts, target_lang, source_lang='en'):
    if not texts:
        return []
    
    # Protect placeholders in all texts
    processed_texts = []
    placeholders_per_text = []
    
    for text in texts:
        text_str = str(text) if text is not None else ""
        phs = re.findall(r'\{[a-zA-Z0-9_]+\}', text_str)
        placeholders_per_text.append(phs)
        
        # Replace each placeholder with unique safe word
        p_text = text_str
        for i, ph in enumerate(phs):
            token = f"TK{i}X"
            p_text = p_text.replace(ph, token)
        processed_texts.append(p_text)
    
    joined = DELIMITER.join(processed_texts)
    
    url = f"https://translate.googleapis.com/translate_a/single?client=gtx&sl={source_lang}&tl={target_lang}&dt=t&q={urllib.parse.quote(joined)}"
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    
    try:
        with urllib.request.urlopen(req, timeout=12) as response:
            res_json = json.loads(response.read().decode('utf-8'))
            if res_json and len(res_json) > 0 and isinstance(res_json[0], list):
                full_translated = "".join([part[0] for part in res_json[0] if part and len(part) > 0 and isinstance(part[0], str)])
                
                # Split back by delimiter
                split_results = re.split(r'___(?:SEP|sep|Sep)___|\n*___SEP___\n*', full_translated)
                
                # If count matches, restore placeholders
                if len(split_results) == len(texts):
                    final_outputs = []
                    for idx, (trans_chunk, orig_phs, orig_text) in enumerate(zip(split_results, placeholders_per_text, texts)):
                        chunk_clean = trans_chunk.strip()
                        # Restore placeholders
                        for i, ph in enumerate(orig_phs):
                            tok = f"TK{i}X"
                            chunk_clean = chunk_clean.replace(tok, ph)
                            chunk_clean = chunk_clean.replace(tok.lower(), ph)
                            chunk_clean = re.sub(r'TK\s*' + str(i) + r'\s*X', ph, chunk_clean, flags=re.IGNORECASE)
                        
                        # Verify all placeholders
                        all_present = all(ph in chunk_clean for ph in orig_phs)
                        if all_present and chunk_clean:
                            final_outputs.append(chunk_clean)
                        else:
                            final_outputs.append(orig_text)
                    return final_outputs
    except Exception as e:
        print(f"Batch translate error [{target_lang}]: {e}", flush=True)
    
    # Fallback: return original texts if batch fails
    return texts

def translate_all_keys_for_lang(missing_keys, en_data, tr_data, lang):
    if not missing_keys:
        return {}
    
    print(f"[{lang.upper()}] Translating {len(missing_keys)} missing keys in batches...", flush=True)
    
    # Group into batches of 30
    batch_size = 30
    results = {}
    
    key_batches = [missing_keys[i:i + batch_size] for i in range(0, len(missing_keys), batch_size)]
    
    for batch_idx, batch_keys in enumerate(key_batches):
        source_texts = [en_data.get(k, tr_data.get(k, '')) for k in batch_keys]
        
        translated_batch = translate_batch(source_texts, lang, source_lang='en')
        
        for k, trans in zip(batch_keys, translated_batch):
            results[k] = trans
            
        time.sleep(0.1)
    
    print(f"[{lang.upper()}] Finished translating {len(results)} keys.", flush=True)
    return results

def main():
    print(f"Loading ARB files from {L10N_DIR}...", flush=True)
    
    en_path = os.path.join(L10N_DIR, 'app_en.arb')
    tr_path = os.path.join(L10N_DIR, 'app_tr.arb')
    
    with open(en_path, 'r', encoding='utf-8') as f:
        en_data = json.load(f)
    with open(tr_path, 'r', encoding='utf-8') as f:
        tr_data = json.load(f)
    
    # Gather base keys and metadata
    base_keys = [k for k in en_data.keys() if not k.startswith('@')]
    meta_keys = {k: v for k, v in en_data.items() if k.startswith('@')}
    
    print(f"Total base keys: {len(base_keys)}", flush=True)
    
    for lang in SUPPORTED_LANGS:
        fpath = os.path.join(L10N_DIR, f'app_{lang}.arb')
        current_data = {}
        if os.path.exists(fpath):
            with open(fpath, 'r', encoding='utf-8') as f:
                current_data = json.load(f)
        
        missing_keys = [k for k in base_keys if k not in current_data or current_data[k] is None or (isinstance(current_data[k], str) and not current_data[k].strip())]
        
        if missing_keys:
            if lang == 'en':
                for k in missing_keys:
                    current_data[k] = tr_data.get(k, k)
            elif lang == 'tr':
                for k in missing_keys:
                    current_data[k] = en_data.get(k, k)
            else:
                translated_dict = translate_all_keys_for_lang(missing_keys, en_data, tr_data, lang)
                for k, v in translated_dict.items():
                    current_data[k] = v
        
        # Format final output
        final_dict = {}
        if '@@locale' in current_data:
            final_dict['@@locale'] = current_data['@@locale']
        else:
            final_dict['@@locale'] = lang
            
        for k in base_keys:
            final_dict[k] = current_data.get(k, en_data.get(k, ''))
            if f'@{k}' in meta_keys:
                final_dict[f'@{k}'] = meta_keys[f'@{k}']
        
        with open(fpath, 'w', encoding='utf-8') as f:
            json.dump(final_dict, f, ensure_ascii=False, indent=2)
            
        print(f"[{lang.upper()}] Successfully saved {len(base_keys)} keys to app_{lang}.arb", flush=True)
        
    print("\n✅ All 13 language files synchronized with 100% key parity!", flush=True)

if __name__ == '__main__':
    main()
