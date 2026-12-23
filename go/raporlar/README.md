# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Cari yaşlandırma](01-cari-yaslandirma.sql) | Açık alacağın vadeye göre 30/60/90 gün dağılımı |
| [Vadesi geçen alacaklar](02-vadesi-gecen-alacaklar.sql) | Vadesi geçmiş bakiyesi olan cariler |
| [Ambar bazında stok](03-ambar-bazinda-stok.sql) | Her ambardaki fiili stok |
| [Malzeme bazında kârlılık](04-malzeme-karliligi.sql) | Net satış, maliyet ve kâr yüzdesi |
| [KDV listesi](05-kdv-listesi.sql) | Fatura türü ve orana göre matrah ve KDV |
| [Hareketsiz stoklar](06-hareketsiz-stoklar.sql) | Uzun süredir çıkışı olmayan malzemeler |
| [Aylık satış](07-aylik-satis.sql) | Ay bazında satış, iade ve net satış |
| [Müşteri bazında ciro](08-musteri-ciro.sql) | Müşterilerin cirosu ve toplamdaki payı |
| [Cari bakiyeleri](09-cari-bakiyeleri.sql) | Cari hesapların borç, alacak ve bakiyesi |
| [Açık siparişler](10-acik-siparisler.sql) | Sevk edilmeyi bekleyen satış siparişi satırları |
| [En çok satan malzemeler](11-en-cok-satanlar.sql) | İadeler düşülmüş satış miktarı ve tutarı |
| [Mizan](12-mizan.sql) | Muhasebe hesaplarının borç, alacak ve bakiyesi |
| [Portföydeki çekler](13-portfoydeki-cekler.sql) | Eldeki müşteri çek ve senetleri, vade sırasıyla |
| [Banka hesap bakiyeleri](14-banka-bakiyeleri.sql) | Banka hesaplarına giriş, çıkış ve bakiye |
| [Seviye altındaki stoklar](15-seviye-altindaki-stoklar.sql) | Asgari veya emniyet seviyesinin altına düşen malzemeler |
| [Satış elemanı bazında satış](16-satis-elemani-satislari.sql) | Satış elemanlarının fatura sayısı, satışı, iadesi ve net satışı |
| [Cari hesap ekstresi](17-cari-ekstre.sql) | Tek carinin hareketleri, devreden ve yürüyen bakiyesiyle |
| [Muhasebe hesaplarının aylık hareketi](18-aylik-hesap-hareketleri.sql) | Fiş satırlarından hesap ve ay bazında borç ve alacak |
| [Stok devir hızı](19-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](20-satinalma-performansi.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [KDV kontrolü](21-kdv-kontrolu.sql) | Kayıtlı KDV ile orandan hesaplanan KDV arasındaki farklar |

- `001` firma, `01` dönem numarasıdır; kendinize göre değiştirin.
- Tarihleri dosyaların başındaki `DECLARE` satırlarından değiştirin.
- Stok ve muhasebe toplamları `LV_` ile başlayan görünümlerden okunur. Eski sürümde görünüm yoksa `LG_` ile deneyin.
- Raporlardaki bütün tablo ve alanlar GO kaynaklarında görüldü; `*` veya `‡` işaretli alan kullanılmadı.
- Sorgular yalnızca seçtiğiniz dönemi okur. Önceki dönemler, devir fişi yoksa sonuca girmez.
- Sorgular yalnızca okuma yapar.
- Sorgular uydurma örnek veriyle, SQL Server dışında bir veritabanına çevrilerek sınandı. Sonuçları kendi GO raporlarınızla karşılaştırmadan kullanmayın.
