-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Çıkış: satışlar (7, 8) eksi satış iadeleri (2, 3) artı sarf (12). Devir fişi (14) dönem başına yazılır. Yalnızca seçilen dönemin tabloları okunur.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 365 AS GUN
), STOK_OZET AS (
    SELECT h.STOCKREF AS STOK,
           SUM(CASE WHEN h.DATE_ < P.BAS OR h.TRCODE = 14 THEN CASE WHEN h.IOCODE IN (1, 2) THEN 1 ELSE -1 END * h.AMOUNT * COALESCE(h.UINFO2 / NULLIF(h.UINFO1, 0), 1) ELSE 0 END) AS DONEM_BASI,
           SUM(CASE WHEN h.IOCODE IN (1, 2) THEN 1 ELSE -1 END * h.AMOUNT * COALESCE(h.UINFO2 / NULLIF(h.UINFO1, 0), 1)) AS DONEM_SONU,
           SUM(CASE WHEN h.DATE_ < P.BAS THEN 0
                    WHEN h.TRCODE IN (7, 8, 12) THEN h.AMOUNT * COALESCE(h.UINFO2 / NULLIF(h.UINFO1, 0), 1)
                    WHEN h.TRCODE IN (2, 3) THEN -h.AMOUNT * COALESCE(h.UINFO2 / NULLIF(h.UINFO1, 0), 1)
                    ELSE 0 END) AS CIKIS
    FROM LG_001_01_STLINE h
    CROSS JOIN P
    WHERE h.LINETYPE = 0 AND h.CANCELLED = 0 AND h.IOCODE IN (1, 2, 3, 4)
      AND h.DATE_ < DATEADD(day, 1, P.BIT)
    GROUP BY h.STOCKREF
)
SELECT i.CODE AS STOK_KODU, i.NAME AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
JOIN LG_001_ITEMS i ON i.LOGICALREF = k.STOK
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC, STOK_KODU;
