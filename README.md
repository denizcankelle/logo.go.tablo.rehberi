[English](en/README.md)

# Logo GO Tabloları

Logo GO veritabanındaki tablolar için modüllere ayrılmış Türkçe başvuru kaynağı. GO 3 ve GO Wings esas alındı, GO Plus kullanıcıları da başlangıç noktası olarak yararlanabilir. 398 tablo ve 11.337 alan (tabloların 33 tanesi `LV_` görünümü); tipleri, açıklamaları, ilişkileri ve indeksleriyle burada. Ayrıca 68 bordro tablosunun adı ve ne işe yaradığı da listelenir.

> **Not:** Açıklamaların bir bölümü yapay zekâ yardımıyla hazırlanmıştır. Bu proje Logo Yazılım'ın resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme göre değişebilir; kullanmadan önce kendi veritabanınızda kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/logo.go.tablo.rehberi/)** (telefonda da çalışır)

## İşaretler: önce burayı okuyun

GO'nun açık bir tablo listesi yayımlanmadığı için her tablo ve alanın nereden bilindiği işaretle gösterilir. İşaretler tablo adının açıklamasında ve her alanın açıklamasında bulunur.

| İşaret | Anlamı | Tablo |
|---|---|---|
| yok | GO için yazılmış bir sorguda, GO veritabanına bağlanan bir uygulamada veya GO sürüm notunda görüldü | 81 |
| `‡` | Logo (GO/Tiger ortak) sorgularında görüldü. Hangi programa ait olduğu belli olmayan ya da ikisi için birden yazılmış kaynaklardır; GO kanıtı sayılmaz | 186 |
| `*` | GO kaynağında görülmedi. Modülü GO'da bulunduğu için Tiger rehberinden alındı | 199 |
| `†` | Yalnızca alanlarda kullanılır: GO'da görüldü, ama açıklaması adına bakılarak yazıldı | |

`*` ve `‡` işaretli tabloların GO'da da bulunması beklenir, ama kullanmadan önce kendi veritabanınızda doğrulayın.

## Tiger rehberiyle ilişkisi

