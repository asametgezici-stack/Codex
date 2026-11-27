import os
import datetime

cutoff = datetime.datetime(2026, 2, 15, 20, 0, 0)
lib_path = 'lib'

for root, dirs, files in os.walk(lib_path):
    for file in files:
        full_path = os.path.join(root, file)
        try:
            mtime = os.path.getmtime(full_path)
            mod_time = datetime.datetime.fromtimestamp(mtime)
            if mod_time > cutoff:
                print(f"{mod_time.strftime('%Y-%m-%d %H:%M:%S')} | {full_path}")
        except Exception as e:
            pass
