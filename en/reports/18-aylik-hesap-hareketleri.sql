-- Monthly G/L account activity
-- Debit, credit and net amount by account and month from the G/L slip lines. Canceled lines are not included.
-- Unlike the trial balance, it reads the EMFLINE lines instead of the totals view; compare the two as a check.
-- For specific accounts, set @ACCOUNT_PREFIX to the start of the code (such as '600'); leave it empty to get all accounts.
DECLARE @START_DATE DATE = '20260101', @END_DATE DATE = '20270101', @ACCOUNT_PREFIX VARCHAR(16) = '';

SELECT h.CODE AS ACCOUNT_CODE, h.DEFINITION_ AS ACCOUNT_NAME,
       YEAR(l.DATE_) AS FISCAL_YEAR, MONTH(l.DATE_) AS FISCAL_MONTH,
       SUM(l.DEBIT) AS DEBIT_TOTAL, SUM(l.CREDIT) AS CREDIT_TOTAL,
       SUM(l.DEBIT - l.CREDIT) AS NET_AMOUNT
FROM LG_001_01_EMFLINE l
JOIN LG_001_EMUHACC h ON h.LOGICALREF = l.ACCOUNTREF
WHERE l.CANCELLED = 0
  AND l.DATE_ >= @START_DATE AND l.DATE_ < @END_DATE
  AND LEFT(h.CODE, LEN(@ACCOUNT_PREFIX)) = @ACCOUNT_PREFIX
GROUP BY h.CODE, h.DEFINITION_, YEAR(l.DATE_), MONTH(l.DATE_)
ORDER BY h.CODE, FISCAL_YEAR, FISCAL_MONTH;
