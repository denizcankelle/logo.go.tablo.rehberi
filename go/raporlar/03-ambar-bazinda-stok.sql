-- Ambar bazında stok
-- Fiili stoku ana birim cinsinden gösterir. INVENNO -1 bütün ambarların toplamıdır, bu yüzden hariç tutulur.
-- GO 3 ve GO Wings'te ambar toplamları LV_ ile başlayan görünümden okunur.
-- L_CAPIWHOUSE koşulundaki FIRMNR firma numaranızdır.
SELECT i.CODE AS MALZEME_KODU, i.NAME AS MALZEME_ADI,
       t.INVENNO AS AMBAR_NO, a.NAME AS AMBAR_ADI,
       SUM(t.ONHAND) AS STOK
FROM LV_001_01_STINVTOT t
JOIN LG_001_ITEMS i ON i.LOGICALREF = t.STOCKREF
LEFT JOIN L_CAPIWHOUSE a ON a.NR = t.INVENNO AND a.FIRMNR = 1
WHERE t.INVENNO <> -1
GROUP BY i.CODE, i.NAME, t.INVENNO, a.NAME
HAVING SUM(t.ONHAND) <> 0
ORDER BY i.CODE, t.INVENNO;
