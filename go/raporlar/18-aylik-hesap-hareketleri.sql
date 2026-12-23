-- Muhasebe hesaplarının aylık hareketi
-- Muhasebe fişi satırlarından hesap ve ay bazında borç, alacak ve net tutar. İptal edilen satırlar girmez.
-- Mizandan farkı, toplam görünümü yerine EMFLINE satırlarını okumasıdır; ikisini karşılaştırarak kontrol yapabilirsiniz.
-- Belirli hesaplar için @HESAP değerine kodun başını yazın ('600' gibi); boş bırakılırsa bütün hesaplar gelir.
DECLARE @BAS DATE = '20260101', @BIT DATE = '20270101', @HESAP VARCHAR(16) = '';

SELECT h.CODE AS HESAP_KODU, h.DEFINITION_ AS HESAP_ADI,
       YEAR(l.DATE_) AS YIL, MONTH(l.DATE_) AS AY,
       SUM(l.DEBIT) AS BORC, SUM(l.CREDIT) AS ALACAK,
       SUM(l.DEBIT - l.CREDIT) AS NET
FROM LG_001_01_EMFLINE l
JOIN LG_001_EMUHACC h ON h.LOGICALREF = l.ACCOUNTREF
WHERE l.CANCELLED = 0
  AND l.DATE_ >= @BAS AND l.DATE_ < @BIT
  AND LEFT(h.CODE, LEN(@HESAP)) = @HESAP
GROUP BY h.CODE, h.DEFINITION_, YEAR(l.DATE_), MONTH(l.DATE_)
ORDER BY h.CODE, YIL, AY;
