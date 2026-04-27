#!/usr/bin/env bash
# Said OS — yerel makinede ISO üretimi (Arch + archiso gerekli)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK="${ARCHISO_WORK:-$ROOT/work}"
OUT="${ARCHISO_OUT:-$ROOT/out}"
PROFILE="$ROOT/mkarchiso-said"

echo "Profil yenileniyor..."
"$ROOT/scripts/profil-releng-birlestir.sh"

if [[ -d "$WORK" ]]; then
  echo "Eski work/ dizini temizleniyor: $WORK"
  sudo rm -rf "$WORK"
fi

mkdir -p "$OUT"
echo "Çalışma: $WORK"
echo "Çıktı:   $OUT"
echo "Profil:  $ROOT/mkarchiso-said"

sudo mkarchiso -v -w "$WORK" -o "$OUT" "$PROFILE"
echo "Tamam. ISO: $OUT"
