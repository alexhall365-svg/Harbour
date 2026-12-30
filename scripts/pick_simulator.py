"""Prints the ID of the newest available simulator whose name matches a pattern."""
import json
import re
import subprocess
import sys

listing = subprocess.check_output(["xcrun", "simctl", "list", "devices", "available", "--json"])
found = []
for runtime, devices in json.loads(listing)["devices"].items():
    version = re.search(r"iOS-(\d+)-(\d+)", runtime)
    if version:
        found += [(int(version[1]), int(version[2]), d["name"], d["udid"])
                  for d in devices if re.search(sys.argv[1], d["name"])]
if not found:
    sys.exit(f"No simulator matches {sys.argv[1]!r}.")
best = max(found)
print(f"Using {best[2]} on iOS {best[0]}.{best[1]}", file=sys.stderr)
print(best[3])
