# Said OS Kurulum Rehberi

Said OS, teknik bilgisi sınırlı kullanıcıların bile kolayca kurabileceği şekilde tasarlanmıştır. Bu rehber, ISO dosyasını indirdikten sonraki adımları kapsar.

## 1. Hazırlık ve Başlangıç

1. Üretilen ISO dosyasını (`out/` dizinindeki `.iso`) bir USB belleğe (BalenaEtcher veya `dd` komutu ile) yazdırın.
2. Bilgisayarınızı USB bellekten başlatın (Boot).
3. Karşınıza **Said OS Live** masaüstü (KDE Plasma) gelecektir.

## 2. Kurulum Adımları

Canlı masaüstü açıldığında **Calamares** kurulum yardımcısı otomatik olarak başlayacaktır. Kurulumu şu adımları izleyerek tamamlayabilirsiniz:

1.  **Hoş Geldiniz:** Dilinizi seçin (Varsayılan: Türkçe).
2.  **Konum:** Saat diliminizi ve bölgenizi seçin.
3.  **Klavye:** Klavye düzeninizi kontrol edin.
4.  **Bölümler:** 
    *   **Diski Sil:** En kolay seçenektir, tüm diski Said OS için hazırlar.
    *   **Elle Bölümleme:** (Uzmanlar için) Btrfs alt birimleri (`@`, `@home`) kullanılacak şekilde yapılandırılmıştır.
5.  **Kullanıcılar:** Adınızı ve parolanızı belirleyin. "Otomatik giriş" seçeneğini isteğe bağlı olarak işaretleyebilirsiniz.
6.  **Özet:** Yapılacak işlemleri gözden geçirin.
7.  **Yükle:** Kurulumu başlatın.

## 3. Kurulum Sonrası

Kurulum tamamlandığında bilgisayarınızı yeniden başlatmanız istenecektir. USB belleği çıkartın ve yeni sisteminize giriş yapın.

### Önemli Bilgiler
- **Canlı Oturum Kullanıcısı:** `said`
- **Canlı Oturum Parolası:** (Boş / Şifresiz)
- **Güvenlik:** Kurulum sonrası `firewalld` ve `AppArmor` varsayılan olarak aktif gelecektir.
- **Uygulamalar:** Firefox, Thunderbird ve VLC gibi araçlar kurulu gelecektir. Ek uygulamalar için **Discover** (Yazılım Merkezi) uygulamasını kullanabilirsiniz.

---
*Said OS — Gizlilik ve Adalet Öncelikli İşletim Sistemi*
