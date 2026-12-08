-- Faturalanmamış alım irsaliyeleri (Logo firma 001, dönem 01)
-- Taslak: alan adları Logo Tiger/Go standardına göre, canlı veritabanında doğrulanacak.
-- Kademe: irsaliye tarihinden itibaren 7 gün ve üzeri bekleyen = 'ESKALASYON' [Tahmin, PRD]

SELECT
    F.LOGICALREF                          AS IrsaliyeRef,
    F.FICHENO                             AS IrsaliyeNo,
    CAST(F.DATE_ AS date)                 AS IrsaliyeTarihi,
    C.CODE                                AS TedarikciKodu,
    C.DEFINITION_                         AS Tedarikci,
    I.CODE                                AS MalzemeKodu,
    I.NAME                                AS MalzemeAciklama,
    L.AMOUNT                              AS Miktar,
    U.CODE                                AS Birim,
    L.PRICE                               AS BirimFiyat,
    L.LINENET                             AS SatirTutari,
    F.CAPIBLOCK_CREATEDBY                 AS OlusturanKullaniciNo,
    DATEDIFF(day, F.DATE_, GETDATE())     AS BeklemeGunu,
    CASE WHEN DATEDIFF(day, F.DATE_, GETDATE()) >= 7
         THEN 'ESKALASYON' ELSE 'LISTE' END AS Kademe
FROM LG_001_01_STFICHE F
JOIN LG_001_01_STLINE  L ON L.STFICHEREF = F.LOGICALREF
LEFT JOIN LG_001_CLCARD   C ON C.LOGICALREF = F.CLIENTREF
LEFT JOIN LG_001_ITEMS    I ON I.LOGICALREF = L.STOCKREF
LEFT JOIN LG_001_UNITSETL U ON U.LOGICALREF = L.UOMREF
WHERE F.TRCODE = 1          -- satınalma irsaliyesi
  AND F.BILLED = 0          -- faturalanmamış
  AND F.CANCELLED = 0       -- iptal değil
  AND L.LINETYPE = 0        -- malzeme satırı
  AND L.CANCELLED = 0
ORDER BY C.DEFINITION_, F.DATE_, F.FICHENO, L.LINENO_;
