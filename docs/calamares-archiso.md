# Calamares ve archiso (`mkarchiso`)

## Said OS profil notları

- **Canlı oturum:** Kullanıcı **`said`**, SDDM ile **Plasma (Wayland)** otomatik oturum; `sudo` şifresiz. Masaüstünde Calamares autostart (isteğe bağlı olarak autostart dosyasını kaldırabilirsiniz).
- **Btrfs:** `modules/mount.conf` içinde `/@`, `/@home`, `/@cache`, `/@log` alt birimleri tanımlıdır (kök Btrfs olduğunda).
- **LUKS:** `partition.conf` içinde `luksGeneration: luks2`; yalnızca BIOS + eski GRUB senaryolarında uyumluluk için `luks1` düşünülebilir.
- **install_dir:** `profiledef.sh` içinde `install_dir="said"` olduğundan, canlı ortamda squashfs yolu genelde  
  `/run/archiso/bootmnt/said/x86_64/airootfs.sfs`  
  şeklindedir.
- **Dosya adı / uzantı:** `mkarchiso` sürümünüze göre dosya `airootfs.sfs`, `airootfs.img` veya farklı bir isim olabilir. Canlı oturumda doğrulayın:
  - `ls /run/archiso/bootmnt/said/x86_64/`
- Gerekirse `mkarchiso-overrides/airootfs/etc/calamares/modules/unpackfs.conf` içindeki `source` satırını buna göre güncelleyin.

## Önyükleyici

- `bootloader.conf` şu an **systemd-boot**/`bootloader: "systemd-boot"` odaklıdır. Yalnızca BIOS veya karma senaryolarda Calamares sürümünüze göre **GRUB** seçenekleri eklemeniz gerekebilir.

## Marka görselleri

- `branding/saidos/` altındaki `logo.png`, `icon.png`, `welcome.png` yer tutucudur; yayın öncesi kendi görsellerinizle değiştirin.

## Paket

- `calamares` ve modül şeması **Arch ekstra deposundaki sürüme** bağlıdır; yapılandırma hatalarında `calamares -d` ile günlüğe bakın.
