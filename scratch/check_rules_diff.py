import re

with open('scratch/find_collections.py', 'r') as fp:
    pass

with open('firestore.rules', 'r', encoding='utf-8') as fp:
    rules_content = fp.read()

import subprocess
out = subprocess.check_output(['python', 'scratch/find_collections.py'], text=True)
collections = [line.replace('- ', '').strip() for line in out.splitlines() if line.startswith('- ')]

missing = []
for c in collections:
    if f"/{c}/" not in rules_content and f"/{c}" not in rules_content:
        missing.append(c)

print('Missing or unmatched collections in firestore.rules:')
for m in missing:
    print('  -', m)
