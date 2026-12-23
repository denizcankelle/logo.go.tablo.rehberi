-- Monthly sales
-- Net sales excluding VAT: returns (2, 3) are deducted from retail (7), wholesale (8) and service (9) invoices.
-- Amounts are summed from the net amount of the invoice lines (LINENET). Discount lines are not counted separately; their amounts are already deducted from LINENET.
DECLARE @START_DATE DATE = '20260101', @END_DATE DATE = '20270101';

SELECT YEAR(f.DATE_) AS SALES_YEAR, MONTH(f.DATE_) AS SALES_MONTH,
       COUNT(DISTINCT CASE WHEN f.TRCODE IN (7, 8, 9) THEN f.LOGICALREF END) AS INVOICE_COUNT,
       SUM(CASE WHEN f.TRCODE IN (7, 8, 9) THEN s.LINENET ELSE 0 END) AS SALES,
       SUM(CASE WHEN f.TRCODE IN (2, 3) THEN s.LINENET ELSE 0 END) AS RETURN_AMOUNT,
       SUM(CASE WHEN f.TRCODE IN (7, 8, 9) THEN s.LINENET ELSE -s.LINENET END) AS NET_SALES
FROM LG_001_01_INVOICE f
JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF
WHERE f.TRCODE IN (2, 3, 7, 8, 9)
  AND f.CANCELLED = 0
  AND s.CANCELLED = 0
  AND s.LINETYPE NOT IN (2, 3, 7)   -- discount, expense and mixed package sublines
  AND f.DATE_ >= @START_DATE AND f.DATE_ < @END_DATE
GROUP BY YEAR(f.DATE_), MONTH(f.DATE_)
ORDER BY SALES_YEAR, SALES_MONTH;
