#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL to capture.}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR to an evidence directory outside the project.}"

CAPTURE_DIR="$(/usr/bin/time -p realpath -m "$CAPTURE_DIR")"
/usr/bin/time -p node -e 'const u=new URL(process.argv[1]);if(!["http:","https:"].includes(u.protocol))process.exit(1)' "$CAPTURE_URL"
case "$CAPTURE_DIR/" in
  "$PROJECT_DIR/"*) echo 'CAPTURE_DIR must be outside the project directory.' >&2; exit 1 ;;
esac
/usr/bin/time -p mkdir -p "$CAPTURE_DIR"

if [[ ! -f "$PROJECT_DIR/.omgithub/scripts/default-capture.mjs" ]]; then
  echo 'Capture runtime script is missing.' >&2
  exit 1
fi
/usr/bin/time -p node "$PROJECT_DIR/.omgithub/scripts/default-capture.mjs"
