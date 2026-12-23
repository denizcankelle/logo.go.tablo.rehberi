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
| [`LG_XXX_XX_EMFLINE`](../moduller/13-muhasebe.md#lg_xxx_xx_emfline) | Muhasebe fişi satırları * | `ACCOUNTREF`, `ACCFICHEREF`, `DATE_`, `DEBIT`, `CREDIT` |

Sonunda `*` olan tablolar GO kaynağında görülmedi, Tiger rehberinden alındı.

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

## Borç ve alacak

Cari, kasa ve banka hareketlerinde `SIGN` alanı 0 ise borç, 1 ise alacaktır.
