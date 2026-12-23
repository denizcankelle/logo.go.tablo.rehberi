-- Sales by salesperson
-- Sales returns (2, 3) are deducted from sales invoices (7, 8, 9). Amounts exclude VAT (NETTOTAL - TOTALVAT).
-- The salesperson on the invoice header is used. Check the amount excluding VAT separately on invoices with VAT withholding or additional tax.
-- LG_SLSMAN is shared by all companies, so it is filtered by FIRMNR.
DECLARE @START_DATE DATE = '20260101', @END_DATE DATE = '20270101';

WITH F AS (
    SELECT SALESMANREF,
           SUM(CASE WHEN TRCODE IN (7, 8, 9) THEN 1 ELSE 0 END) AS INVOICE_COUNT,
           SUM(CASE WHEN TRCODE IN (7, 8, 9) THEN NETTOTAL - TOTALVAT ELSE 0 END) AS SALES,
           SUM(CASE WHEN TRCODE IN (2, 3) THEN NETTOTAL - TOTALVAT ELSE 0 END) AS RETURN_AMOUNT
    FROM LG_001_01_INVOICE
    WHERE CANCELLED = 0
      AND TRCODE IN (2, 3, 7, 8, 9)
      AND DATE_ >= @START_DATE AND DATE_ < @END_DATE
    GROUP BY SALESMANREF
)
SELECT COALESCE(s.CODE, '-') AS SALESPERSON_CODE,
       CASE WHEN f.SALESMANREF = 0 THEN 'No salesperson selected'
            ELSE COALESCE(s.DEFINITION_, 'Definition not found') END AS SALESPERSON,
       f.INVOICE_COUNT, f.SALES, f.RETURN_AMOUNT, f.SALES - f.RETURN_AMOUNT AS NET_SALES
FROM F f
LEFT JOIN LG_SLSMAN s ON s.LOGICALREF = f.SALESMANREF AND s.FIRMNR = 1
ORDER BY NET_SALES DESC;
