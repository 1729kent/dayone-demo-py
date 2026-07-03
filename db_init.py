import json
from pathlib import Path

Path("data").mkdir(exist_ok=True)
Path("data/db.json").write_text(json.dumps({"users": [], "version": 1}))
print("db initialized")
