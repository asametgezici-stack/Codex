import json
import os
import difflib

with open('restore_plan.json', 'r') as f:
    plan = json.load(f)

# Find story_detail_screen.dart in the plan
target = None
for p in plan:
    if 'story_detail_screen.dart' in p['path'].lower() and 'web' not in p['path'].lower():
        target = p
        break

if target:
    history_file = os.path.join(target['folder'], target['id'])
    current_file = target['path']
    
    print(f"Comparing current {current_file} with history version from {target['time']}")
    
    with open(current_file, 'r', encoding='utf-8') as f:
        curr_lines = f.readlines()
    with open(history_file, 'r', encoding='utf-8') as f:
        hist_lines = f.readlines()
        
    diff = list(difflib.unified_diff(curr_lines, hist_lines, fromfile='current', tofile='history', n=0))
    print(f"Total diff lines: {len(diff)}")
    for line in diff[:50]: # Show first 50 lines of diff
        print(line, end='')
else:
    print("story_detail_screen.dart not found in restore plan")
