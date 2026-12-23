# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. İptal kayıtlarını saymak

İptal edilen fişler tabloda kalır. Toplamlarda `CANCELLED = 0` koşulunu hem başlığa hem satıra ekleyin.

## 2. Satır türünü ayırmamak

`STLINE` ve `ORFLINE` içinde malzemenin yanında indirim, masraf, promosyon ve hizmet satırları da vardır. Malzeme raporunda `LINETYPE = 0` yazın. `STOCKREF` hizmet satırında malzeme değil hizmet kartını gösterir.

## 3. Modül numarasını yazmamak

`CLFLINE.SOURCEFREF` ve `PAYTRANS.FICHEREF` her modülde başka bir tabloya bağlanır. `MODULENR` koşulu olmadan yapılan bağlantı, numarası denk gelen ilgisiz kayıtları getirir.

```sql
-- Doğru: yalnızca faturadan gelen cari hareketler
SELECT f.FICHENO, h.AMOUNT
FROM LG_001_01_CLFLINE h
JOIN LG_001_01_INVOICE f ON f.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 4;
```

## 4. Bütün ambarlar kaydını tekrar toplamak

`STINVTOT` ve `GNTOTST` toplamlarında `INVENNO = -1` bütün ambarların toplamıdır. Ambar koşulu yazmadan toplarsanız stok iki katı çıkar.

## 5. Fatura toplamını satırla birleştirip toplamak

Başlığı satırla birleştirince `NETTOTAL` satır sayısı kadar tekrarlanır.

```sql
-- Yanlış: NETTOTAL her satırda tekrar eder
SELECT SUM(f.NETTOTAL)
FROM LG_001_01_INVOICE f
JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF;

-- Doğru
SELECT SUM(NETTOTAL)
FROM LG_001_01_INVOICE
WHERE TRCODE IN (7, 8, 9) AND CANCELLED = 0;
```

## 6. İadeleri düşmemek

İadeler ayrı fatura türüdür ve tutarları artı değerlidir. Net satış için satıştan (`TRCODE` 7, 8, 9) iadeyi (2, 3) çıkarın.

## 7. Birimi hesaba katmamak

`STLINE.AMOUNT` satırda seçilen birimdedir. Ana birime çevirmek için:

```sql
AMOUNT * UINFO2 / NULLIF(UINFO1, 0)
```

## 8. Dönemi unutmak

`LG_001_01_` ile başlayan tablolar yalnızca o dönemi tutar. Yıllar arası raporda her dönemin tablosunu `UNION ALL` ile ekleyin. Devir fişlerini iki kez saymamaya dikkat edin.

## 9. Bitiş tarihini kaçırmak

Bitişi hariç tutan aralık kullanın ve tarihi `'20260131'` biçiminde yazın:

```sql
WHERE DATE_ >= '20260101' AND DATE_ < '20260201'
```

## 10. Toplamları eski tabloda aramak

Eski sorgular toplamları `LG_001_01_STINVTOT` veya `LG_001_01_GNTOTCL` gibi tablolardan okur. GO Plus sürüm notlarına göre bu toplamlar görünümlere taşındı: 2.14'te muhasebe (`EMUHTOT`), 2.19'da stok ve hizmet (`STINVTOT`, `STINVENS`, `VRNTINVTOT`, `VRNTINVENS`, `SRVTOT`, `SRVNUMS`), 2.34'te cari (`GNTOTCL`, `CLTOTFIL`). Eski tablolar silinmez ama artık yazılmaz; bu yüzden sorgu hata vermeden eski ya da boş sonuç döndürebilir. Aynı adın `LV_` ile başlayan görünümünü kullanın:

```sql
SELECT INVENNO, SUM(ONHAND) AS STOK
FROM LV_001_01_STINVTOT
WHERE INVENNO <> -1
GROUP BY INVENNO;
```

## 11. Tiger sorgusunu olduğu gibi çalıştırmak

GO ile Tiger'ın ortak tabloları aynı adları taşır, bu yüzden çoğu sorgu GO'da da çalışır. Üretim, dağıtım, teklif gibi GO'da bulunmayan modüllerin tabloları ise boş olabilir veya hiç bulunmayabilir. Sorguyu taşımadan önce [Tiger farklarına](tiger-farklari.md) bakın.

## 12. Satış elemanını firma süzmeden bağlamak

`LG_SLSMAN` bütün firmaların ortak tablosudur. Listeyi doğrudan okurken `FIRMNR` koşulu yazılmazsa diğer firmaların satış elemanları da gelir:

```sql
SELECT CODE, DEFINITION_
FROM LG_SLSMAN
WHERE FIRMNR = 1;
```

## 13. Rapor görünümlerinin her kurulumda olduğunu varsaymak

`LV_001_01_SALES_INV_TRX` gibi Türkçe sütun adlı görünümler ortak bir kaynakta görüldü, GO'da bulundukları doğrulanmadı. Kullanmadan önce varlığını kontrol edin:

```sql
SELECT name FROM sys.views WHERE name LIKE 'LV[_]001[_]%' ORDER BY name;
```

## 14. Veritabanına doğrudan yazmak

Logo, bir fişi kaydederken toplam ve bağlantı tablolarını da günceller. SQL ile kayıt eklemek veya değiştirmek toplamları bozabilir. Veri yazmak için Logo'nun kendi aktarım araçlarını kullanın, sorgularda yalnızca okuma yetkisi olan bir kullanıcıyla bağlanın.
