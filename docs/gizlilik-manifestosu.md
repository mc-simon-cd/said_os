# Said OS — gizlilik ve veri manifestosu (taslak)

Bu metin son kullanıcıya yönelik özet bir taahhüttür; yasal danışmanlık değildir.

## Toplama ve telemetri

- **Said OS işletim sistemi**, varsayılan olarak kullanım verisini, uygulama listesini veya kırpma günlüklerini uzak sunuculara **göndermez**.
- **Neden?** Gizlilik-öncelikli dağıtım hedefi; “varsayılan kapalı” telemetri ilkesi.

## Ağ ve üçüncü taraflar

- Paket ve yazılım güncellemeleri, kullanıcı etkinleştirdiğinde **Arch yansıları**, **Flathub** veya eklediğiniz depolar üzerinden gerçekleşir; bu hizmetlerin kendi gizlilik politikaları geçerlidir.
- **Düz metin aynalar** (HTTP) kullanıyorsanız ağ operatörleri hangi paketlerin indirildiğini teorik olarak görebilir; mümkünse **HTTPS yansıları** tercih edin.

## Güncelleme ve güvenlik

- Güvenlik duvarı ve MAC (ör. AppArmor) **savunmayı güçlendirir**, ancak tek başına tüm tehditleri ortadan kaldırmaz.
- Düzenli yedekleme kullanıcı sorumluluğundadır; Said OS tarafında yedekleme **isteğe bağlı** modüllerle sunulabilir.

## Değişiklikler

Bu manifesto sürümleri ilerledikçe güncellenir. Topluluk geri bildirimi issue veya pull request ile önerilebilir.
