-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- Issues: sales (7, 8) minus sales returns (2, 3) plus consumption (12). The opening slip (14) counts as opening stock. Reads only the tables of the selected period.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 365 AS DAYS
), STOCK_SUMMARY AS (
    SELECT h.STOCKREF AS ITEM,
           SUM(CASE WHEN h.DATE_ < P.PERIOD_START OR h.TRCODE = 14 THEN CASE WHEN h.IOCODE IN (1, 2) THEN 1 ELSE -1 END * h.AMOUNT * COALESCE(h.UINFO2 / NULLIF(h.UINFO1, 0), 1) ELSE 0 END) AS OPENING_QTY,
           SUM(CASE WHEN h.IOCODE IN (1, 2) THEN 1 ELSE -1 END * h.AMOUNT * COALESCE(h.UINFO2 / NULLIF(h.UINFO1, 0), 1)) AS CLOSING_QTY,
           SUM(CASE WHEN h.DATE_ < P.PERIOD_START THEN 0
                    WHEN h.TRCODE IN (7, 8, 12) THEN h.AMOUNT * COALESCE(h.UINFO2 / NULLIF(h.UINFO1, 0), 1)
                    WHEN h.TRCODE IN (2, 3) THEN -h.AMOUNT * COALESCE(h.UINFO2 / NULLIF(h.UINFO1, 0), 1)
                    ELSE 0 END) AS ISSUED_QTY
    FROM LG_001_01_STLINE h
    CROSS JOIN P
    WHERE h.LINETYPE = 0 AND h.CANCELLED = 0 AND h.IOCODE IN (1, 2, 3, 4)
      AND h.DATE_ < DATEADD(day, 1, P.PERIOD_END)
    GROUP BY h.STOCKREF
)
SELECT i.CODE AS ITEM_CODE, i.NAME AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
JOIN LG_001_ITEMS i ON i.LOGICALREF = k.ITEM
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC, ITEM_CODE;
