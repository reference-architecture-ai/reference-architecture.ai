#!/usr/bin/env bash
# Usage: scripts/llms-md.sh SITE_DIR BASE_URL
# Writes a Markdown version of every built page plus llms.txt, then verifies them.
set -euo pipefail
site=$1 base=$2
tool="$(dirname "$0")/llms_md.py"
# Excluded: json/ and json-ad/ are JSON data feeds that Zola renders under an
# .html name, not content pages.
excludes=(--exclude 'json/index.html' --exclude 'json-ad/index.html')
python3 "$tool" build "$site" --base-url "$base" "${excludes[@]}" \
  --title "Reference Architecture for AI" \
  --summary "Reference architecture patterns for production AI agent systems."
python3 "$tool" check "$site" --base-url "$base" "${excludes[@]}"
