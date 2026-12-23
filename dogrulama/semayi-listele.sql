-- GO tablo yapısını listeler (yalnızca okuma).
-- Toplam görünümleri (LV_) de listeye girer.
-- Tablo, alan ve tip adlarını okur; cari, fatura gibi kayıtların içeriğini OKUMAZ.
-- Firma ve dönem numaranızı yazın, GO veritabanında çalıştırın, sonucu başlıklarıyla CSV olarak kaydedin.
DECLARE @FIRMA VARCHAR(3) = '001', @DONEM VARCHAR(2) = '01';

SELECT t.name AS TABLO,
       c.name AS ALAN,
       y.name AS TIP,
       c.max_length AS UZUNLUK,
       c.column_id AS SIRA
FROM sys.objects t
JOIN sys.columns c ON c.object_id = t.object_id
JOIN sys.types y ON y.user_type_id = c.user_type_id
WHERE t.type IN ('U', 'V')
  AND (t.name LIKE 'LG[_]' + @FIRMA + '[_]' + @DONEM + '[_]%'
   OR t.name LIKE 'LV[_]' + @FIRMA + '[_]' + @DONEM + '[_]%'
   OR (t.name LIKE 'LG[_]' + @FIRMA + '[_]%'
       AND t.name NOT LIKE 'LG[_]' + @FIRMA + '[_][0-9][0-9][_]%')
   OR (t.name LIKE 'LG[_]%' AND t.name NOT LIKE 'LG[_][0-9][0-9][0-9][_]%' AND t.name NOT LIKE 'LG[_]NET[_]%')
   OR t.name LIKE 'L[_]%')
ORDER BY t.name, c.column_id;
