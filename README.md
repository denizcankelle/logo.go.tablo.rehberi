# Logo GO Tabloları

Logo GO veritabanındaki tablolar için modüllere ayrılmış Türkçe başvuru kaynağı. GO 3 ve GO Wings esas alındı, GO Plus kullanıcıları da başlangıç noktası olarak yararlanabilir. 200 tablo ve 7.068 alan; tipleri, açıklamaları, ilişkileri ve indeksleriyle burada.

> **Not:** Açıklamaların bir bölümü yapay zekâ yardımıyla hazırlanmıştır. Bu proje Logo Yazılım'ın resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme göre değişebilir; kullanmadan önce kendi veritabanınızda kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/logo.go.tablo.rehberi/)** (telefonda da çalışır)

## Tiger rehberiyle ilişkisi

Bu rehber, [Logo Tiger Tablo Rehberi](https://github.com/denizcankelle/tiger.tablo.rehberi) temel alınarak hazırlandı. GO ile Tiger tabloları büyük ölçüde ortaktır, ama bu varsayılmadı; GO 3 ve GO Wings için yazılmış açık sorgularla karşılaştırıldı.

- GO kaynaklarında görülen 42 tablo işaretsizdir. En çok kullanılan tabloların çoğu bunların arasındadır.
- Kalan 158 tablo, modülü GO'da bulunduğu için Tiger rehberinden alındı ve `*` ile işaretlendi.
- Üretim, planlama, kalite kontrol, bakım, dağıtım, teklif, bütçe ve CRM tabloları alınmadı. Bunları Tiger rehberinde bulabilirsiniz.
- GO 3 veritabanında görülen, Tiger rehberinde bulunmayan 229 alan eklendi.

Ayrıntılar: [GO ile Tiger arasındaki farklar](go/tiger-farklari.md)

## Modüller

| Modül | Tablo sayısı | GO kaynağında görülen |
|---|---|---|
| [Malzeme Yönetimi](moduller/01-malzeme.md) | 20 | 8 |
| [Birim, Barkod ve Varyant](moduller/02-birim-ve-varyant.md) | 11 | 5 |
| [Cari Hesap](moduller/03-cari.md) | 11 | 4 |
| [Fatura](moduller/04-fatura.md) | 7 | 1 |
| [Sipariş ve Talep](moduller/05-siparis-ve-talep.md) | 6 | 2 |
| [Fiyat, Satış Tanımları ve Kampanya](moduller/06-satis-ve-fiyat.md) | 14 | 1 |
| [Hizmet](moduller/07-hizmet.md) | 4 | 2 |
| [Çek ve Senet](moduller/08-cek-ve-senet.md) | 4 | 3 |
| [Kasa](moduller/09-kasa.md) | 4 | 1 |
| [Banka ve Kredi](moduller/10-banka.md) | 10 | 5 |
| [Ödeme ve Tahsilat](moduller/11-odeme.md) | 6 | 1 |
| [Teminat](moduller/12-teminat.md) | 4 | 0 |
| [Genel Muhasebe](moduller/13-muhasebe.md) | 16 | 3 |
| [Sabit Kıymet](moduller/14-sabit-kiymet.md) | 8 | 0 |
| [Maliyet](moduller/15-maliyet.md) | 5 | 0 |
| [İhracat](moduller/16-ihracat.md) | 8 | 0 |
| [e-Belge](moduller/17-e-belge.md) | 10 | 1 |
| [Vergi ve Beyanname](moduller/18-vergi-ve-beyanname.md) | 9 | 0 |
| [Proje](moduller/19-proje.md) | 1 | 0 |
| [İş Akışı](moduller/20-is-akisi.md) | 5 | 0 |
| [Genel Tanımlar](moduller/21-genel-tanimlar.md) | 13 | 2 |
| [Doküman, Ek Alan ve Rapor Tasarımı](moduller/22-dokuman-ve-rapor.md) | 10 | 0 |
| [Sistem ve Yönetim](moduller/23-sistem.md) | 14 | 3 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/logo.go.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: sık kullanılan tablolar ve kodlar](go/tablolar.md)
- [Hazır raporlar](go/raporlar/README.md): yaşlandırma, stok, açık sipariş, mizan, çek portföyü ve diğerleri
- [Tablo ilişki şeması](go/iliski-semasi.md)
- [Sık yapılan hatalar](go/sik-yapilan-hatalar.md)
- [GO ile Tiger arasındaki farklar](go/tiger-farklari.md)
- [Kendi veritabanınızla doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Diğer rehberler: [Logo Tiger](https://github.com/denizcankelle/tiger.tablo.rehberi), [Netsis](https://github.com/denizcankelle/netsis.tablo.rehberi), [SAP S/4HANA](https://github.com/denizcankelle/sap.hana.tablo.rehberi)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

## Okuma notları

- Tablo adlarındaki `XXX` firma, `XX` dönem numarasıdır: `LG_XXX_XX_INVOICE` → `LG_001_01_INVOICE`.
- **İşaretsiz** tablo ve alanlar GO 3 veya GO Wings için yazılmış bir sorguda görüldü.
- Sonunda **`*`** olan tablo ve alanlar GO kaynağında görülmedi, Tiger rehberinden alındı. GO'da da bulunmaları beklenir ama kullanmadan önce doğrulayın. Bir bölümünün açıklaması yalnızca adına bakılarak yazılmıştır.
- Sonunda **`†`** olan alanlar GO kaynağında görüldü, ama açıklaması yalnızca adına bakılarak yazıldı.
- Tipi `-` olan alanın tipi bilinmiyor.
- `LV_` ile başlayan adlar görünümdür. Toplamlar GO 3 ve GO Wings'te bu görünümlerden okunur.
- Metin uzunlukları çoğunlukla eski sürüm dokümanından alındı; yeni sürümlerde daha uzun olabilir.
- RD raporlama dövizi, İD işlem dövizi demektir.
- Adı `REF` ile biten alanlar genellikle başka bir tablonun `LOGICALREF` alanını gösterir.
- Örnek sorgular yalnızca okuma yapar.

### Sistem alanları

Birçok tabloda ortak olan bu alanlar, modül sayfalarında tek satırda listelenir.

| Alan | Açıklama |
|---|---|
| `SITEID` | Veri merkezi numarası |
| `RECSTATUS` | Kayıt durumu |
| `ORGLOGICREF` | Orijinal kaydın referansı |
| `CAPIBLOCK_CREATEDBY` | Kaydı oluşturan kullanıcı |
| `CAPIBLOCK_CREADEDDATE` | Oluşturulma tarihi (alan adı veritabanında da böyle yazılır) |
| `CAPIBLOCK_CREATEDHOUR`, `MIN`, `SEC` | Oluşturulma saati, dakikası, saniyesi |
| `CAPIBLOCK_MODIFIEDBY` | Kaydı son değiştiren kullanıcı |
| `CAPIBLOCK_MODIFIEDDATE` | Son değiştirilme tarihi |
| `CAPIBLOCK_MODIFIEDHOUR`, `MIN`, `SEC` | Son değiştirilme saati, dakikası, saniyesi |

## Kaynaklar

İçerik kaynakları:

- [denizcankelle/tiger.tablo.rehberi](https://github.com/denizcankelle/tiger.tablo.rehberi), Apache 2.0. Tablo, alan ve açıklamaların temeli. Onun kaynakları: [ugurozpinar/Logo](https://github.com/ugurozpinar/Logo), Apache 2.0 ([lisans metni](lisanslar/Apache-2.0.txt)) ve [canberkdoger/logo-tiger-araclar](https://github.com/canberkdoger/logo-tiger-araclar), MIT ([lisans metni](lisanslar/MIT-logo-tiger-araclar.txt))

GO'da bulunduğunu kontrol etmek için bakılan kaynaklar (kod veya metin alınmadı):

- [serkansonmez/LogoSQL](https://github.com/serkansonmez/LogoSQL), GPL 3.0: GO 3 veritabanına erişen sorgulardaki tablo ve alan adları ile tipleri
- [hulyayildirim/LOGOYAZILIM_RAPORLAR](https://github.com/hulyayildirim/LOGOYAZILIM_RAPORLAR), lisans belirtilmemiş: GO 3 sorgularındaki tablo ve alan adlarının varlığı
- Lisansı belirtilmemiş iki GO Wings depo yönetimi projesi ve bir [GO 3 blogu](https://www.tumblr.com/sonerorhan): yalnızca adların varlığı
- Logo'nun herkese açık ürün sayfaları, fiyat listeleri ve sürüm notları: modül kapsamı ([bağlantılar](go/tiger-farklari.md))

## Katkı

GO veritabanınız varsa en değerli katkı, [doğrulama aracını](dogrulama/README.md) çalıştırıp `*` işaretli tabloların sizde bulunup bulunmadığını bildirmektir. Eksik veya hatalı bir açıklama için [düzeltme formunu](https://github.com/denizcankelle/logo.go.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek müşteri verisi, şifre veya bağlantı bilgisi paylaşmayın.

Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır. Değişikliği [DEGISIKLIKLER.md](DEGISIKLIKLER.md) dosyasına yazın.

## Lisans

[Apache 2.0](LICENSE). Kaynak projelerin bildirimleri [NOTICE](NOTICE) dosyasındadır.

Logo, Logo GO ve Tiger ilgili sahiplerinin markalarıdır. Bu proje Logo Yazılım ile bağlantılı değildir.
