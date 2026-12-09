#!/usr/bin/env bash
set -euo pipefail
[[ $EUID == 0 ]] || { echo 'Execute com sudo'; exit 1; }
state=/var/lib/linux-baseline
target=/etc/profile.d/cuidadodigital-shell.sh
[[ -f "$state/installed" ]] || { echo 'Nenhuma instalação registrada'; exit 0; }
if [[ -f "$state/original.sh" ]]; then cp -p -- "$state/original.sh" "$target"; else rm -f -- "$target"; fi
rm -f -- "$state/installed" "$state/original.sh"
rmdir "$state"
echo 'Removido. Abra uma nova sessão SSH.'
