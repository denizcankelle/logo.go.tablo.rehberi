-- VAT list
-- VAT base and VAT total by invoice type and VAT rate. Proforma invoices (5, 10) are excluded.
-- Not a substitute for the VAT return. Check VAT withholding, exemptions and additional tax separately.
DECLARE @START_DATE DATE = '20260101', @END_DATE DATE = '20260201';

SELECT CASE WHEN f.TRCODE IN (1, 4, 6, 13, 26) THEN 'Purchase' ELSE 'Sales' END AS INVOICE_GROUP,
       CASE f.TRCODE
            WHEN 1 THEN 'Purchase'
            WHEN 2 THEN 'Retail sales return'
            WHEN 3 THEN 'Wholesale return'
            WHEN 4 THEN 'Service received'
            WHEN 6 THEN 'Purchase return'
            WHEN 7 THEN 'Retail sales'
            WHEN 8 THEN 'Wholesale'
            WHEN 9 THEN 'Service issued'
            WHEN 13 THEN 'Price difference received'
            WHEN 14 THEN 'Price difference issued'
            WHEN 26 THEN 'Farmer receipt'
            ELSE 'Other'
       END AS INVOICE_TYPE,
       s.VAT AS VAT_RATE,
       COUNT(DISTINCT f.LOGICALREF) AS INVOICE_COUNT,
       SUM(s.VATMATRAH) AS VAT_BASE,
       SUM(s.VATAMNT) AS VAT_AMOUNT
FROM LG_001_01_INVOICE f
JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF
WHERE f.CANCELLED = 0
  AND s.CANCELLED = 0
  AND f.TRCODE NOT IN (5, 10)
  AND s.LINETYPE NOT IN (2, 3, 7)   -- discount, expense and mixed package sublines
  AND f.DATE_ >= @START_DATE AND f.DATE_ < @END_DATE
GROUP BY f.TRCODE, s.VAT
ORDER BY f.TRCODE, s.VAT;
