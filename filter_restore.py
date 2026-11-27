import json
import os
import shutil

# Load the previously generated plan
with open('restore_plan.json', 'r') as f:
    plan = json.load(f)

# Filters
exclude_prefix = r'c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\screens\web'
# Also exclude anything in lib\web generally if it exists
exclude_prefix_general = r'c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\web'

filtered_plan = []
for p in plan:
    path = p['path'].lower()
    if path.startswith(exclude_prefix.lower()) or path.startswith(exclude_prefix_general.lower()):
        continue
    filtered_plan.append(p)

print(f"Original files in plan: {len(plan)}")
print(f"Filtered files (excluding web): {len(filtered_plan)}")

# Check for Profile Screen specifically
profile_screen = next((p for p in filtered_plan if 'profile_screen.dart' in p['path'].lower()), None)
if profile_screen:
    print(f"✅ Found Profile Screen backup: {profile_screen['time']}")
else:
    print("❌ Profile Screen NOT found in history before the disaster.")

# Save the filtered plan
with open('filtered_restore_plan.json', 'w') as f:
    json.dump(filtered_plan, f, indent=2, default=str)

# Execution function
def execute_restore(plan_to_exec):
    restored_count = 0
    errors = []
    for item in plan_to_exec:
        src = os.path.join(item['folder'], item['id'])
        dst = item['path']
        try:
            # Ensure directory exists (though it should)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(src, dst)
            restored_count += 1
        except Exception as e:
            errors.append(f"Error restoring {dst}: {e}")
    return restored_count, errors

# We'll run the execution in the next step after verifying this list.
