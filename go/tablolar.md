# Logo GO: Sık Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Tablo adları nasıl okunur?

| Kalıp | Anlamı | Örnek |
|---|---|---|
| `LG_XXX_XX_TABLO` | Firma ve döneme bağlı hareket tablosu | `LG_001_01_INVOICE` |
| `LG_XXX_TABLO` | Firmaya bağlı kart/tanım tablosu | `LG_001_CLCARD` |
| `LV_XXX_XX_TABLO` | Toplamların okunduğu görünüm (3 serisi) | `LV_001_01_STINVTOT` |
| `LG_TABLO`, `L_TABLO` | Tüm firmalar için ortak tablo | `L_CAPIFIRM` |

`XXX` firma, `XX` dönem numarasıdır.

İncelenen GO 3 ve GO Wings sorgularında stok, cari ve muhasebe toplamları tabloların kendisinden değil `LV_` görünümlerinden okunuyor: `STINVTOT`, `GNTOTST`, `VRNTINVTOT`, `GNTOTCL`, `EMUHTOT`. Bu rehberdeki raporlar da böyle yazıldı.

## Temel tablolar

| Tablo | İçerik | Öne çıkan alanlar |
|---|---|---|
| [`LG_XXX_CLCARD`](../moduller/03-cari.md#lg_xxx_clcard) | Cari hesap kartları | `CODE`, `DEFINITION_`, `TAXNR` |
| [`LG_XXX_XX_CLFLINE`](../moduller/03-cari.md#lg_xxx_xx_clfline) | Cari hesap hareketleri | `CLIENTREF`, `DATE_`, `MODULENR`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_ITEMS`](../moduller/01-malzeme.md#lg_xxx_items) | Malzeme kartları | `CODE`, `NAME`, `CARDTYPE`, `STGRPCODE` |
| [`LG_XXX_XX_STFICHE`](../moduller/01-malzeme.md#lg_xxx_xx_stfiche) | Malzeme fişi ve irsaliye başlıkları | `TRCODE`, `FICHENO`, `DATE_`, `INVOICEREF` |
| [`LG_XXX_XX_STLINE`](../moduller/01-malzeme.md#lg_xxx_xx_stline) | Fatura, irsaliye ve fiş satırları | `STOCKREF`, `INVOICEREF`, `STFICHEREF`, `LINETYPE`, `AMOUNT`, `PRICE`, `LINENET` |
| [`LG_XXX_XX_GNTOTST`](../moduller/01-malzeme.md#lg_xxx_xx_gntotst) | Ambar bazında güncel stok | `STOCKREF`, `INVENNO`, `ONHAND`, `RESERVED` |
| [`LG_XXX_XX_STINVTOT`](../moduller/01-malzeme.md#lg_xxx_xx_stinvtot) | Günlük ambar toplamları | `STOCKREF`, `INVENNO`, `DATE_`, `ONHAND` |
| [`LG_XXX_XX_INVOICE`](../moduller/04-fatura.md#lg_xxx_xx_invoice) | Fatura başlıkları | `TRCODE`, `FICHENO`, `DATE_`, `CLIENTREF`, `NETTOTAL` |
| [`LG_XXX_XX_ORFICHE`](../moduller/05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | Sipariş başlıkları | `TRCODE`, `FICHENO`, `DATE_`, `CLIENTREF`, `STATUS` |
| [`LG_XXX_XX_ORFLINE`](../moduller/05-siparis-ve-talep.md#lg_xxx_xx_orfline) | Sipariş satırları | `ORDFICHEREF`, `STOCKREF`, `AMOUNT`, `SHIPPEDAMOUNT` |
| [`LG_XXX_XX_CSCARD`](../moduller/08-cek-ve-senet.md#lg_xxx_xx_cscard) | Çek ve senetler | `DOC`, `CURRSTAT`, `DUEDATE`, `AMOUNT` |
| [`LG_XXX_XX_KSLINES`](../moduller/09-kasa.md#lg_xxx_xx_kslines) | Kasa işlemleri | `CARDREF`, `DATE_`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_XX_BNFLINE`](../moduller/10-banka.md#lg_xxx_xx_bnfline) | Banka hareketleri | `BNACCREF`, `DATE_`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_XX_PAYTRANS`](../moduller/11-odeme.md#lg_xxx_xx_paytrans) | Ödeme/tahsilat ve borç kapama | `CARDREF`, `DATE_`, `TOTAL`, `PAID` |
| [`LG_XXX_EMUHACC`](../moduller/13-muhasebe.md#lg_xxx_emuhacc) | Muhasebe hesap planı | `CODE`, `DEFINITION_` |
| [`LG_XXX_XX_EMFLINE`](../moduller/13-muhasebe.md#lg_xxx_xx_emfline) | Muhasebe fişi satırları | `ACCOUNTREF`, `ACCFICHEREF`, `DATE_`, `DEBIT`, `CREDIT` |

Sonunda `*` olan tablolar GO kaynağında görülmedi, Tiger rehberinden alındı. `‡` olanlar yalnızca GO ve Tiger için ortak yazılmış sorgularda görüldü.

## Yardımcı tablolar

| Tablo | İçerik | Öne çıkan alanlar |
|---|---|---|
| [`LG_SLSMAN`](../moduller/06-satis-ve-fiyat.md#lg_slsman) | Satış elemanları (firmalar ortak) | `FIRMNR`, `CODE`, `DEFINITION_` |
| [`LG_XXX_SLSCLREL`](../moduller/06-satis-ve-fiyat.md#lg_xxx_slsclrel) | Satış elemanı ve cari bağlantıları | `SALESMANREF`, `CLIENTREF` |
| [`LG_XXX_INVDEF`](../moduller/01-malzeme.md#lg_xxx_invdef) | Malzemenin ambar bazında stok seviyeleri | `ITEMREF`, `INVENNO`, `MINLEVEL`, `SAFELEVEL`, `MAXLEVEL` |
| [`LG_XXX_PRCLIST`](../moduller/06-satis-ve-fiyat.md#lg_xxx_prclist) | Alış ve satış fiyatları | `CARDREF`, `PTYPE`, `PRICE`, `BEGDATE`, `ENDDATE` |
| [`LG_XXX_SHIPINFO`](../moduller/03-cari.md#lg_xxx_shipinfo) | Sevkiyat adresleri | `CLIENTREF`, `CODE`, `ADDR1`, `CITY` |
| [`LG_XXX_PROJECT`](../moduller/19-proje.md#lg_xxx_project) | Projeler | `CODE`, `NAME` |
| [`LG_XXX_VARIANT`](../moduller/02-birim-ve-varyant.md#lg_xxx_variant) | Malzeme varyantları ‡ | `ITEMREF`, `CODE`, `NAME` |
| [`LG_XXX_SUPPASGN`](../moduller/24-tedarikci-degerlendirme.md#lg_xxx_suppasgn) | Malzemenin tedarikçileri ‡ | `ITEMREF`, `CLIENTREF`, `PRIORITY` |
| [`LG_XXX_XX_EINVOICEDET`](../moduller/17-e-belge.md#lg_xxx_xx_einvoicedet) | e-Fatura ayrıntıları * | `INVOICEREF` |
| [`LG_XXX_XX_EARCHIVEDET`](../moduller/17-e-belge.md#lg_xxx_xx_earchivedet) | e-Arşiv ayrıntıları | `INVOICEREF` |
| [`LG_XXX_XX_APPROVAL`](../moduller/20-is-akisi.md#lg_xxx_xx_approval) | Onay kayıtları * | `LOGICALREF` |
| [`LG_XXX_XX_HISTORY`](../moduller/22-dokuman-ve-rapor.md#lg_xxx_xx_history) | Kayıt değişiklik geçmişi (dönem bazında) | `DATAREF`, `TABLEID`, `MODIFTXT` |
| [`L_CAPIPERIOD`](../moduller/23-sistem.md#l_capiperiod) | Firma dönemleri | `FIRMNR`, `NR`, `BEGDATE`, `ENDDATE` |
| [`L_CAPIUSER`](../moduller/23-sistem.md#l_capiuser) | Kullanıcılar | `NR`, `NAME` |
| [`L_DAILYEXCHANGES`](../moduller/21-genel-tanimlar.md#l_dailyexchanges) | Günlük döviz kurları ‡ | `DATE_`, `CRTYPE`, `RATES1` |

## Toplam görünümleri

| Görünüm | Ne için | Öne çıkan alanlar |
|---|---|---|
| [`LV_XXX_XX_GNTOTST`](../moduller/25-lv-gorunumleri.md#lv_xxx_xx_gntotst) | Güncel ambar stoku | `STOCKREF`, `INVENNO`, `ONHAND` |
| [`LV_XXX_XX_STINVTOT`](../moduller/25-lv-gorunumleri.md#lv_xxx_xx_stinvtot) | Tarih bazında ambar stoku | `STOCKREF`, `INVENNO`, `DATE_`, `ONHAND` |
| [`LV_XXX_XX_VRNTINVTOT`](../moduller/25-lv-gorunumleri.md#lv_xxx_xx_vrntinvtot) | Tarih bazında varyant stoku | `VARIANTREF`, `INVENNO`, `ONHAND` |
| [`LV_XXX_XX_GNTOTCL`](../moduller/25-lv-gorunumleri.md#lv_xxx_xx_gntotcl) | Cari bakiyesi | `CARDREF`, `TOTTYP`, `DEBIT`, `CREDIT` |
| [`LV_XXX_XX_CLTOTFIL`](../moduller/25-lv-gorunumleri.md#lv_xxx_xx_cltotfil) | Aylık cari toplamları | `CARDREF`, `MONTH_`, `DEBIT`, `CREDIT` |
| [`LV_XXX_XX_EMUHTOT`](../moduller/25-lv-gorunumleri.md#lv_xxx_xx_emuhtot) | Mizan | `ACCOUNTREF`, `TOTTYPE`, `MONTH_`, `DEBIT`, `CREDIT` |
| [`LV_XXX_XX_STINVENS`](../moduller/25-lv-gorunumleri.md#lv_xxx_xx_stinvens) | Aylık alış ve satış toplamları | `STOCKREF`, `MONTH_`, `SALES_AMOUNT`, `PURCHASES_AMOUNT` |
| [`LV_XXX_XX_SRVTOT`](../moduller/25-lv-gorunumleri.md#lv_xxx_xx_srvtot) | Aylık hizmet toplamları | `CARDREF`, `MONTH_`, `TOTALS_AMOUNT` |

Bütün görünümler: [LV görünümleri](../moduller/25-lv-gorunumleri.md)

## Fatura türleri (`INVOICE.TRCODE`)

| Kod | Fatura |
|---|---|
| 1 | Mal alım |
| 2 | Perakende satış iade |
| 3 | Toptan satış iade |
| 4 | Alınan hizmet |
| 5 | Alınan proforma |
| 6 | Alım iade |
| 7 | Perakende satış |
| 8 | Toptan satış |
| 9 | Verilen hizmet |
| 10 | Verilen proforma |
| 13 | Alınan fiyat farkı |
| 14 | Verilen fiyat farkı |
| 26 | Müstahsil makbuzu |

## Malzeme fişi türleri (`STFICHE.TRCODE`, `STLINE.TRCODE`)

| Kod | Fiş |
|---|---|
| 1 | Mal alım irsaliyesi |
| 2 | Perakende satış iade irsaliyesi |
| 3 | Toptan satış iade irsaliyesi |
| 4 | Konsinye çıkış iade irsaliyesi |
| 5 | Konsinye giriş irsaliyesi |
| 6 | Alım iade irsaliyesi |
| 7 | Perakende satış irsaliyesi |
| 8 | Toptan satış irsaliyesi |
| 9 | Konsinye çıkış irsaliyesi |
| 10 | Konsinye giriş iade irsaliyesi |
| 11 | Fire fişi |
| 12 | Sarf fişi |
| 13 | Üretimden giriş fişi |
| 14 | Devir fişi |
| 25 | Ambar fişi |
| 26 | Müstahsil irsaliyesi |
| 50 | Sayım fazlası fişi |
| 51 | Sayım eksiği fişi |

Üretim GO 3 ve GO Wings ana paketinde yer almaz; 13 kodu Tiger ile ortak listeden gelir.

## Satır türleri (`STLINE.LINETYPE`)

| Kod | Satır |
|---|---|
| 0 | Malzeme |
| 1 | Promosyon |
| 2 | İndirim |
| 3 | Masraf |
| 4 | Hizmet |
| 5 | Depozito |
| 6 | Karma koli |
| 7 | Karma koli satırı |
| 8 | Sabit kıymet |
| 9 | Ek malzeme |
| 10 | Malzeme sınıfı |
| 11 | Fason |

## Çek ve senet (`CSCARD`)

`DOC`: 1 müşteri çeki, 2 müşteri senedi, 3 kendi çekimiz, 4 borç senedimiz.

| `CURRSTAT` | Durum |
|---|---|
| 1 | Portföyde |
| 2 | Ciro edildi |
| 3 | Teminata verildi |
| 4 | Tahsile verildi |
| 5 | Protestolu tahsile verildi |
| 6 | İade edildi |
| 7 | Protesto edildi |
| 8 | Tahsil edildi |
| 9 | Kendi çekimiz |
| 10 | Borç senedimiz |
| 11 | Karşılığı yok |
| 12 | Tahsil edilemiyor |

## Sipariş (`ORFICHE`)

`TRCODE`: 1 alınan (satış) siparişi, 2 verilen (satınalma) siparişi. `STATUS`: 1 öneri, 2 sevk edilemez, 4 sevk edilebilir.

## Fiyat kartı (`PRCLIST`)

`PTYPE`: 1 alış fiyatı, 2 satış fiyatı.

## Muhasebe fişi türleri (`EMFICHE.TRCODE`)

`TRCODE`: 1 açılış, 2 tahsil, 3 tediye, 4 mahsup, 5 özel, 6 kur farkı, 7 kapanış. GO 3 kılavuzu bunlara enflasyon muhasebesi ve UFRS düzeltme fişlerini ekler.

## Borç ve alacak

Cari, kasa ve banka hareketlerinde `SIGN` alanı 0 ise borç, 1 ise alacaktır.
