-- Bank account balances
-- SIGN is 0 for debit (money in) and 1 for credit (money out). Amounts are in local currency; for foreign currency accounts also look at the TRNET field.
-- TRANSTYPE 1 is the account's own transaction. Checks in collection, issued checks and loans have other values and are not counted here.
SELECT b.CODE AS BANK_CODE, b.DEFINITION_ AS BANK_NAME,
       h.CODE AS ACCOUNT_CODE, h.DEFINITION_ AS ACCOUNT_NAME,
       SUM(CASE WHEN s.SIGN = 0 THEN s.AMOUNT ELSE 0 END) AS MONEY_IN,
       SUM(CASE WHEN s.SIGN = 1 THEN s.AMOUNT ELSE 0 END) AS MONEY_OUT,
       SUM(CASE WHEN s.SIGN = 0 THEN s.AMOUNT ELSE -s.AMOUNT END) AS BALANCE
FROM LG_001_01_BNFLINE s
JOIN LG_001_BANKACC h ON h.LOGICALREF = s.BNACCREF
JOIN LG_001_BNCARD b ON b.LOGICALREF = s.BANKREF
WHERE s.CANCELLED = 0
  AND s.TRANSTYPE = 1
GROUP BY b.CODE, b.DEFINITION_, h.CODE, h.DEFINITION_
ORDER BY b.CODE, h.CODE;
