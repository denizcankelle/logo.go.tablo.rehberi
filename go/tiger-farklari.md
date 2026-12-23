# GO ile Tiger Arasındaki Farklar

[← Ana sayfa](../README.md)

Yalnızca açık bir kaynakla doğrulanabilen farklar yazıldı. Paket içerikleri zamanla değişir; satın alma kararı için Logo'nun güncel sayfalarına bakın. Bilgiler Aralık 2026'da kontrol edildi.

## Veritabanı

| Konu | Sonuç | Kaynak |
|---|---|---|
| Ortak yapı | Logo'ya göre GO 3 ve Tiger ailesinden Tiger Wings'e geçişte firma veritabanını güncellemek yetiyor; Wings için ayrı bir tasarım yok | [Logo dokümanı](https://docs.logo.com.tr/x/UgeqBw) |
| Tablo adları | İncelenen GO 3 ve GO Wings sorgularındaki Logo tablolarının tamamı Tiger rehberinde de var | `LG_001_CLCARD`, `LG_001_01_STLINE` ve diğerleri |
| Alanlar | Bir GO 3 veritabanına yazan sorgularda dört tablonun alan listesi görülüyor: `STLINE`, `STFICHE`, `CLFICHE`, `CLFLINE`. Tiger rehberiyle karşılaştırılan 441 alan satırının biri dışında hepsinde tip aynı; fark `STLINE.ABVATSTATUS` (GO 3'te int) | [serkansonmez/LogoSQL](https://github.com/serkansonmez/LogoSQL) |
| Toplamlar | GO 3 ve GO Wings sorguları stok, cari ve muhasebe toplamlarını `LV_` görünümlerinden okuyor | [Sık kullanılan tablolar](tablolar.md) |
| Veritabanı sunucusu | GO 3 ve GO Wings yalnızca MS SQL Server ile çalışır; Tiger 3 Oracle da destekler | [GO Wings](https://www.logo.com.tr/en/urun/logo-go-wings), [Tiger 3](https://www.logo.com.tr/en/urun/logo-tiger-3) |

Aynı tabloda, GO'da olmayan modüllerin alanları da bulunabilir. Örneğin GO 3'ün `STLINE` tablosunda üretim emri ve kalite kontrol alanları vardır. Alanın bulunması, modülün GO'da kullanıldığı anlamına gelmez.

## Kullanıcı sınırı

| Ürün | En çok kullanıcı | Kaynak |
|---|---|---|
| GO 3, GO Wings | 16 | [GO Wings fiyat listesi](https://cdn.logo.com.tr/files/logocomtr//Uploads/Documents/logo-go-wings-fiyat-listesi.pdf), [GO 3 tanıtımı](https://www.muhasebenews.com/?p=116719) |
| Tiger 3, Tiger Wings | 51 | [Tiger 3 fiyat listesi](https://cdn.logo.com.tr/files/logocomtr/Uploads/Documents/logo-tiger-3-fiyat-listesi.pdf) |
| Tiger Wings Enterprise | Sınır yok | [Logo dokümanı](https://docs.logo.com.tr/x/UgeqBw) |

## Modüller

Kaynaklar: ana paket ve seçenekler için yukarıdaki fiyat listeleri, ürün bazında değişiklikler için Logo'nun sürüm notları. Sürüm notlarında her değişikliğin hangi ürünleri kapsadığı yazar.

| Modül | GO 3, GO Wings | Tiger 3, Tiger Wings | Bu rehberde |
|---|---|---|---|
| Malzeme, sipariş, irsaliye, fatura | Var | Var | Var |
| Cari hesap, çek/senet, kasa, banka, kredi kartı | Var | Var | Var |
| Genel muhasebe, duran varlık, enflasyon muhasebesi, ek vergi | Var | Var | Var |
| Talep yönetimi, taksit işlemleri | Var | Talep var; taksit listede ayrıca yazmıyor | Var |
| Seri/lot, stok yeri, varyant, proje, teminat, kampanya, banka kredisi, iş akışı görevleri | Ana paket listesinde ayrıca yazmıyor, sürüm notlarında GO ürünleri de sayılıyor | Var | Var, tabloların çoğu `*` işaretli |
| e-İhracat işlemleri | Ücretli seçenek | Dış ticaret seçeneği (ithalat ve ihracat) | Yalnızca ihracat tabloları |
| e-Fatura, e-Arşiv, e-İrsaliye, e-Defter | Ücretli seçenek | Ücretli seçenek | Var |
| Hızlı üretim | Paket listesinde yok, ilgili sürüm notları GO'yu kapsamıyor | Var | Yok |
| Dağıtım ve paketleme, teklif yönetimi | Seçenekler arasında yok, ilgili sürüm notları GO'yu kapsamıyor | Ücretli seçenek | Yok |
| Konfigürasyon yönetimi, mali konsolidasyon | Seçenekler arasında yok | Ücretli seçenek | Yok |
| İş emri, planlama (MRP), kalite kontrol, bakım | Yok | Sürüm notlarında yalnızca Enterprise ürünleri için | Yok |
| Dahilde işleme izin belgesi | İlgili sürüm notu GO'yu kapsamıyor | Var | Yok |

Kullanılan sürüm notları: [1](https://docs.logo.com.tr/x/5WUFAw), [2](https://docs.logo.com.tr/x/iRAFAw), [3](https://docs.logo.com.tr/x/gBQFAw), [4](https://docs.logo.com.tr/x/7wHABg), [5](https://docs.logo.com.tr/x/fgrGB), [6](https://docs.logo.com.tr/x/AhKqBw), [7](https://docs.logo.com.tr/x/DQHlBw).

## Sürümler

- GO Wings, GO 3'ün web üzerinden de kullanılabilen sürümüdür ([kaynak](https://www.muhasebenews.com/logo-go-wings/)).
- GO Plus, GO 3'ten önceki üründür. Bu rehberde GO Plus'a ait bir sorgu incelenmedi. Logo'nun CRM bağlantı dokümanı GO Plus ve GO 3 için de Tiger'daki gibi firma ve dönem ayrımı gösterir ([kaynak](https://docs.logo.com.tr/download/attachments/22805388/Logo%20CRM%20ERP%20Entegrasyon%20Yap%C4%B1s%C4%B1.pdf?api=v2)).
- Logo ürünlerini 2026'da yeniden adlandırdı. Aralık 2026'da GO Wings'in İngilizce ürün adresinde Logo Edge T-Series sayfası açılıyor ([kaynak](https://www.logo.com.tr/en/product/logo-go-wings)). O sayfadaki modül tablosu GO Wings paketiyle aynı değildir; örneğin üretim, Basic pakette ücretli seçenektir. Bu rehber GO 3 ve GO Wings'i esas alır.
