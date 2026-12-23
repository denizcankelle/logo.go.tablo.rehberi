-- Seviye altındaki stoklar
-- Fiili stoku, ambar için tanımlanan asgari veya emniyet seviyesinin altına düşen malzemeler.
-- Seviyeler INVDEF tablosundadır; ambar bazında seviye tanımlanmamışsa malzeme listeye girmez.
WITH STOK AS (
    SELECT STOCKREF, INVENNO, SUM(ONHAND) AS FIILI_STOK
    FROM LV_001_01_STINVTOT
    WHERE INVENNO <> -1
    GROUP BY STOCKREF, INVENNO
)
SELECT m.CODE AS MALZEME_KODU, m.NAME AS MALZEME_ADI, d.INVENNO AS AMBAR,
       COALESCE(s.FIILI_STOK, 0) AS FIILI_STOK,
       d.MINLEVEL AS ASGARI, d.SAFELEVEL AS EMNIYET, d.MAXLEVEL AS AZAMI,
       CASE WHEN COALESCE(s.FIILI_STOK, 0) < d.MINLEVEL THEN 'Asgarinin altında'
            ELSE 'Emniyet seviyesinin altında' END AS DURUM
FROM LG_001_INVDEF d
JOIN LG_001_ITEMS m ON m.LOGICALREF = d.ITEMREF
LEFT JOIN STOK s ON s.STOCKREF = d.ITEMREF AND s.INVENNO = d.INVENNO
WHERE d.INVENNO <> -1
  AND (COALESCE(s.FIILI_STOK, 0) < d.MINLEVEL OR COALESCE(s.FIILI_STOK, 0) < d.SAFELEVEL)
ORDER BY m.CODE, d.INVENNO;
