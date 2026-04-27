#!/usr/bin/env bash
# mkarchiso: arch-chroot içinde çalışır (Said OS masaüstü canlı oturum)
set -euo pipefail

systemctl set-default graphical.target

systemctl enable sddm.service
systemctl enable NetworkManager.service
systemctl enable firewalld.service

if [[ -f /usr/lib/systemd/system/apparmor.service ]]; then
  systemctl enable apparmor.service || true
fi

# releng varsayılanı systemd-networkd + iwd; Plasma tarafında ağ için öncelik NetworkManager.
systemctl disable systemd-networkd.service systemd-networkd.socket iwd.service 2>/dev/null || true
systemctl mask systemd-networkd.service systemd-networkd.socket 2>/dev/null || true

# Canlı masaüstü: SDDM autologin kullanıcısı
if ! id said &>/dev/null; then
  useradd -m -G wheel,audio,video,network,storage,optical -s /bin/bash said
fi
passwd -d said  # Şifresiz giriş
printf '%s\n' 'said ALL=(ALL) NOPASSWD: ALL' >/etc/sudoers.d/99-said-live
chmod 440 /etc/sudoers.d/99-said-live

# SDDM otomatik giriş — canlı ISO'da şifre sorulmaması için
mkdir -p /etc/sddm.conf.d
cat >/etc/sddm.conf.d/autologin.conf <<EOF
[Autologin]
User=said
Session=plasma
EOF

if [[ -f /etc/locale.gen ]]; then
  sed -i 's/#\(tr_TR.UTF-8 UTF-8\)/\1/' /etc/locale.gen
  sed -i 's/#\(en_US.UTF-8 UTF-8\)/\1/' /etc/locale.gen || true
  if locale-gen; then
    echo 'LANG=tr_TR.UTF-8' >/etc/locale.conf
  else
    echo 'LANG=C.UTF-8' >/etc/locale.conf
  fi
else
  echo 'LANG=C.UTF-8' >/etc/locale.conf
fi

if [[ -d /root/calamares-config ]]; then
  echo "Calamares yapılandırması uygulanıyor..."
  mkdir -p /etc/calamares
  cp -rv /root/calamares-config/* /etc/calamares/
  rm -rf /root/calamares-config
fi
