#!/usr/bin/env bash
set -euo pipefail
[[ $EUID == 0 ]] || { echo 'Execute com sudo'; exit 1; }
base=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
source /etc/os-release
case "$ID:$VERSION_ID" in
  amzn:2023) bash "$base/distributions/amazon-linux-2023.sh" ;;
  debian:13) bash "$base/distributions/debian-13.sh" ;;
  ubuntu:*) bash "$base/distributions/ubuntu.sh" ;;
  *) echo 'Distribuição não suportada'; exit 1 ;;
esac
target=/etc/profile.d/cuidadodigital-shell.sh
state=/var/lib/linux-baseline
install -d -m 700 "$state"
if [[ ! -e "$state/installed" ]]; then
  if [[ -e "$target" ]]; then cp -p -- "$target" "$state/original.sh"; fi
  touch "$state/installed"
fi
tmp=$(mktemp)
trap 'rm -f -- "$tmp"' EXIT
cat "$base/common/"{shell,aliases,history,completions,prompt}.sh "$base/modules/"{git,docker,aws}.sh > "$tmp"
bash -n "$tmp"
install -m 644 "$tmp" "$target"
echo 'Instalado. Abra uma nova sessão SSH.'
