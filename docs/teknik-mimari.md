# Said OS — teknik mimari özeti

## 1. Taban ve sürüm modeli

- **Taban:** Arch Linux (rolling). Paket kaynakları `pacman` ile; uç kullanıcı uygulamaları için **Flatpak** (Flathub) varsayılan öneri.
- **Neden?** Güncel çekirdek ve kütüphaneler ile düşük katman bakımı Arch ekosisteminde kalır; uygulama izolasyonu ve güncelleme ritmi Flatpak ile yönetilebilir.

## 2. Canlı sistem ve kurulum

- **Araç:** `mkarchiso-said/` profili canlı Plasma + Wayland oturumu üretir.
- **Kurulum arayüzü:** `calamares` paketi profilde listelenir; yapılandırma `mkarchiso-overrides/airootfs/etc/calamares/` altında (branding `saidos`, `mount` modülünde Btrfs alt birimleri, `unpackfs` archiso yolu, systemd-boot). Canlı oturum: kullanıcı `said`, SDDM autologin Plasma Wayland, Calamares oturum açılışında. Ayrıntı: `docs/calamares-archiso.md`.
- **Neden?** Grafik kurulum, “teknik bilgisi sınırlı kullanıcı” hedefi için zorunlu yaklaşım.

## 3. Masaüstü ve oturum

- **Varsayılan:** KDE Plasma, Wayland oturumu (`plasma-wayland-session`), `sddm` görüntü yöneticisi.
- **X11:** İkincil oturum; tam kaldırılmaz, QA yükü kabul edilir.
- **Neden?** Plasma + Wayland birleşimi, erişilebilirlik ve ayarlar merkezi açısından güçlü bir varsayılandır.

## 4. Güvenlik ve gizlilik (varsayılan hedefler)

- **firewalld:** Hizmet olarak etkin (`customize_airootfs.sh`).
- **AppArmor:** Paket ve servis etkinliği; profiller dağıtım olgunlaştıkça genişletilir.
- **Telemetri:** Yok; DNS / öneri servisleri kullanıcı opt-in olmalıdır.
- **Yedekleme:** ISO içinde otomatik yedek zorunlu değildir; `borgbackup` veya `restic` sonraki meta-paketlerle eklenebilir.

## 5. Paket stratejisi

- `packages.x86_64`: çekirdek, ağ, ses (PipeWire), Plasma, dosya yöneticisi, temel KDE araçları, `discover` + `flatpak`, güvenlik duvarı, kurulum araçları.
- Tarayıcı ve e-posta: **`profiles/flatpak-varsayilan.txt`** ile kurulum sonrası veya **`scripts/flatpak-varsayilan-kur.sh`** ile kullanıcı oturumunda.
- **`[multilib]`:** Varsayılan kapalı; `ENABLE_MULTILIB` veya `SAID_MULTILIB=1` (eski: `ACH_MULTILIB=1`) ile `profil-releng-birlestir.sh` pacman satırlarını açar.

## 5b. Canlı imaj özelleştirmesi

- `mkarchiso-overrides/customize_airootfs.sh`: imaj oluşturulurken chroot içinde çalışır; grafik hedef, SDDM, NetworkManager, firewalld; releng’deki systemd-networkd + iwd bu profilde maskelenir (masaüstü ağı basitleştirmesi). archiso’da bu kanca “deprecated” uyarısı verebilir; ileride systemd preset/snippet’e geçirilebilir.

## 6. Modüler / isteğe bağlı (henüz depoda detaylandırılmamış)

- Snap desteği varsayılan kapalı.
- Steam: `multilib` + kullanıcı seçimi; güvenlik duvarı kuralları dokümante edilmeli.
- AUR yardımcıları (`pamac` vb.): açık kaynak ve telemetrisiz sürüm tercihi politika ile seçilir.

## 7. Sonraki adımlar (öneri sırası)

1. `mkarchiso-said` ile başarılı ISO üretimi ve sanal makinede önyükleme.
2. Calamares için Said OS slaytları ve disk şeması (Btrfs + alt birimler şablonu).
3. “Said Security” ve “Said Update” için tek binary yerine başlangıçta Plasma applet / kısayol koleksiyonu.
4. Otomatik test: önyükleme, ağ, ses, Wayland oturumu, `firewall-cmd --state`.
