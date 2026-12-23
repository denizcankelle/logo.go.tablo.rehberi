-- KDV kontrolü: matrah ve orandan hesaplanan KDV ile kayıtlı KDV'nin farkı
-- Yalnızca farkı TOLERANS değerini aşan satırlar gelir. Sonuç boşsa fark yoktur.
-- Fatura satırları okunur. Tevkifatlı ve KDV istisnalı satırlar da listeye düşebilir; bunlar hata değildir.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 0.05 AS TOLERANS
), VERGI AS (
    SELECT f.FICHENO AS BELGE, f.DATE_ AS TARIH, c.CODE AS CARI, s.VAT AS ORAN, s.VATMATRAH AS MATRAH, s.VATAMNT AS KDV
    FROM LG_001_01_INVOICE f
    JOIN P ON f.DATE_ BETWEEN P.BAS AND P.BIT
    JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF
    LEFT JOIN LG_001_CLCARD c ON c.LOGICALREF = f.CLIENTREF
    WHERE f.CANCELLED = 0 AND s.CANCELLED = 0
      AND f.TRCODE NOT IN (5, 10)
      AND s.LINETYPE NOT IN (2, 3, 7)
)
SELECT v.BELGE AS BELGE_NO, v.TARIH AS BELGE_TARIHI, v.CARI AS CARI_KODU,
       v.ORAN AS KDV_ORANI, v.MATRAH AS MATRAH, v.KDV AS KAYITLI_KDV,
       ROUND(v.MATRAH * v.ORAN / 100, 2) AS HESAPLANAN_KDV,
       ROUND(v.KDV - v.MATRAH * v.ORAN / 100, 2) AS FARK
FROM VERGI v
CROSS JOIN P
WHERE ABS(v.KDV - v.MATRAH * v.ORAN / 100) > P.TOLERANS
ORDER BY BELGE_TARIHI, BELGE_NO;
