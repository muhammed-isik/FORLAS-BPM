# Mesaj metinleri

> Onay: süreç sahibi, 2026-12-09. Önceki bütün metinler ve "metni yapay zekâ yazsın" kararı aynı gün iptal edildi. Canlı akışa henüz yüklenmedi.

Konuşan plasiyerdir, birinci tekil şahısla; hitap sen dilidir. Kademe, borcun en eski açık kaleminin yaşından gelir (FIFO).

Yer tutucular: `{tutar}` güncel bakiye ("18.450,00 TL" biçiminde), `{gun}` en eski açık borcun gün sayısı, `{temsilci}` plasiyerin adı.

## Yeşil (0–29 gün)

```
Merhaba değerli müşterim,
Yarın tahsilat günüm ve bir hedefim var.

Hedefime ulaşmamda desteğini esirgemeyeceğini biliyorum, şimdiden teşekkür ederim.

Güncel bakiyen {tutar}.

İyi akşamlar dilerim.
{temsilci}
FORLAS
```

## Sarı (30–59 gün)

```
Merhaba değerli müşterim,
Yarın tahsilat günüm ve bir hedefim var.

Yarın ne kadarlık bir ödeme yapabileceğini bana yazarsan hedefimi ona göre planlarım.

Güncel bakiyen {tutar}.

İyi akşamlar dilerim.
{temsilci}
FORLAS
```

## Kırmızı (60–179 gün)

```
Merhaba değerli müşterim,
Yarın tahsilat günüm ve bir hedefim var.

Bakiyen {gun} gündür açık. Bu konuda şirkete karşı sorumluluk taşıyorum; yarın yapacağın ödeme bu yükü ikimiz için de hafifletir.

Güncel bakiyen {tutar}.

İyi akşamlar dilerim.
{temsilci}
FORLAS
```

## Kara (180 gün ve üstü)

```
Merhaba değerli müşterim,
Yarın tahsilat günüm ve bir hedefim var.

Bakiyen {gun} gündür açık ve artık kapanması gerekiyor. Konuşmamız gereken bir durum varsa yaz, seni arayayım; yoksa yarın ödemeni bekliyorum.

Güncel bakiyen {tutar}.

İyi akşamlar dilerim.
{temsilci}
FORLAS
```

## Açık sorular

1. İmzada soyadı büyük harf mi kalır (örnek "Ad SOYAD"), yoksa "Ad Soyad" mı yazılır? Canlı akış adı "Ad Soyad" biçimine çeviriyor.
2. "Yarın tahsilat günüm" ve "İyi akşamlar dilerim" yalnız perşembe akşamı gönderimde doğru. Canlı akış her gün 07:30'da çalışıyor; gönderim günü ve saati F2'de karara bağlanacak.
