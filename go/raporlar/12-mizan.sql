-- Mizan
-- Muhasebe hesaplarının borç ve alacak toplamları. TOTTYPE 1 yerel para toplamıdır.
-- GO 3'te hesap toplamları LV_ ile başlayan görünümden okunur. Üst hesap toplamı gerekiyorsa CODE alanının ilk üç hanesine göre gruplayın.
WITH T AS (
    SELECT ACCOUNTREF, SUM(DEBIT) AS BORC, SUM(CREDIT) AS ALACAK
    FROM LV_001_01_EMUHTOT
    WHERE TOTTYPE = 1
    GROUP BY ACCOUNTREF
)
SELECT h.CODE AS HESAP_KODU, h.DEFINITION_ AS HESAP_ADI,
       t.BORC, t.ALACAK,
       CASE WHEN t.BORC > t.ALACAK THEN t.BORC - t.ALACAK ELSE 0 END AS BORC_BAKIYE,
       CASE WHEN t.ALACAK > t.BORC THEN t.ALACAK - t.BORC ELSE 0 END AS ALACAK_BAKIYE
FROM T t
JOIN LG_001_EMUHACC h ON h.LOGICALREF = t.ACCOUNTREF
WHERE t.BORC <> 0 OR t.ALACAK <> 0
ORDER BY h.CODE;
