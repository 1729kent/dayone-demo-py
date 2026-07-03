#!/usr/bin/env bash
# 前提手順の記載漏れを注入する: README から db_init の手順を削除する
set -euo pipefail
cd "$(dirname "$0")"
perl -0pi -e 's/2\. データベースを初期化:\n\n   ```\n   uv run python db_init\.py\n   ```\n\n3\. アプリを起動/2. アプリを起動/s' README.md
echo "rot injected: README lacks the db_init step"
