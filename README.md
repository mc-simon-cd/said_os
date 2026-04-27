# Said OS

Arch Linux tabanlı, açık kaynaklı, gizlilik odaklı masaüstü dağıtımı **taslak** deposu. Amaç: kurulum sonrası günlük kullanıma yakın bir varsayılan sunmak; telemetri yok; Wayland öncelikli Plasma; Flatpak ile uç uygulamalar; `pacman` + isteğe bağlı AUR.

## Depo yapısı

| Yol | Açıklama |
|-----|----------|
| `mkarchiso-said/` | Birleştirilmiş tam mkarchiso profili (**önce** `scripts/profil-releng-birlestir.sh` çalıştırın) |
| `mkarchiso-overrides/` | `profiledef.sh`, `packages.extra`, canlı masaüstü için `customize_airootfs.sh`, isteğe bağlı multilib tetikleyici |
| `docs/gizlilik-manifestosu.md` | Kullanıcıya yönelik gizlilik özeti (taslak) |
| `profiles/flatpak-varsayilan.txt` | Varsayılan Flatpak uygulama kimlikleri |
| `scripts/yerel-iso-uret.sh` | Profil kökünden ISO üretim komutu (Özet) |
| `docs/teknik-mimari.md` | Mimari ve kararların özeti |
| `docs/calamares-archiso.md` | Calamares / `unpackfs` ve archiso yolları |
| `mkarchiso-overrides/airootfs/etc/calamares/` | Said OS branding ve modül YAML (canlı imaja birleşir) |

## Gereksinimler (ISO üretimi)

Arch Linux veya uyumlu ortamda:

- `archiso` (mkarchiso)
- Yeterli disk alanı ve `sudo`

```bash
sudo pacman -S archiso
```

## ISO üretimi

Profil, Arch `archiso` paketindeki **releng** şablonundan doldurulmalıdır ( `pacman.conf`, `syslinux/`, `efiboot/`, paket listesi vb. ):

```bash
./scripts/profil-releng-birlestir.sh
./scripts/yerel-iso-uret.sh
```

Veya elle:

```bash
./scripts/profil-releng-birlestir.sh
cd mkarchiso-said
sudo mkarchiso -v -w /tmp/archiso-said-work -o ../out .
```

`mkarchiso` sürüm **88+** için `profiledef.sh` içinde `bios.syslinux` ve `uefi.systemd-boot` kullanılır (eski `bios.syslinux.mbr` / `uefi-x64.systemd-boot.esp` kullanmayın).

**32 bit kütüphaneler (Steam vb.):** `mkarchiso-overrides/ENABLE_MULTILIB` dosyasını oluşturun (`ENABLE_MULTILIB.ornek` dosyasına bakın) veya `SAID_MULTILIB=1 ./scripts/profil-releng-birlestir.sh` çalıştırın. (Eski betikler için `ACH_MULTILIB=1` hâlâ tanınır.)

**Canlı oturum:** `customize_airootfs.sh` grafik hedefi, SDDM, NetworkManager ve firewalld’yi etkinleştirir; `mkarchiso` bunun için uyarı verebilir (özellik archiso’da “deprecated” — şimdilik destekleniyor).

**Flatpak:** Kurulu sistemde önerilen uygulamalar için `./scripts/flatpak-varsayilan-kur.sh`.

**Calamares:** `profil-releng-birlestir.sh`, Said OS için `/etc/calamares` yapılandırmasını imaja kopyalar (marka `saidos`, varsayılan Btrfs, `mount` modülünde `@` alt birimleri, `unpackfs` yolu `install_dir=said` ile eşleşir). Canlı oturum kullanıcısı **`said`** (SDDM otomatik giriş, Wayland). Ayrıntı: `docs/calamares-archiso.md`.

Çıktı `out/` altında oluşur. `pacman.conf` içindeki yansıları kendi ortamınıza göre güncelleyin.

## İlkeler (özet)

- **Gizlilik:** İşletim sistemi telemetrisi gönderilmez; isteğe bağlı hata raporlama ayrı politika ile tanımlanır.
- **Güvenlik:** Varsayılan olarak güvenlik duvarı ve AppArmor etkinleştirme adımları `customize_airootfs.sh` içinde hedeflenir.
- **Uygulamalar:** Tarayıcı, e-posta, medya oynatıcı ve sistem araçları artık ISO'ya (native) dahildir. Ek uç uygulamalar için Flatpak yapısı korunmuştur.

## Katkı

Öneriler ve paket listesi değişiklikleri pull request veya issue ile; bkz. `docs/teknik-mimari.md`.

## Uyarı

Bu depo resmi bir Arch Linux projesi değildir. “Arch Linux” ticari marka ve yönergelerine uygun isimlendirme ve atıflar yayın öncesi gözden geçirilmelidir. **Said OS** adı ve görselleri için de kendi marka / hukuk kontrolünüzü yapın.
