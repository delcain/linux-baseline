#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
while IFS= read -r -d '' file; do bash -n "$file"; done < <(find . -name '*.sh' -not -path './.git/*' -print0)
echo 'Sintaxe Bash OK'
