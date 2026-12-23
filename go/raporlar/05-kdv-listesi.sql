-- KDV listesi
-- Fatura türü ve KDV oranına göre matrah ve KDV toplamı. Proforma faturalar (5, 10) hariçtir.
-- Beyanname yerine geçmez. Tevkifat, istisna ve ek vergi ayrıca kontrol edilmelidir.
DECLARE @BAS DATE = '20260101', @BIT DATE = '20260201';

SELECT CASE WHEN f.TRCODE IN (1, 4, 6, 13, 26) THEN 'Alış' ELSE 'Satış' END AS GRUP,
       CASE f.TRCODE
            WHEN 1 THEN 'Mal alım'
            WHEN 2 THEN 'Perakende satış iade'
            WHEN 3 THEN 'Toptan satış iade'
            WHEN 4 THEN 'Alınan hizmet'
            WHEN 6 THEN 'Alım iade'
            WHEN 7 THEN 'Perakende satış'
            WHEN 8 THEN 'Toptan satış'
            WHEN 9 THEN 'Verilen hizmet'
            WHEN 13 THEN 'Alınan fiyat farkı'
            WHEN 14 THEN 'Verilen fiyat farkı'
            WHEN 26 THEN 'Müstahsil makbuzu'
            ELSE 'Diğer'
       END AS FATURA_TURU,
       s.VAT AS KDV_ORANI,
       COUNT(DISTINCT f.LOGICALREF) AS FATURA_SAYISI,
       SUM(s.VATMATRAH) AS MATRAH,
       SUM(s.VATAMNT) AS KDV
FROM LG_001_01_INVOICE f
JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF
WHERE f.CANCELLED = 0
  AND s.CANCELLED = 0
  AND f.TRCODE NOT IN (5, 10)
  AND s.LINETYPE NOT IN (2, 3, 7)   -- indirim, masraf ve karma koli alt satırları
  AND f.DATE_ >= @BAS AND f.DATE_ < @BIT
GROUP BY f.TRCODE, s.VAT
ORDER BY f.TRCODE, s.VAT;
