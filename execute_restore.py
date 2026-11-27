import json
import os
import shutil

# Load the filtered plan
with open('filtered_restore_plan.json', 'r') as f:
    plan = json.load(f)

print(f"Restoring {len(plan)} files...")

restored_count = 0
errors = []

for item in plan:
    src = os.path.join(item['folder'], item['id'])
    dst = item['path']
    try:
        # Ensure destination directory exists
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        # Restore the file
        shutil.copy2(src, dst)
        restored_count += 1
        # print(f"Restored: {dst}")
    except Exception as e:
        errors.append(f"Error restoring {dst}: {e}")

print(f"Successfully restored {restored_count} files.")
if errors:
    print(f"Encountered {len(errors)} errors:")
    for err in errors[:10]: # Show first 10 errors
        print(err)
else:
    print("No errors encountered.")
