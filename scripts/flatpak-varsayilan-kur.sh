#!/usr/bin/env bash
# profiles/flatpak-varsayilan.txt içindeki uygulamaları Flathub üzerinden kurar (kullanıcı oturumu).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LIST="$ROOT/profiles/flatpak-varsayilan.txt"

if ! command -v flatpak >/dev/null 2>&1; then
  echo "flatpak bulunamadı." >&2
  exit 1
fi

flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

while IFS= read -r line || [[ -n "$line" ]]; do
  line="${line#"${line%%[![:space:]]*}"}"
  [[ -z "$line" || "$line" =~ ^# ]] && continue
  echo ">>> $line"
  flatpak install -y flathub "$line"
done <"$LIST"

echo "Tamam."
