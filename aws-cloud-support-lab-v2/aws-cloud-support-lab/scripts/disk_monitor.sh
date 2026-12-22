#!/usr/bin/env bash
# Exibe uso de filesystem; não apaga nem altera arquivos.
set -euo pipefail
THRESHOLD="${1:-80}"
if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]] || (( THRESHOLD < 1 || THRESHOLD > 100 )); then
  echo "Uso: $0 [limite_percentual_1_a_100]" >&2
  exit 2
fi
df -P -x tmpfs -x devtmpfs | awk -v threshold="$THRESHOLD" '
NR==1 {print; next}
{
  gsub("%","",$5)
  print
  if ($5+0 >= threshold) {
    printf "ALERTA: %s está com %s%% de uso (limite %s%%)\n", $6, $5, threshold
  }
}'
