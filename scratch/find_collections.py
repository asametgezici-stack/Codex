import os
import re

collections = set()
pattern = re.compile(r"collection\(['\"]([^'\"]+)['\"]\)")

for root, dirs, files in os.walk('lib'):
    for f in files:
        if f.endswith('.dart'):
            path = os.path.join(root, f)
            with open(path, 'r', encoding='utf-8', errors='ignore') as fp:
                content = fp.read()
                for m in pattern.finditer(content):
                    collections.add(m.group(1))

print('Found collections in lib:')
for c in sorted(collections):
    print('-', c)
