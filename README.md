# Black Mesa Türkçe Dublaj

Black Mesa (2020) için yapay zekâ ile hazırlanmış, gayriresmî Türkçe dublaj modu. Bilim insanları, güvenlik görevlileri, askerler, G-Man ve tesis anonsları kendi orijinal seslerinin tınısıyla Türkçe konuşur.

## İçerik

- Oyundaki 2.764 konuşma satırının 2.739'u Türkçe seslendirildi.
- Her karakterin sesi, oyundaki kendi kayıtlarından örnek alınarak klonlandı.
- Satırın duygusu (öfke, korku, panik, fısıltı) orijinal kayıttan ölçülüp Türkçe söyleyişe taşındı.
- Tesis anonsları (VOX) orijinaldeki kadın sesiyle, anonsun başındaki ve sonundaki sinyal sesleri korunarak seslendirildi.
- Telsiz, hoparlör ve tren anonsu gibi satırlarda orijinalin ses rengi ve telsiz efekti Türkçe sese de uygulandı.
- Askerlerin telsiz konuşmaları satır satır klonlandı, böylece her telsiz sesi orijinaline benziyor.
- Sayılar, saatler, yüzdeler ve kodlar Türkçe okunuşuyla seslendirildi.
- Her satır otomatik kalite kontrolünden geçti: yazıya dökme ile eksik ya da kesik söyleyiş, ses benzerliği, cinsiyet, doğallık ve konuşma hızı ölçüldü. Kalite kontrolünden geçemeyen az sayıdaki satır ve sözsüz sesler (nefes, inleme, çığlık) orijinal halinde bırakıldı.

## Gereksinimler

- Black Mesa (Steam)

## Kurulum

1. Arşivi herhangi bir klasöre açın.
2. `KUR.bat` dosyasını çalıştırın. Oyun klasörünü Steam kütüphanelerinde kendisi bulur.
3. Oyun klasörü bulunamazsa yolu elle verin:
   `KUR.bat "D:\SteamLibrary\steamapps\common\Black Mesa"`

Dublaj, oyunun kendi eklenti klasörüne (`bms\custom\turkce_dublaj`) kurulur. Oyunun hiçbir dosyası değiştirilmez, bu yüzden yedek almaya gerek yoktur.

Elle kurmak isterseniz arşivdeki `turkce_dublaj` klasörünü `Black Mesa\bms\custom` klasörüne kopyalayın.

## Güncelleme

Yeni sürümü indirip `KUR.bat` dosyasını çalıştırın. Kurucu eski sürümü önce kaldırır, sonra yenisini kurar.

## Kaldırma

`KALDIR.bat` dosyasını çalıştırın ya da `Black Mesa\bms\custom\turkce_dublaj` klasörünü silin.

## Sürümler

- **v1.1.0:** 2.081 satır yeni bir ses yöntemiyle baştan seslendirildi. Sesler karakterlerin orijinaline daha çok benziyor, ses tonu orijinale daha yakın ve Türkçe söyleyiş daha doğal. Yeni hali daha iyi olmayan satırlarda önceki ses korundu.
- **v1.0.1:** Güvenlik amirinin telsiz konuşmaları (9 satır) artık telsiz efektli: dar bant ses, bip ve cızırtı. 5'i kendi orijinal telsiz kaydından yeniden klonlandı. İngilizce kalan 13 konuşma satırı (telsiz, acil durum anonsları, kadın bilim insanı) da Türkçe seslendirildi.
- **v1.0.0:** İlk sürüm.

## Nasıl yapıldı

- Ses klonlama ve seslendirme: VoxCPM2 (v1.1.0'dan itibaren), Chatterbox (çok dilli) ve ses dönüştürme
- Duygu ölçümü: emotion2vec
- Kalite kontrolü: Whisper (yazıya dökme), wav2vec2 (cinsiyet), SQUIM (doğallık)
- Anons ve telsiz efektleri: orijinal kayıttan ses rengi eşleme, sinyal seslerinin tespiti ve aktarımı

Hazırlayan: Göksu Demirci. Proje sayfası: [goksudemirci.tech](https://goksudemirci.tech/#black-mesa-turkce-dublaj)

Diğer indirme yerleri: [Nexus Mods](https://www.nexusmods.com/blackmesa/mods/59) ve [ModDB](https://www.moddb.com/games/black-mesa/addons/black-mesa-turkish-ai-voice-dub-turkce-dublaj)

Aynı yöntemle hazırlanan diğer dublaj: [Vampire: The Masquerade - Bloodlines Türkçe Dublaj](https://github.com/demircigoksu/vtmb-turkce-dublaj)

## Lisans ve izinler

Kişisel kullanım, dublajlı oynanış videosu ve link paylaşımı serbesttir. Dosyalar yazılı izin olmadan başka bir siteye ya da atölyeye yüklenemez, satılamaz, başka bir pakete eklenemez ve yapay zekâ eğitiminde kullanılamaz. Bu kural önceki sürümler için de geçerlidir. Ayrıntılar [LICENSE](LICENSE) dosyasındadır.

## Yasal not

Bu, ticari olmayan, gayriresmî bir hayran çalışmasıdır. Oyun, karakterler ve orijinal seslendirmeler hak sahiplerine aittir (Crowbar Collective, Valve). Bu mod onlarla bağlantılı değildir ve onlar tarafından onaylanmamıştır. Türkçe sesler yapay zekâ ile üretilmiştir ve orijinal seslendirme sanatçılarının kendi performansları değildir. Hak sahiplerinden ya da seslendirme sanatçılarından gelecek kaldırma talepleri hemen yerine getirilir.
