-- Malzeme bazında kârlılık
-- Faturalanmış perakende (7) ve toptan (8) satışlardan iadeler (2, 3) düşülür.
-- Maliyet, hareketteki birim maliyettir (OUTCOST, iadede RETCOST). Maliyetlendirme çalıştırılmadıysa 0 gelir.
DECLARE @BAS DATE = '20260101', @BIT DATE = '20270101';

WITH S AS (
    SELECT STOCKREF,
           CASE WHEN TRCODE IN (7, 8) THEN 1 ELSE -1 END AS YON,
           AMOUNT * COALESCE(UINFO2 / NULLIF(UINFO1, 0), 1) AS MIKTAR,
           LINENET,
           CASE WHEN TRCODE IN (7, 8) THEN OUTCOST ELSE RETCOST END AS MALIYET
    FROM LG_001_01_STLINE
    WHERE TRCODE IN (2, 3, 7, 8)
      AND LINETYPE = 0
      AND CANCELLED = 0
      AND BILLED = 1
      AND DATE_ >= @BAS AND DATE_ < @BIT
), O AS (
    SELECT STOCKREF,
           SUM(YON * MIKTAR) AS MIKTAR,
           SUM(YON * LINENET) AS NET_SATIS,
           SUM(YON * MIKTAR * COALESCE(MALIYET, 0)) AS MALIYET
    FROM S
    GROUP BY STOCKREF
)
SELECT i.CODE AS MALZEME_KODU, i.NAME AS MALZEME_ADI,
       o.MIKTAR, o.NET_SATIS, o.MALIYET,
       o.NET_SATIS - o.MALIYET AS KAR,
       100.0 * (o.NET_SATIS - o.MALIYET) / NULLIF(o.NET_SATIS, 0) AS KAR_YUZDESI
FROM O o
JOIN LG_001_ITEMS i ON i.LOGICALREF = o.STOCKREF
ORDER BY KAR DESC;
