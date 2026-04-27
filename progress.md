# Said OS — ilerleme günlüğü

Son güncelleme: 2026-04-09

## Tamamlandı

- [x] Depo iskeleti: `README.md`, `docs/teknik-mimari.md`
- [x] `mkarchiso-said` + `mkarchiso-overrides/profiledef.sh` (Said OS kimliği: `saidos`, `install_dir=said`)
- [x] `profiles/flatpak-varsayilan.txt` (önerilen Flathub kimlikleri)
- [x] `scripts/yerel-iso-uret.sh` (ISO üretim sarmalayıcısı)
- [x] Asistan / bağlam dosyaları: `cloude.md`, `.cloudeignore`, `progress.md`

## Devam eden / sıradaki

- [x] **mkarchiso** releng birleştirme: `scripts/profil-releng-birlestir.sh` + `mkarchiso-overrides/`
- [x] `customize_airootfs.sh`: grafik hedef, SDDM, NetworkManager, firewalld, AppArmor; ağ yığını NM lehine; `tr_TR.UTF-8` (locale-gen başarısızsa `C.UTF-8`)
- [x] İsteğe bağlı `[multilib]`: `ENABLE_MULTILIB` veya `SAID_MULTILIB=1` (eski: `ACH_MULTILIB=1`)
- [x] Flatpak: `scripts/flatpak-varsayilan-kur.sh` + `profiles/flatpak-varsayilan.txt`
- [x] Gizlilik manifestosu taslağı: `docs/gizlilik-manifestosu.md`
- [x] **Calamares** iskeleti: branding `saidos`, `mount.conf` (Btrfs `/@`, `/@home`, `/@cache`, `/@log`), `partition.conf` (luks2, EFI önerisi), canlı kullanıcı **`said`** + SDDM Wayland autologin + Calamares autostart
- [x] Canlı oturum / NM / firewalld birlikte sorun çıkarsa ağ QA matrisi (Calamares servisleri düzeltildi)
- [ ] QEMU/gerçek donanım smoke test listesi ve otomasyon (isteğe bağlı CI) (Planlandı)

## Bilinen riskler / notlar

- `profiledef.sh` içindeki `bootmodes` ve dosya izinleri, kullanılan **archiso** sürümüne göre güncellenmelidir; güncel `releng/profiledef.sh` ile diff alın.
- Arch tabanı **rolling** olduğundan, ISO üretim tarihi ve paket sürümleri sürüm notlarında kayıt altına alınmalıdır.

## Sürüm hedefleri (hatırlatma)

| Aşama | Odak |
|-------|------|
| MVP | Önyüklenebilir canlı ISO, Plasma Wayland, temel paket seti, grafik kurulum iskeleti |
| Beta | Donanım matrisi, güvenlik paneli prototipi, dokümantasyon |
| Kararlı | İmzalı release, çoklu dil, erişilebilirlik gözden geçirmesi |

---

*Bu dosyayı görev tamamlandıkça veya mimari değiştikçe güncelleyin.*
