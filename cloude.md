# Said OS — yapay zekâ / bulut asistan bağlamı

Bu dosya, depo üzerinde çalışan asistanlara proje kimliği, ilkeler ve pratik yönlendirme verir. **Kullanıcı tercihi:** yanıtlar Türkçe; teknik terimler gerektiğinde İngilizce kalabilir.

## Proje özeti

**Said OS:** Arch Linux tabanlı, açık kaynak, gizlilik odaklı masaüstü dağıtımı **konsepti ve üretim iskeleti**. Hedef: kurulum sonrası mümkün olduğunca az elle yapılandırma ile günlük kullanım; telemetri yok; Wayland öncelikli; Flatpak varsayılan uç uygulama kanalı; `pacman` + isteğe bağlı AUR.

Bu depo resmi Arch Linux projesi değildir; marka ve ticari kullanım yönergeleri yayın öncesi uyumlu olmalıdır.

## Depo yapısı (özet)

| Yol | Açıklama |
|-----|----------|
| `mkarchiso-said/` | Tam profil; **`./scripts/profil-releng-birlestir.sh`** ile `/usr/share/archiso/configs/releng` kopyalanıp doldurulur |
| `mkarchiso-overrides/` | Said OS `profiledef.sh`, `packages.extra` |
| `scripts/` | Yerel ISO betikleri |
| `profiles/` | Flatpak kimlik listesi (`flatpak-varsayilan-kur.sh` ile) |
| `docs/gizlilik-manifestosu.md` | Gizlilik özeti (taslak) |
| `docs/calamares-archiso.md` | Calamares ile archiso birlikte çalışma notları |
| `mkarchiso-overrides/airootfs/` | Canlı imaj `/etc` katmanı (Calamares vb.) |
| `docs/teknik-mimari.md` | Mimari ve karar özeti |
| `progress.md` | İlerleme ve yapılacaklar |
| `README.md` | İnsan okuyucu için giriş |

## Çalışma ilkeleri

1. **Gizlilik:** OS düzeyinde telemetri tasarıma uygun değildir; isteğe bağlı özellikler açıkça opt-in olmalıdır.
2. **Açık kaynak:** Tercih edilen bileşenler denetlenebilir lisanslarda tutulur.
3. **Modülerlik:** Snap varsayılan değildir; Steam / Snap kurulum akışında seçenektir.
4. **Güvenlik:** Güvenlik duvarı ve MAC (AppArmor gibi) varsayılan stratejide hedeflenir; detay `docs/teknik-mimari.md` içinde özetlenir.

## Kod ve içerik kuralları

- Kullanıcı istemedikçe gereksiz geniş refaktör veya alakasız dosya ekleme yapılmamalıdır.
- Belgeler ve betikler depodaki mevcut ton ile uyumlu olmalıdır.
- ISO üretimi, `archiso` paketi ve genelde Arch ortamı gerektirir; sandbox dışında veya kullanıcı makinesinde doğrulanır.

## Yaygın komutlar

```bash
./scripts/profil-releng-birlestir.sh   # releng → mkarchiso-said + Said OS paketleri
./scripts/yerel-iso-uret.sh            # ISO üretir (profil yoksa önce birleştirir)
```

## Referans bağlantılar (dış)

- [Mkarchiso — Arch Wiki](https://wiki.archlinux.org/title/Mkarchiso)
- [archiso kaynak](https://gitlab.archlinux.org/archlinux/archiso)

## İletişim notu

Kararlar veya mimari değişiklikler yapıldığında `docs/teknik-mimari.md` ve `progress.md` senkron tutulmalıdır.
