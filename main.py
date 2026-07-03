import json
import sys
from pathlib import Path

DB = Path("data/db.json")

if not DB.exists():
    sys.exit("error: database not initialized. run db_init first")

print("dayone-demo-py started:", json.loads(DB.read_text()))
