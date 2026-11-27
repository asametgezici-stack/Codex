import os
import json
import datetime
import urllib.parse
import shutil

history_paths = [
    r'C:\Users\aahme\AppData\Roaming\Cursor\User\History',
    r'C:\Users\aahme\AppData\Roaming\Code\User\History'
]
project_path_marker = 'hikaye_uygulamasi'

# Cutoff before the disaster happened today
target_cutoff = datetime.datetime(2026, 2, 16, 17, 0, 0)

found_backups = []

def decode_uri(uri):
    return urllib.parse.unquote(uri).replace('file:///', '').replace('/', '\\')

for h_path in history_paths:
    if not os.path.exists(h_path):
        continue
    print(f"Scanning: {h_path}")
    for root, dirs, files in os.walk(h_path):
        if 'entries.json' in files:
            entries_file = os.path.join(root, 'entries.json')
            try:
                with open(entries_file, 'r', encoding='utf-8') as f:
                    data = json.load(f)
                    resource_uri = data.get('resource', '')
                    decoded_path = decode_uri(resource_uri)
                    
                    if project_path_marker.lower() in decoded_path.lower():
                        entries = data.get('entries', [])
                        for entry in entries:
                            timestamp = entry.get('timestamp', 0)
                            entry_time = datetime.datetime.fromtimestamp(timestamp / 1000)
                            found_backups.append({
                                'path': decoded_path,
                                'time': entry_time,
                                'id': entry.get('id'),
                                'folder': root,
                                'source': h_path
                            })
            except Exception:
                pass

# Group by file path
grouped = {}
for b in found_backups:
    p = b['path']
    if p not in grouped:
        grouped[p] = []
    grouped[p].append(b)

restoration_candidates = []

for p, backups in grouped.items():
    backups.sort(key=lambda x: x['time'], reverse=True)
    
    cand = None
    for b in backups:
        if b['time'] < target_cutoff:
            cand = b
            break
            
    if cand:
        # Check if the file still exists in history
        history_file = os.path.join(cand['folder'], cand['id'])
        if os.path.exists(history_file):
            restoration_candidates.append(cand)

print(f"Total project files found in history: {len(grouped)}")
print(f"Files with valid backups before {target_cutoff}: {len(restoration_candidates)}")

# Output top 50 recent ones
for r in sorted(restoration_candidates, key=lambda x: x['time'], reverse=True)[:50]:
    print(f"{r['time'].strftime('%Y-%m-%d %H:%M:%S')} | {r['path']} | {os.path.basename(r['folder'])}\\{r['id']}")

# Save the full restoration plan
with open('restore_plan.json', 'w') as f:
    json.dump(restoration_candidates, f, indent=2, default=str)
