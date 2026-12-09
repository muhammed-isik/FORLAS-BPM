# 1. Sorun ve hedef

> Durum: taslak, 2026-12-09. **[Karar]** satırları süreç sahibinin onayını, **[Doğrulanacak]** satırları bilgi bekliyor.

## Sorun

Borcu yaşlanan müşteriye düzenli, tutarlı ve kayıtlı bir hatırlatma gitmiyor; müşterinin verdiği ödeme sözü ya da yaptığı itiraz hiçbir yerde izlenmiyor. **[Doğrulanacak]**

## Somut zarar

- Bakiye yaşlandıkça kırmızı (60–179 gün) ve kara (180 gün ve üstü) listeye geçiyor; tahsil edilemezlik ve finansman maliyeti artıyor. Tutarı 03'te ölçülecek.
- Söz ve itirazlar kayıt dışı kaldığı için müşteriye yanlış zamanda baskı yapılabiliyor ya da itiraz çözülmeden aylarca açık kalıyor.
- Hatırlatmanın sıklığı ve dili plasiyere göre değişiyor; müşteri her plasiyerden farklı muamele görüyor. **[Doğrulanacak]**

## Ana ölçüt

Öneri **[Karar]**:

1. Ana ölçüt: 60 gün ve üstü açık bakiye toplamı (kırmızı + kara), TL, her cuma akşamı.
2. Yardımcı ölçütler:
    - Hatırlatma giden müşterilerde 7 gün içinde tahsilat yapılan müşteri oranı, %.
    - Müşteri cevap oranı, %.
    - Açık itiraz sayısı ve ortalama çözüm süresi, gün.
    - Listeler arası geçiş: sarıdan kırmızıya, kırmızıdan karaya geçen müşteri sayısı, haftalık.

## Hedef

**[Karar]** Taban ölçüldükten (03) sonra belirlenecek. Biçim: "Kırmızı + kara bakiye toplamını YYYY-AA-GG'ye kadar tabana göre %X azaltmak".

## Süreç sahibi ve paydaşlar

| Rol | Süreçteki işi |
| --- | --- |
| Süreç sahibi **[Karar]** | Kuralları ve metinleri onaylar, ölçütü izler |
| Tahsilat sorumlusu (satış destek) | Haftalık özeti alır, etiket düzeltmelerini yapar; hattı olmayan plasiyerin müşterisine gönderici olur |
| Plasiyerler (CB. yetki kodları) | Mesaj kendi hattından gider; müşteri cevabını okur, tahsilatı yapar |
| Muhasebe **[Doğrulanacak]** | İtirazda fatura, iade, hurda ve ödeme kayıtlarını düzeltir |
| Otomasyon (n8n) | Liste, gönderim, kayıt, etiketleme ve bildirim akışları |

## Kapsam

### Dahil: fonksiyon haritası

PRD bu on iki fonksiyonun her biri için kural, veri ve kabul kriteri tanımlayacak.

| # | Fonksiyon | Bugünkü durum |
| --- | --- | --- |
| F1 | Alacak listesi ve kademeler (yeşil, sarı, kırmızı, kara) | Canlı akışta var |
| F2 | Gönderim: hat seçimi, gün ve saat, hız, tatil, deneme modu | Canlıda deneme modunda; gün, saat ve hız sorunlu |
| F3 | Mesaj metinleri | Dört sabit metin onaylandı (09.12.2026), akışa yüklenmedi: [uygulama/mesaj-metinleri.md](uygulama/mesaj-metinleri.md) |
| F4 | Cevap toplama: plasiyer hatları, numara eşleştirme | Akış var; plasiyer hatları bağlı değil |
| F5 | Cevap etiketleme (yapay zekâ) | Yok; öneri aşamasında |
| F6 | Gönderim kuralları: ödeme sözü, ödedim, ret, yanlış kişi | Bugün kararı yapay zekâ veriyor |
| F7 | İtiraz yönetimi | Tanımlanmadı; ayrı alt süreç olarak ele alınacak (02) |
| F8 | Bildirimler: plasiyer ve tahsilat sorumlusu | Yok |
| F9 | Düzeltme arayüzü (öneri: Telegram botu) | Yok |
| F10 | Raporlama ve ölçütler | Yok |
| F11 | KVKK: saklama süresi, mesaj istemeyen müşteri, yurt dışı yapay zekâ modeli | Kısmen; 365 gün silme akışı var, durumu doğrulanmadı |
| F12 | Operasyon güvenliği: hata bildirimi, sürüm takibi, deneme ve canlı ayrımı | Yok |

### Hariç

- Alacak Takip Listesi (plasiyere günlük alacak PDF'i): ayrı süreç, bu projede değiştirilmez.
- Müşteriye yapay zekâyla otomatik cevap.
- İndirim, vade uzatma ve taksit kararları.
- Logo'ya kayıt yazma; Logo yalnız okunur.
- Akide grubu carileri.
- CM. yetki kodlu cariler **[Karar]**: canlı akışta listeden çıkarılmış, bilerek mi?
