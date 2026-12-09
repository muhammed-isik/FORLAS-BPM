# 2. Mevcut süreç (as-is)

> Durum: taslak, 2026-12-09. Otomasyon kısmı canlı n8n akışından çıkarıldı (25.11.2026 yayını, 07.12.2026'da salt okunur incelendi). Elle yapılan işler ve itiraz bölümü görüşmeyle tamamlanacak.

## Tetikleyici ve bitiş

- Süreci başlatan olay: carinin bakiyesinin açık kalması. Otomasyonda her gün 07:30 çalışan zamanlayıcı.
- Sürecin bittiği an: bakiye kapanır ya da asgari tutarın (1.000 TL) altına iner.

## Adımlar

| # | Adım | Kim | Sistem / araç | Sıklık |
| --- | --- | --- | --- | --- |
| 1 | Satış ve borç kaydı | Plasiyer, muhasebe | Logo Tiger | Sürekli |
| 2 | Günlük alacak listesi PDF'i plasiyere | n8n, "Alacak Takip Listesi" akışı (ayrı süreç) | Logo SQL, Gotenberg, WhatsApp, Telegram | Her gün 08:00 |
| 3 | Aday cariler ve kademe belirleme | n8n, "Alacaklara Tahsilat Mesajı" akışı | Logo SQL | Her çalışmada |
| 4 | Mesaj metnini yazma | n8n yapay zekâ adımı; kurala uymazsa sabit şablon | Belirsiz ücretsiz model ("auto", yedek "openrouter/free") | Cari başına haftada bir |
| 5 | Gönderim | n8n | Evolution API, tek merkezi WhatsApp hattı; denemede plasiyerin numarasına | Her gün 07:30 |
| 6 | Gönderim kaydı | n8n | n8n "Vade mesaj kaydı" tablosu | Her mesaj |
| 7 | Müşteri cevabının kaydı | n8n, "Müşteri mesajları (gelen)" akışı | Evolution webhook | Plasiyer hatları bağlı olmadığı için çalışmıyor |
| 8 | Takip ve tahsilat | Plasiyer | Telefon, ziyaret | Cuma tahsilat günü **[Doğrulanacak]** |
| 9 | Ödeme kaydı | Muhasebe **[Doğrulanacak]** | Logo: nakit, havale/EFT, kredi kartı, çek, senet | Ödeme günü |
| 10 | İtiraz | **[Doğrulanacak]** | Kayıt dışı | Aşağıdaki bölüme bakın |
| 11 | Haftalık özet | Yok | — | — |

## Akış diyagramı

[diyagramlar/mevcut-surec.md](diyagramlar/mevcut-surec.md)

## n8n akışı ayrıntısı

"Alacaklara Tahsilat Mesajı", 25.11.2026 yayını. Taslak sürüm yayındakinden yalnız düğüm konumlarıyla farklı.

| # | Düğüm | Ne yapıyor | Dikkat |
| --- | --- | --- | --- |
| 1 | A1 Zamanlayıcı | Her gün 07:30 | Tasarımda perşembe 18:00'di |
| 2 | A2 Ayarlar | Asgari bakiye 1.000 TL, tatil cumaları, tahsilat sorumlusu, 12 haftalık geçmiş, metin kaynağı "yapay zekâ", dört yedek şablon; haftanın cumasını hesaplar | Şablonlar 20.11 metinleri, 09.12 metinleri değil |
| 3 | A3 Cuma tatil mi | Haftanın cuması tatildeyse durur | |
| 4 | B1 Alacaklar | CB. yetki kodlu, Akide dışı, bakiyesi en az 1.000 TL cariler: bakiye, FIFO ile en eski açık borç günü, liste, müşteri numarası (cari kodundan), temsilci ve numarası | CM. canlıda çıkarılmış |
| 5 | E1 Bağlı hatlar | WhatsApp hatlarını ve bağlı olup olmadıklarını okur | |
| 6 | E2 Mesaj geçmişi | Kayıt tablosunun son 12 haftası | |
| 7 | F1 Ödemeler | Son 12 haftanın tahsilatları, cari ve gün bazında | CB. ve CM. okur |
| 8 | R1a, R1b, R2 | Bütün listeyi PDF yapıp merkezi hattan sabit bir numaraya gönderir | Ana işle aynı çalışmada, hata koruması yok |
| 9 | C1, G2 | Okumalar bitince carileri tek tek döngüye sokar | Döngü sonunda özet yok |
| 10 | E5 Bu hafta gönderildi mi | Bu haftanın cumasıyla "gönderildi" satırı varsa atlar | Hafta cumartesi dönüyor |
| 11 | F11 Metin kaynağı | "yapay zekâ" ya da "sabit" | Başka bir değer de yapay zekâya gider |
| 12 | F3 Yapay zekâ | Talimat, müşteri verisi, 12 haftalık yazışma ve ödemeyle "gönder, neden, metin" üretir | Talimatın sistem mesajı türü silinmiş; hata olursa devam eder |
| 13 | F5 Gönderilsin mi | Yapay zekâ "gönderme" dediyse doğrudan kayda geçer | |
| 14 | G4 WhatsApp gönder | Merkezi hattan plasiyerin numarasına: cari kodu ve unvan, metin, imza | 0–2 sn gecikme, hat içi bekleme yok |
| 15 | H1 Kayıt | Her cari için bir satır: hafta, cari, hat, metin, yazan, durum, neden | |
| 16 | Elle çalıştırma, "Clear a data table" | Editörde "Execute workflow" basılınca kayıt tablosunu tamamen siler | |

## Bilinen sorunlar ve istisnalar

| # | Bulgu | Etkisi |
| --- | --- | --- |
| 1 | Mesaj plasiyere gitse de müşteri numarası olan carilerde durum "gönderildi" yazılıyor | Canlıya geçince akış bu müşterileri o hafta atlar; geçmişi okuyan her adım müşterinin bu mesajları aldığını sanır |
| 2 | Elle çalıştırma kayıt tablosunu siliyor | Bir deneme tıklamasıyla gönderim geçmişi ve müşteri cevapları gider |
| 3 | PDF dalı ana işle aynı çalışmada, hata koruması yok | 04.12.2026'da PDF gönderimindeki hata o günün bütün mesajlarını durdurdu |
| 4 | Yapay zekâ modeli belirsiz ve ücretsiz; talimat sistem mesajı olarak gitmiyor | Kurallara zayıf uyum; müşteri adı, bakiye ve yazışma yurt dışındaki bilinmeyen bir sağlayıcıya gidiyor (KVKK) |
| 5 | Yapay zekâ metninde yalnız "tutar bir kez, rakam yok" denetleniyor | Yasak kelime, bağlantı ya da yanlış tonla yazılan metin olduğu gibi gider |
| 6 | Hat içi bekleme kaldırılmış, gecikme 0–2 sn | 05.12.2026'da 482 mesaj tek hattan bu hızla gitti; müşteriye açılınca hat yasaklanabilir |
| 7 | Her gün 07:30 çalışma, cumartesi dönen hafta | Liste her cumartesi sabah toplu gider; metinlerdeki "yarın tahsilat günüm" ve "iyi akşamlar" yanlış gün ve saatte okunur |
| 8 | Müşteri cevabı toplanmıyor | Ödeme sözü ve itiraz kuralları hiç tetiklenemiyor |
| 9 | Haftalık özet yok | Tahsilat sorumlusu kime ne gittiğini ve neyin gitmediğini görmüyor |
| 10 | Akış dosyaları sürüm kontrolünde değil | 17.11.2026'da açık kalmış eski bir editör sekmesi canlı akışın üzerine yazdı |

## İtiraz bugün nasıl işliyor

Bu bölüm görüşmeyle doldurulacak. Sorular:

1. Müşteri bir bakiyeye itiraz ettiğinde ilk kim duyuyor, nereye yazılıyor?
2. En sık itiraz türleri hangileri? Örnek: fatura bize ait değil, fiyat ya da tutar farkı, iade düşülmemiş, hurda düşülmemiş, ödeme düşülmemiş, mal teslim alınmadı.
3. Her türün çözümünden kim sorumlu: plasiyer, muhasebe, satış yöneticisi?
4. Çözüm Logo'da hangi kayıtla yapılıyor: alacak dekontu, iade faturası, virman, düzeltme fişi?
5. İtiraz sürerken müşteriye hatırlatma tümden mi durmalı, yoksa itiraz edilen tutar dışındaki bakiye için gitmeli mi?
6. İtirazı kim, hangi kanıtla kapatıyor?
7. Bir itirazın kabul edilebilir çözüm süresi kaç gün?
