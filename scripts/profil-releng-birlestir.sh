#!/usr/bin/env bash
# Arch Linux üzerinde: /usr/share/archiso/configs/releng → mkarchiso-said + Said OS üstü yazımı
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="${ARCHISO_RELENG:-/usr/share/archiso/configs/releng}"
DST="$ROOT/mkarchiso-said"
OVR="$ROOT/mkarchiso-overrides"

if [[ ! -f "$SRC/profiledef.sh" ]]; then
  echo "releng profili bulunamadı: $SRC" >&2
  echo "Kurun: sudo pacman -S archiso" >&2
  exit 1
fi

if [[ ! -f "$OVR/profiledef.sh" ]] || [[ ! -f "$OVR/packages.extra" ]]; then
  echo "Eksik: mkarchiso-overrides/ (profiledef.sh, packages.extra)" >&2
  exit 1
fi

echo "Kaynak: $SRC"
echo "Hedef:  $DST"

mkdir -p "$DST"
# Sahiplik korunamayan ortamlarda cp -a / rsync -a hata verebilir; -rlptD ≈ -a ama uid/gid kopyalanmaz.
CP=(cp -a)
if cp --help 2>&1 | grep -q 'no-preserve'; then
  CP=(cp -a --no-preserve=ownership)
fi

if command -v rsync >/dev/null 2>&1; then
  rsync -rlptD --delete "$SRC/" "$DST/"
else
  tmp="$(mktemp -d)"
  "${CP[@]}" "$SRC"/. "$tmp/"
  rm -rf "$DST"
  mkdir -p "$DST"
  "${CP[@]}" "$tmp"/. "$DST/"
  rm -rf "$tmp"
fi

cp -f "$OVR/profiledef.sh" "$DST/profiledef.sh"
cp -f "$SRC/packages.x86_64" "$DST/packages.x86_64.orig-releng"
{
  cat "$SRC/packages.x86_64"
  echo ""
  echo "# --- Said OS ek paketleri ---"
  grep -v '^[[:space:]]*#' "$OVR/packages.extra" | grep -v '^[[:space:]]*$' || true
} >"$DST/packages.x86_64"

if [[ -f "$OVR/ISO-README.md" ]]; then
  cp -f "$OVR/ISO-README.md" "$DST/README.md"
fi

if [[ -d "$OVR/airootfs" ]]; then
  if command -v rsync >/dev/null 2>&1; then
    rsync -rlptD "$OVR/airootfs/" "$DST/airootfs/"
  else
    mkdir -p "$DST/airootfs"
    "${CP[@]}" "$OVR/airootfs/." "$DST/airootfs/"
  fi
fi

if [[ -f "$OVR/customize_airootfs.sh" ]]; then
  install -Dm755 "$OVR/customize_airootfs.sh" "$DST/airootfs/root/customize_airootfs.sh"
fi

if [[ -d "$OVR/calamares-config" ]]; then
  mkdir -p "$DST/airootfs/root/calamares-config"
  cp -rv "$OVR/calamares-config/." "$DST/airootfs/root/calamares-config/"
fi

# pacman.conf'u temizle ve releng'den kopyala (birikmeyi önlemek için)
cp -f "$SRC/pacman.conf" "$DST/pacman.conf"

if [[ "${SAID_MULTILIB:-}" == "1" ]] || [[ "${ACH_MULTILIB:-}" == "1" ]] || [[ -f "$OVR/ENABLE_MULTILIB" ]]; then
  echo "pacman.conf: [multilib] etkinleştiriliyor..."
  sed -i '/^#\[multilib\]$/,/^#Include = \/etc\/pacman.d\/mirrorlist$/s/^#//' "$DST/pacman.conf"
fi

# Calamares için EndeavourOS deposu ekle (ArcoLinux artık aktif değil)
echo "pacman.conf: [endeavouros] ekleniyor (Calamares için)..."
cat <<EOF >>"$DST/pacman.conf"

[endeavouros]
SigLevel = Never
Server = https://mirror.alpix.eu/endeavouros/repo/endeavouros/\$arch
EOF

echo "Tamam. Şimdi: cd mkarchiso-said && sudo mkarchiso -v -w /tmp/archiso-said-work -o ../out ."
echo "(veya: $ROOT/scripts/yerel-iso-uret.sh)"
