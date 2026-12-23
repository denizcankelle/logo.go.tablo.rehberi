-- Aylık satış
-- KDV hariç net satış: perakende (7), toptan (8) ve verilen hizmet (9) faturalarından iadeler (2, 3) düşülür.
-- Tutarlar fatura satırlarının net tutarından (LINENET) toplanır. İndirim satırları ayrıca sayılmaz, tutarları LINENET'ten düşülmüştür.
DECLARE @BAS DATE = '20260101', @BIT DATE = '20270101';

SELECT YEAR(f.DATE_) AS YIL, MONTH(f.DATE_) AS AY,
       COUNT(DISTINCT CASE WHEN f.TRCODE IN (7, 8, 9) THEN f.LOGICALREF END) AS FATURA_SAYISI,
       SUM(CASE WHEN f.TRCODE IN (7, 8, 9) THEN s.LINENET ELSE 0 END) AS SATIS,
       SUM(CASE WHEN f.TRCODE IN (2, 3) THEN s.LINENET ELSE 0 END) AS IADE,
       SUM(CASE WHEN f.TRCODE IN (7, 8, 9) THEN s.LINENET ELSE -s.LINENET END) AS NET_SATIS
FROM LG_001_01_INVOICE f
JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF
WHERE f.TRCODE IN (2, 3, 7, 8, 9)
  AND f.CANCELLED = 0
  AND s.CANCELLED = 0
  AND s.LINETYPE NOT IN (2, 3, 7)   -- indirim, masraf ve karma koli alt satırları
  AND f.DATE_ >= @BAS AND f.DATE_ < @BIT
GROUP BY YEAR(f.DATE_), MONTH(f.DATE_)
ORDER BY YIL, AY;
