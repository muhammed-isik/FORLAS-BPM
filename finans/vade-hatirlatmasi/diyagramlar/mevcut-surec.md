# Mevcut süreç akış diyagramı

Canlı n8n akışı (25.11.2026 yayını) ve çevresindeki elle yapılan işler. Kesikli kutular bugün çalışmayan ya da tanımsız adımlar.

```mermaid
flowchart LR
    logo[(Logo Tiger<br/>cari hareketleri)]
    zaman([Her gün 07:30])
    ayar[Ayarlar<br/>tatil cuması mı?]
    okuma[Okumalar<br/>alacaklar, hatlar,<br/>mesaj geçmişi, ödemeler]
    pdf[Bütün liste PDF'i<br/>sabit numaraya]
    dongu{Bu hafta<br/>gönderildi mi?}
    ai[Yapay zekâ<br/>gönder / gönderme / metin]
    sablon[Sabit şablon<br/>yedek]
    gonder[WhatsApp<br/>merkezi hat<br/>denemede plasiyere]
    kayit[(Vade mesaj kaydı)]
    musteri[Müşteri]
    cevap[Cevap toplama<br/>plasiyer hatları bağlı değil]
    itiraz[İtiraz<br/>kayıt dışı]
    plasiyer[Plasiyer<br/>takip ve tahsilat]
    muhasebe[Muhasebe<br/>ödeme kaydı]

    zaman --> ayar --> okuma
    logo --> okuma
    okuma --> pdf
    okuma --> dongu
    dongu -- evet --> kayit
    dongu -- hayır --> ai
    ai -- gönder --> gonder
    ai -- kurala uymadı --> sablon --> gonder
    ai -- gönderme --> kayit
    gonder --> kayit
    gonder -. canlıda .-> musteri
    musteri -.-> cevap -.-> kayit
    musteri -.-> itiraz
    plasiyer --> musteri
    musteri --> muhasebe --> logo

    classDef yok stroke-dasharray: 5 5
    class cevap,itiraz yok
```
