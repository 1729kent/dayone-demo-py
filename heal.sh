#!/usr/bin/env bash
# ドキュメントを正しい状態に戻す（デモのリセット用）
set -euo pipefail
cd "$(dirname "$0")"
perl -0pi -e 's/2\. アプリを起動/2. データベースを初期化:\n\n   ```\n   uv run python db_init.py\n   ```\n\n3. アプリを起動/s' README.md
echo "healed: README includes the db_init step"
