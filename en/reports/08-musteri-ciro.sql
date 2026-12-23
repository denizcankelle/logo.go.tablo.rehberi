-- Revenue by customer and share of total revenue
-- Net sales excluding VAT; returns (2, 3) are deducted. Amounts are summed from the net amount of the invoice lines (LINENET).
DECLARE @START_DATE DATE = '20260101', @END_DATE DATE = '20270101';

WITH C AS (
    SELECT f.CLIENTREF,
           SUM(CASE WHEN f.TRCODE IN (7, 8, 9) THEN s.LINENET ELSE -s.LINENET END) AS REVENUE
    FROM LG_001_01_INVOICE f
    JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF
    WHERE f.TRCODE IN (2, 3, 7, 8, 9)
      AND f.CANCELLED = 0
      AND s.CANCELLED = 0
      AND s.LINETYPE NOT IN (2, 3, 7)   -- discount, expense and mixed package sublines
      AND f.DATE_ >= @START_DATE AND f.DATE_ < @END_DATE
    GROUP BY f.CLIENTREF
)
SELECT k.CODE AS ACCOUNT_CODE, k.DEFINITION_ AS ACCOUNT_TITLE, c.REVENUE,
       100.0 * c.REVENUE / NULLIF(SUM(c.REVENUE) OVER (), 0) AS SHARE_PERCENT
FROM C c
JOIN LG_001_CLCARD k ON k.LOGICALREF = c.CLIENTREF
ORDER BY c.REVENUE DESC;
