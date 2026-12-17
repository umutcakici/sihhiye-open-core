# Sıhhiye Open Core

**50–70 Yaş Arası Kullanıcılar ve Çok Dilli Aileler İçin Çevrimdışı, Sıfır-Bulut, Egemen Yerel Yapay Zekâlı Açık İlaç Güvenliği Altyapısı**

[English](README.md) · [Türkçe](README.tr.md) · [Canlı Portföy](https://umutcakici.github.io/portfolio/?lang=tr) · [BİLGE 1B Ölçüm Raporu](benchmarks/bilge_1b_pilot_2026-12-14.md) · [Açık Katalog Şeması](schemas/medication_catalog_schema.sql)

---

## Neden Var?

50–70 yaş arası milyonlarca insan günümüzde akıllı telefon kullanıyor ama yapay zekâ veya bulut teknolojisini bilmek zorunda değil. Buna karşın ticari ilaç uygulamaları hesap açmayı zorunlu kılıyor, hassas sağlık geçmişini buluta topluyor ve temel güvenlik özelliklerini abonelik duvarı arkasına kilitliyor; resmî kullanma talimatları ise yaşlı ve çok dilli kullanıcılar için okunması zor teknik metinler olarak kalıyor.

**Sıhhiye Open Core**, şu an kapalı aile TestFlight betasında olan **Sıhhiye**'nin (`v1.2.2` · **414/414 otomatik test yeşil** · **23.137 resmî ilaç** ve **10.525 kullanma talimatı** çevrimdışı indekslenmiş) açık kaynaklı mimari, güvenlik şartnamesi, açık katalog şeması ve yerel yapay zekâ ölçüm katmanıdır.

### Temel İlkeler (Sıfır Bulut, Sıfır İzleme)
- **Sıfır Bulut · Sıfır Hesap · Sıfır Reklam/İzleme:** İlaç listesi, saatler, alerji kayıtları ve notlar yalnız kullanıcının kendi telefonunda kalır. Sunucusuz aile kurulumu **QR kod ve NFC dokundur-aktar** (`"Yakınım için hazırla"`) ile çalışır.
- **0-Bayt Çevrimdışı Sesli Okuma & Sözlük-Kilitli Sesli İlaç Arama:** Kişisel ilaç adı, saat, kalan adet ve SKT'yi ağ trafiği olmadan cihaz içinde okuyan hoparlör akışı + zor ilaç adlarını söyleyemeyen yaşlılar için sıfır kişisel verili, 1.000+ TİTCK ilaç/etken madde sözlüğüne ve yerel BİLGE 1B doğrulamasına kilitli anonim sesli katalog arama katmanı.
- **Canlı Kamera İlaç Kutusu Tanıma ("Bu kutu ne?"):** Cihaz-içi `VisionKit`/`ML Kit` kutu kırpma (`+0 MB`, `$0`) ve basılı kutu görsel/metin tanıma; hap rengi/şeklinden tahmin kesinlikle yasaktır, belirsiz kutuda `"Tanıyamadım, eczacına göster"` döner.
- **GPS-Gizli Nöbetçi Eczane:** Konum verisi hiçbir sunucuya gönderilmez; cihaz yalnızca il bazlı kamusal listeyi alır ve en yakın eczaneye uzaklığı telefonun kendi içinde hesaplar.
- **Sıfır Halüsinasyon Güvenlik Kilidi:** Cihaz-içi `VisionKit`/`ML Kit` kutu kırpma (`+0 MB`, `$0`), OCR ve GS1 DataMatrix doğrulaması emin olmadığı eşleşmeleri tahmin etmek yerine reddeder (`"Tanıyamadım, eczacına göster"`). Her güvenlik rozeti birebir prospektüs cümlesine kilitlidir; etkileşim ve alerji kontrolleri çevrimdışı çalışır.
- **İlaç ve Takviye Kesin Ayrımı:** Takviye edici gıdalar beşerî ilaçlardan kesin biçimde ayrılır (`"İlaç değil · Takviye edici gıda · Resmî prospektüs yok"`).
- **Eski/Günlük Telefonlar ve Çok Dilli Erişim:** Kodda hazır **Türkçe, İngilizce ve Kürtçe (Kurmancî)** arayüzler, mobil TTS olmayan diller için anadili sesli uyarılar ve ülke ülke tak-çalıştır katalog adaptörleri (Türkiye → Sırbistan `ALIMS`, Balkanlar ve AB gurbet toplulukları).

---

## Uygulama İçi Ekranlar ve Kalıcı Tasarım Dili

Sıhhiye, ortak görsel kimlik olarak **Sıcak Mat-Seramik 3B** tasarım dilini (sıcak kâğıt yüzey `#FAF6EE`, adaçayı/toprak tonları, mat porselen dokulu ilaç ikonları, yumuşak katmanlı gölgeler) ve tek dokunuşla açılan **WCAG AAA Yüksek Kontrast ("Daha net")** modunu (`≥7,02:1` yazı kontrastı, keskin vektör yedeği) birleştirir.

| Sıcak Mat-Seramik 3B (v2 Bugün) | WCAG AAA Yüksek Kontrast (v1.2.2) | İnsan Onaylı Kutu Doğrulama | Büyük Yazılı Resmî Prospektüs |
|---|---|---|---|
| <img src="assets/v2_ceramic_today.jpg" width="210" alt="Sıhhiye v2 Sıcak Mat-Seramik 3B Bugün ekranı"> | <img src="assets/v1_2_high_contrast_today.png" width="210" alt="Sıhhiye v1.2.2 Yüksek Kontrast Bugün ekranı"> | <img src="assets/v1_2_scan_confirm.png" width="210" alt="Sıhhiye kutu doğrulama ekranı"> | <img src="assets/v1_2_leaflet_large_text.png" width="210" alt="Sıhhiye büyük yazılı kullanma talimatı ekranı"> |

---

## Egemen Yerel Yapay Zekâ Ölçümü (TÜBİTAK BİLGE 1B Pilotu)

Apple Silicon üzerinde %100 çevrimdışı (sıfır bulut API çağrısı) 30 gerçek ruhsatlı ilaç ve tam kullanma talimatıyla ölçüldü (`2026-12-14`):

| Ölçüm | Sonuç |
|---|---|
| 30 tam kullanma talimatı indeksleme (`Bilge-embedding-1B`, MLX 8-bit) | **2,28 saniye** |
| Halk diliyle Türkçe akıllı arama (15 sorgu) | **Top-1: %86,7 (13/15)** · **Top-3: %93,3 (14/15)** · `23,1 ms/sorgu` |
| Bozuk Kutu/Reçete OCR → Resmî Liste Kilidi (15 geçerli + 5 geçersiz) | **%100 doğru eşleşme (15/15)** · **%100 ret (5/5)** · **0 yanlış pozitif** |
| Alıntılı güvenlik rozetleri (aç-tok / araç / gebelik) | **12 / 24 / 30** (her rozet birebir prospektüs cümlesine kilitli) |

Tam ölçüm raporu: [benchmarks/bilge_1b_pilot_2026-12-14.md](benchmarks/bilge_1b_pilot_2026-12-14.md).  
*Model atfı:* `Bilge ile geliştirilmiştir — https://bilge.gov.tr/license`

---

## Tıbbi Cihaz Sınırı & Kamusal Açık Veri

- **Tıbbi cihaz değildir:** Sıhhiye tanı koymaz, reçete yazmaz ve doz önermez; resmî prospektüs metnini sadeleştirir, çift doz ve son kullanma tarihi (SKT) hatırlatması sunar.
- **Resmî açık veri başvuruları:** T.C. Sağlık Bakanlığı / TİTCK'ya resmî veri erişim başvurusu yapılmıştır (`CİMER #2606598900`, Kas 2026); nöbetçi eczane ve Tarım Bakanlığı (`GGBS`) onaylı takviye listeleri için ek kamu verisi talepleri hazırlanmıştır.

## Lisans

Bu depodaki tüm şemalar, ölçüm raporları ve açık dokümanlar [MIT Lisansı](LICENSE) ile yayımlanmıştır.  
*Atıf:* `Bilge ile geliştirilmiştir — https://bilge.gov.tr/license`
