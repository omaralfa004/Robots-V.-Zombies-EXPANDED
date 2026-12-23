#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"
log="$(mktemp)"
java -jar tools/ffdec/ffdec.jar -importScript robotsvszombies.swf play/rvz.swf mod/scripts 2>&1 | tee "$log"
if grep -qiE "error|exception|failed|severe" "$log"; then
  echo "Build reported errors (see above)." >&2
  exit 1
fi
echo "Built play/rvz.swf"
