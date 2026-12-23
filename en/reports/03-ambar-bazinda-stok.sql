-- Stock by warehouse
-- Shows the actual stock in the main unit. INVENNO -1 is the total of all warehouses, so it is excluded.
-- In GO 3 and GO Wings, warehouse totals are read from the view whose name starts with LV_.
-- FIRMNR in the L_CAPIWHOUSE condition is your company number.
SELECT i.CODE AS MATERIAL_CODE, i.NAME AS MATERIAL_NAME,
       t.INVENNO AS WAREHOUSE_NO, a.NAME AS WAREHOUSE_NAME,
       SUM(t.ONHAND) AS STOCK
FROM LV_001_01_STINVTOT t
JOIN LG_001_ITEMS i ON i.LOGICALREF = t.STOCKREF
LEFT JOIN L_CAPIWHOUSE a ON a.NR = t.INVENNO AND a.FIRMNR = 1
WHERE t.INVENNO <> -1
GROUP BY i.CODE, i.NAME, t.INVENNO, a.NAME
HAVING SUM(t.ONHAND) <> 0
ORDER BY i.CODE, t.INVENNO;
