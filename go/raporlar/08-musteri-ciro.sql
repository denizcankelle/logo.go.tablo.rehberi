-- Müşteri bazında ciro ve toplam cirodaki pay
-- KDV hariç net satış; iadeler (2, 3) düşülür. Tutarlar fatura satırlarının net tutarından (LINENET) toplanır.
DECLARE @BAS DATE = '20260101', @BIT DATE = '20270101';

WITH C AS (
    SELECT f.CLIENTREF,
           SUM(CASE WHEN f.TRCODE IN (7, 8, 9) THEN s.LINENET ELSE -s.LINENET END) AS CIRO
    FROM LG_001_01_INVOICE f
    JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF
    WHERE f.TRCODE IN (2, 3, 7, 8, 9)
      AND f.CANCELLED = 0
      AND s.CANCELLED = 0
      AND s.LINETYPE NOT IN (2, 3, 7)   -- indirim, masraf ve karma koli alt satırları
      AND f.DATE_ >= @BAS AND f.DATE_ < @BIT
    GROUP BY f.CLIENTREF
)
SELECT k.CODE AS CARI_KODU, k.DEFINITION_ AS CARI_UNVANI, c.CIRO,
       100.0 * c.CIRO / NULLIF(SUM(c.CIRO) OVER (), 0) AS PAY_YUZDESI
FROM C c
JOIN LG_001_CLCARD k ON k.LOGICALREF = c.CLIENTREF
ORDER BY c.CIRO DESC;