Bu rehber, [Logo Tiger Tablo Rehberi](https://github.com/denizcankelle/tiger.tablo.rehberi) temel alınarak hazırlandı. GO ile Tiger tabloları büyük ölçüde ortaktır, ama bu varsayılmadı; açık GO kaynaklarıyla karşılaştırıldı.

- Üretim, planlama, kalite kontrol, bakım, dağıtım, bütçe, leasing ve CRM tabloları alınmadı. Bunları Tiger rehberinde bulabilirsiniz.
- Tiger rehberinde bulunmayan 276 alan eklendi; 266 tanesi GO kaynaklarından.
- Toplamların okunduğu `LV_` görünümleri [ayrı bir bölümde](moduller/25-lv-gorunumleri.md) toplandı.

Ayrıntılar: [GO ile Tiger arasındaki farklar](go/tiger-farklari.md)

## Modüller

| Modül | Tablo sayısı | GO'da görülen | Ortak `‡` | Tiger'dan `*` |
|---|---|---|---|---|
| [Malzeme Yönetimi](moduller/01-malzeme.md) | 24 | 11 | 7 | 6 |
| [Birim, Barkod ve Varyant](moduller/02-birim-ve-varyant.md) | 14 | 6 | 4 | 4 |
| [Cari Hesap](moduller/03-cari.md) | 11 | 7 | 2 | 2 |
| [Fatura](moduller/04-fatura.md) | 7 | 1 | 1 | 5 |
| [Sipariş, Talep ve Teklif](moduller/05-siparis-ve-talep.md) | 8 | 4 | 0 | 4 |
| [Fiyat, Satış Tanımları ve Kampanya](moduller/06-satis-ve-fiyat.md) | 15 | 4 | 6 | 5 |
| [Hizmet](moduller/07-hizmet.md) | 4 | 4 | 0 | 0 |
| [Çek ve Senet](moduller/08-cek-ve-senet.md) | 4 | 3 | 0 | 1 |
| [Kasa](moduller/09-kasa.md) | 5 | 1 | 2 | 2 |
| [Banka ve Kredi](moduller/10-banka.md) | 10 | 5 | 1 | 4 |
| [Ödeme ve Tahsilat](moduller/11-odeme.md) | 8 | 3 | 0 | 5 |
| [Teminat](moduller/12-teminat.md) | 4 | 0 | 0 | 4 |
| [Genel Muhasebe](moduller/13-muhasebe.md) | 24 | 5 | 4 | 15 |
| [Sabit Kıymet](moduller/14-sabit-kiymet.md) | 8 | 0 | 2 | 6 |
| [Maliyet](moduller/15-maliyet.md) | 5 | 0 | 1 | 4 |
| [İhracat](moduller/16-ihracat.md) | 8 | 0 | 0 | 8 |
| [e-Belge](moduller/17-e-belge.md) | 24 | 2 | 0 | 22 |
| [Vergi ve Beyanname](moduller/18-vergi-ve-beyanname.md) | 10 | 0 | 1 | 9 |
| [Proje](moduller/19-proje.md) | 1 | 1 | 0 | 0 |
| [İş Akışı, Onay ve Zamanlanmış Görev](moduller/20-is-akisi.md) | 12 | 0 | 0 | 12 |
| [Genel Tanımlar](moduller/21-genel-tanimlar.md) | 19 | 4 | 7 | 8 |
| [Doküman, Geçmiş ve Rapor Tasarımı](moduller/22-dokuman-ve-rapor.md) | 31 | 4 | 7 | 20 |
| [Sistem ve Yönetim](moduller/23-sistem.md) | 56 | 5 | 8 | 43 |
| [Tedarikçi ve Değerlendirme](moduller/24-tedarikci-degerlendirme.md) | 11 | 0 | 1 | 10 |
| [LV Görünümleri](moduller/25-lv-gorunumleri.md) | 33 | 11 | 22 | 0 |
| [Bordro ve İnsan Kaynakları (Bordro Plus)](moduller/26-bordro.md) | 110 | 0 | 110 | 0 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/logo.go.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: sık kullanılan tablolar ve kodlar](go/tablolar.md)
- [Hazır raporlar](go/raporlar/README.md): 21 rapor; yaşlandırma, stok, ekstre, açık sipariş, mizan, satış elemanı, stok devir hızı, satınalma performansı, KDV kontrolü ve diğerleri
- Nasıl yapılır? [Logo GO mizan sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/logo-go-mizan.html)
- [Tablo ilişki şeması](go/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/logo-go.html))
- [Sık yapılan hatalar](go/sik-yapilan-hatalar.md)
- [GO ile Tiger arasındaki farklar](go/tiger-farklari.md)
- [Kendi veritabanınızla doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Diğer rehberler: [Logo Tiger](https://github.com/denizcankelle/tiger.tablo.rehberi), [Netsis](https://github.com/denizcankelle/netsis.tablo.rehberi), [SAP S/4HANA](https://github.com/denizcankelle/sap.hana.tablo.rehberi)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- Tablo adlarındaki `XXX` firma, `XX` dönem numarasıdır: `LG_XXX_XX_INVOICE` → `LG_001_01_INVOICE`.
- `*`, `‡` ve `†` işaretlerinin anlamı [yukarıda](#işaretler-önce-burayı-okuyun) anlatıldı. `*` işaretli alanların bir bölümünün açıklaması yalnızca adına bakılarak yazılmıştır.
- Tipi `-` olan alanın tipi bilinmiyor.
- `LV_` ile başlayan adlar görünümdür: `LV_XXX_XX_STINVTOT` → `LV_001_01_STINVTOT`. Toplamlar bu görünümlerden okunur.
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
- [serkansonmez/LogoSQL](https://github.com/serkansonmez/LogoSQL), GPL 3.0: bordro tablolarında alan adlarının ve kodların denetimi; metin ya da kod alınmadı
- [Veri Aktarım Tabloları (Kasım 2012)](https://www.sdmyazilim.com.tr/var/uploads/1500538501-aktarimlar.pdf), Logo: 25 bordro tablosunun yalnızca alan adları; açıklamalar burada yazıldı

- [wolcy97/logo-erp-rehberi](https://github.com/wolcy97/logo-erp-rehberi), Apache 2.0 ([lisans metni](lisanslar/Apache-2.0.txt)): `LV_` görünümlerinin sütun adları ve tipleri. Açıklamalar burada yazıldı

GO'da bulunduğunu kontrol etmek için bakılan kaynaklar (kod veya metin alınmadı):

- [serkansonmez/LogoSQL](https://github.com/serkansonmez/LogoSQL), GPL 3.0: GO 3 veritabanına erişen sorgulardaki tablo ve alan adları ile tipleri
- [hulyayildirim/LOGOYAZILIM_RAPORLAR](https://github.com/hulyayildirim/LOGOYAZILIM_RAPORLAR), lisans belirtilmemiş: GO 3 sorgularındaki tablo ve alan adlarının varlığı
- Lisansı belirtilmemiş iki GO Wings depo yönetimi projesi ve bir [GO 3 blogu](https://www.tumblr.com/sonerorhan): yalnızca adların varlığı
- GO veritabanına bağlanan, lisansı belirtilmemiş bir masaüstü ve bir web uygulaması: yalnızca adların varlığı
- [GO Plus sürüm notları](https://www.logohizmetmerkezi.com/indirme-merkezi/logo-go-plus-2-32-0000-versiyonu-kullanima-sunuldu.html): eklenen alanlar ve görünümler
- Logo'nun herkese açık ürün sayfaları, fiyat listeleri, sürüm notları ve GO 3 kullanım kılavuzları: modül kapsamı ([bağlantılar](go/tiger-farklari.md))

`‡` işareti için bakılan ortak kaynaklar (yalnızca adların varlığı):

- [mdrmz/Piksel_STDIO-LOGO-TIGER](https://github.com/mdrmz/Piksel_STDIO-LOGO-TIGER), [dogukankosan/UTSLogoEntegrasyon](https://github.com/dogukankosan/UTSLogoEntegrasyon), [sametzengins/Logo-ERP-Gelistirici-Rehberi](https://github.com/sametzengins/Logo-ERP-Gelistirici-Rehberi), hepsi MIT; [wolcy97/logo-erp-rehberi](https://github.com/wolcy97/logo-erp-rehberi), Apache 2.0
- Lisansı belirtilmemiş 12 Logo entegrasyon projesi ve tablo adlarını listeleyen iki web sayfası

## Katkı

GO veritabanınız varsa en değerli katkı, [doğrulama aracını](dogrulama/README.md) çalıştırıp `*` işaretli tabloların sizde bulunup bulunmadığını bildirmektir. Eksik veya hatalı bir açıklama için [düzeltme formunu](https://github.com/denizcankelle/logo.go.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek müşteri verisi, şifre veya bağlantı bilgisi paylaşmayın.

Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır. Değişikliği [DEGISIKLIKLER.md](DEGISIKLIKLER.md) dosyasına yazın.

## Lisans

[Apache 2.0](LICENSE). Kaynak projelerin bildirimleri [NOTICE](NOTICE) dosyasındadır.

Logo, Logo GO ve Tiger ilgili sahiplerinin markalarıdır. Bu proje Logo Yazılım ile bağlantılı değildir.
