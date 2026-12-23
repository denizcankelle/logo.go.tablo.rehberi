-- Banka hesap bakiyeleri
-- SIGN 0 borç (giriş), 1 alacaktır (çıkış). Tutarlar yerel para birimindedir; döviz hesaplarında ayrıca TRNET alanına bakın.
-- TRANSTYPE 1 hesabın kendi hareketidir. Tahsildeki çekler, kesilen çekler ve krediler başka değerlerle durur, burada sayılmaz.
SELECT b.CODE AS BANKA_KODU, b.DEFINITION_ AS BANKA_ADI,
       h.CODE AS HESAP_KODU, h.DEFINITION_ AS HESAP_ADI,
       SUM(CASE WHEN s.SIGN = 0 THEN s.AMOUNT ELSE 0 END) AS GIRIS,
       SUM(CASE WHEN s.SIGN = 1 THEN s.AMOUNT ELSE 0 END) AS CIKIS,
       SUM(CASE WHEN s.SIGN = 0 THEN s.AMOUNT ELSE -s.AMOUNT END) AS BAKIYE
FROM LG_001_01_BNFLINE s
JOIN LG_001_BANKACC h ON h.LOGICALREF = s.BNACCREF
JOIN LG_001_BNCARD b ON b.LOGICALREF = s.BANKREF
WHERE s.CANCELLED = 0
  AND s.TRANSTYPE = 1
GROUP BY b.CODE, b.DEFINITION_, h.CODE, h.DEFINITION_
ORDER BY b.CODE, h.CODE;
