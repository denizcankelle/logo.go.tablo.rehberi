-- Satış elemanı bazında satış
-- Satış faturalarından (7, 8, 9) satış iadeleri (2, 3) düşülür. Tutarlar KDV hariçtir (NETTOTAL - TOTALVAT).
-- Fatura başlığındaki satış elemanı esas alınır. Tevkifatlı veya ek vergili faturalarda KDV hariç tutarı ayrıca kontrol edin.
-- LG_SLSMAN tablosu firmaların ortak tablosudur, bu yüzden FIRMNR ile süzülür.
DECLARE @BAS DATE = '20260101', @BIT DATE = '20270101';

WITH F AS (
    SELECT SALESMANREF,
           SUM(CASE WHEN TRCODE IN (7, 8, 9) THEN 1 ELSE 0 END) AS FATURA_SAYISI,
           SUM(CASE WHEN TRCODE IN (7, 8, 9) THEN NETTOTAL - TOTALVAT ELSE 0 END) AS SATIS,
           SUM(CASE WHEN TRCODE IN (2, 3) THEN NETTOTAL - TOTALVAT ELSE 0 END) AS IADE
    FROM LG_001_01_INVOICE
    WHERE CANCELLED = 0
      AND TRCODE IN (2, 3, 7, 8, 9)
      AND DATE_ >= @BAS AND DATE_ < @BIT
    GROUP BY SALESMANREF
)
SELECT COALESCE(s.CODE, '-') AS SATIS_ELEMANI_KODU,
       CASE WHEN f.SALESMANREF = 0 THEN 'Satış elemanı seçilmemiş'
            ELSE COALESCE(s.DEFINITION_, 'Tanımı bulunamadı') END AS SATIS_ELEMANI,
       f.FATURA_SAYISI, f.SATIS, f.IADE, f.SATIS - f.IADE AS NET_SATIS
FROM F f
LEFT JOIN LG_SLSMAN s ON s.LOGICALREF = f.SALESMANREF AND s.FIRMNR = 1
ORDER BY NET_SATIS DESC;
