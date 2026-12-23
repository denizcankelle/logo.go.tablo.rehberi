-- Trial balance
-- Debit and credit totals of the G/L accounts. TOTTYPE 1 is the local currency total.
-- In GO 3, account totals are read from the view whose name starts with LV_. If you need parent account totals, group by the first three characters of CODE.
WITH T AS (
    SELECT ACCOUNTREF, SUM(DEBIT) AS DEBIT_TOTAL, SUM(CREDIT) AS CREDIT_TOTAL
    FROM LV_001_01_EMUHTOT
    WHERE TOTTYPE = 1
    GROUP BY ACCOUNTREF
)
SELECT h.CODE AS ACCOUNT_CODE, h.DEFINITION_ AS ACCOUNT_NAME,
       t.DEBIT_TOTAL, t.CREDIT_TOTAL,
       CASE WHEN t.DEBIT_TOTAL > t.CREDIT_TOTAL THEN t.DEBIT_TOTAL - t.CREDIT_TOTAL ELSE 0 END AS DEBIT_BALANCE,
       CASE WHEN t.CREDIT_TOTAL > t.DEBIT_TOTAL THEN t.CREDIT_TOTAL - t.DEBIT_TOTAL ELSE 0 END AS CREDIT_BALANCE
FROM T t
JOIN LG_001_EMUHACC h ON h.LOGICALREF = t.ACCOUNTREF
WHERE t.DEBIT_TOTAL <> 0 OR t.CREDIT_TOTAL <> 0
ORDER BY h.CODE;
