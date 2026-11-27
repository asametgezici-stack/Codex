import os
import re

targets = ['analytics', 'app_popups', 'codys', 'discussion_posts', 'patrons', 'polls', 'reactions', 'seen_popups', 'user_stats']

for t in targets:
    print(f"=== USAGE OF: {t} ===")
    pattern = re.compile(rf"collection\(['\"]{t}['\"]\)")
    for root, dirs, files in os.walk('lib'):
        for f in files:
            if f.endswith('.dart'):
                path = os.path.join(root, f)
                with open(path, 'r', encoding='utf-8', errors='ignore') as fp:
                    lines = fp.readlines()
                    for idx, line in enumerate(lines):
                        if pattern.search(line):
                            print(f"  {path}:{idx+1} -> {line.strip()}")
