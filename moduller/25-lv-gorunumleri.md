# LV Görünümleri Modülü

[← Ana sayfa](../README.md) · 33 görünüm

Görünümler tablo değildir; Logo'nun tablolardan hesapladığı hazır sorgulardır ve yalnızca okunur. Sütun adları ve tipleri ortak bir kaynaktan alındığı için çoğu `‡` işaretlidir. Türkçe sütun adlı rapor görünümleri her kurulumda bulunmayabilir.

| Görünüm | Açıklama | Alan |
|---|---|---|
| [`LV_XXX_XX_STINVTOT`](#lv_xxx_xx_stinvtot) | Ambar ve tarih bazında malzeme toplamları. Fiili stok için `ONHAND` toplanır; `INVENNO = -1` bütün ambarların toplamıdır. Eski `LG_XXX_XX_STINVTOT` tablosunun yerini aldı | 45 |
| [`LV_XXX_XX_GNTOTST`](#lv_xxx_xx_gntotst) | Ambar bazında malzemenin güncel toplamları (tarih kırılımı yok). Güncel stok `ONHAND` alanındadır; `INVENNO = -1` bütün ambarların toplamıdır | 43 |
| [`LV_XXX_XX_STINVENS`](#lv_xxx_xx_stinvens) | Malzemenin ambar ve ay bazında satış ve satınalma toplamları. Eski `LG_XXX_XX_STINVENS` tablosunun yerini aldı | 20 |
| [`LV_XXX_XX_VRNTINVTOT`](#lv_xxx_xx_vrntinvtot) | Ambar ve tarih bazında malzeme varyantı toplamları. Eski `LG_XXX_XX_VRNTINVTOT` tablosunun yerini aldı | 45 |
| [`LV_XXX_XX_VRNTINVENS`](#lv_xxx_xx_vrntinvens) | Malzeme varyantının ambar ve ay bazında satış ve satınalma toplamları. Eski `LG_XXX_XX_VRNTINVENS` tablosunun yerini aldı | 20 |
| [`LV_XXX_XX_GNTOTVRNT`](#lv_xxx_xx_gntotvrnt) | Ambar bazında malzeme varyantının güncel toplamları (tarih kırılımı yok) ‡ | 43 |
| [`LV_XXX_XX_GNTOTCL`](#lv_xxx_xx_gntotcl) | Cari hesabın toplam borç ve alacağı. Bakiye `DEBIT - CREDIT` ile bulunur; kendi işlem hacmi için `TOTTYP = 1` satırı okunur. Eski `LG_XXX_XX_GNTOTCL` tablosunun yerini aldı | 7 |
| [`LV_XXX_XX_CLTOTFIL`](#lv_xxx_xx_cltotfil) | Cari hesabın ay bazında borç ve alacak toplamları. Eski `LG_XXX_XX_CLTOTFIL` tablosunun yerini aldı | 9 |
| [`LV_XXX_XX_CLTOTFILV1`](#lv_xxx_xx_cltotfilv1) | Cari hesabın ay, işyeri ve bölüm bazında borç ve alacak toplamları | 10 |
| [`LV_XXX_XX_EMUHTOT`](#lv_xxx_xx_emuhtot) | Muhasebe hesaplarının ay bazında borç ve alacak toplamları; mizan bu görünümden alınır | 17 |
| [`LV_XXX_XX_SRVNUMS`](#lv_xxx_xx_srvnums) | Hizmet kartlarının dönem toplam bilgileri. Eski `LG_XXX_XX_SRVNUMS` tablosunun yerini aldı | 7 |
| [`LV_XXX_XX_SRVTOT`](#lv_xxx_xx_srvtot) | Hizmet kartlarının ay bazında toplamları. Eski `LG_XXX_XX_SRVTOT` tablosunun yerini aldı | 11 |
| [`LV_XXX_XX_CLEKSTRE`](#lv_xxx_xx_clekstre) | Cari hesap ekstresi: hareketler borç ve alacak sütunlarına ayrılmış olarak ‡ | 18 |
| [`LV_XXX_CCARD`](#lv_xxx_ccard) | Cari hesap kartları, Türkçe sütun adlarıyla ‡ | 106 |
| [`LV_XXX_XX_TRDGRP`](#lv_xxx_xx_trdgrp) | Cari hesapların ticari işlem grubuyla birlikte borç, alacak ve bakiyesi ‡ | 25 |
| [`LV_XXX_XX_CLACC_TRX`](#lv_xxx_xx_clacc_trx) | Cari hesap hareketleri; işyeri, vade, satış elemanı ve döviz bilgileri açılmış olarak ‡ | 53 |
| [`LV_XXX_XX_BACC_TRX`](#lv_xxx_xx_bacc_trx) | Banka hesap hareketleri; banka, hesap ve cari bilgileri açılmış olarak ‡ | 46 |
| [`LV_XXX_XX_CSH_TRX`](#lv_xxx_xx_csh_trx) | Kasa hareketleri; kasa, işyeri ve döviz bilgileri açılmış olarak ‡ | 27 |
| [`LV_XXX_XX_CSCARD_TRX`](#lv_xxx_xx_cscard_trx) | Çek ve senet hareketleri; durum, bordro ve vade bilgileri açılmış olarak ‡ | 62 |
| [`LV_XXX_XX_GLACC_TRX`](#lv_xxx_xx_glacc_trx) | Muhasebe fişi satırları; hesap, masraf merkezi ve proje bilgileri açılmış olarak ‡ | 56 |
| [`LV_XXX_XX_GLACCTOT_TRX`](#lv_xxx_xx_glacctot_trx) | Muhasebe hesaplarının işyeri ve ay bazında bakiyeleri ‡ | 10 |
| [`LV_XXX_ITEMS`](#lv_xxx_items) | Malzeme kartı; malzeme sınıfı, birim seti ve birim bilgileriyle birlikte ‡ | 54 |
| [`LV_XXX_XX_ITEMS_TRX`](#lv_xxx_xx_items_trx) | Malzeme hareketleri; ambar, cari, malzeme ve maliyet bilgileri açılmış olarak ‡ | 124 |
| [`LV_XXX_XX_ORDERS_TRX`](#lv_xxx_xx_orders_trx) | Sipariş satırları; bekleyen ve sevk edilen miktarlar, cari ve malzeme bilgileriyle ‡ | 104 |
| [`LV_XXX_XX_SALES_INV_TRX`](#lv_xxx_xx_sales_inv_trx) | Satış faturası satırları; cari, malzeme, satış elemanı ve maliyet bilgileriyle ‡ | 111 |
| [`LV_XXX_XX_PURCHASE_INV_TRX`](#lv_xxx_xx_purchase_inv_trx) | Alış faturası satırları; cari, malzeme ve ithalat bilgileriyle ‡ | 154 |
| [`LV_XXX_ORDER_ITEMS`](#lv_xxx_order_items) | Siparişlerin malzeme satırları; bağlı kart ve fiş alanlarıyla birlikte ‡ | 184 |
| [`LV_XXX_ORDER_SERVICE`](#lv_xxx_order_service) | Siparişlerin hizmet satırları; bağlı kart ve fiş alanlarıyla birlikte ‡ | 148 |
| [`LV_XXX_SALES_ITEMS`](#lv_xxx_sales_items) | Malzeme hareketi satırları; bağlı malzeme, irsaliye, fatura ve cari alanlarıyla birlikte ‡ | 250 |
| [`LV_XXX_SALES_ITEMS_TOTAL`](#lv_xxx_sales_items_total) | Malzeme hareketlerinin malzeme sınıfı, fatura türü ve zaman bazında toplamları ‡ | 47 |
| [`LV_XXX_SALES_SERVICE`](#lv_xxx_sales_service) | Hizmet hareketi satırları; bağlı hizmet kartı, fatura ve cari alanlarıyla birlikte ‡ | 159 |
| [`LV_XXX_SALES_SERVICE_TOTAL`](#lv_xxx_sales_service_total) | Hizmet hareketlerinin hizmet kartı, fatura türü ve zaman bazında toplamları ‡ | 44 |
| [`LV_XXX_XX_MULTIADDTAXLN`](#lv_xxx_xx_multiaddtaxln) | Fiş satırlarına uygulanan birden çok ek verginin tutarları ‡ | 5 |

## LV_XXX_XX_STINVTOT

Ambar ve tarih bazında malzeme toplamları. Fiili stok için `ONHAND` toplanır; `INVENNO = -1` bütün ambarların toplamıdır. Eski `LG_XXX_XX_STINVTOT` tablosunun yerini aldı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `INVENNO` | int |  | Ambar Numarası ( -1 tüm ambarlar) |
| `DATE_` | datetime |  | Tarih (Kümülatif Toplam) |
| `PLNPRODIN` | float |  | Planlama (üretimden girişler) ‡ |
| `PLNPRODOUT` | float |  | Planlama Sarflar/Fireler ‡ |
| `PLNOTHERIN` | float |  | Planlama (diğer girişler) ‡ |
| `PLNOTHEROUT` | float |  | Planlama (diğer çıkışlar) ‡ |
| `PLNWHOUSEIN` | float |  | Planlama (ambardan girişler) ‡ |
| `PLNWHOUSEOUT` | float |  | Planlama (ambardan çıkışlar) ‡ |
| `TEMPIN` | float |  | Konsinye Girişler ‡ |
| `TEMPOUT` | float |  | Konsinye Çıkışlar ‡ |
| `RESERVED` | float |  | Rezerve miktarı ‡ |
| `ACTPORDER` | float |  | Verilen siparişler ‡ |
| `RECEIVED` | float |  | Sevkedilen Alış Siparişleri ‡ |
| `ACTPRODIN` | float |  | Gerçekleşen Üretimden Girişler ‡ |
| `ACTOTHERIN` | float |  | Gerçekleşen Diğer Girişler ‡ |
| `ACTSORDER` | float |  | Alınan Siparişler ‡ |
| `SHIPPED` | float |  | Sevkedilmiş verilen siparişler ‡ |
| `ACTWASTE` | float |  | Gerçekleşen Sarf / Fire ‡ |
| `ACTOTHEROUT` | float |  | Gerçekleşen Diğer Çıkışlar ‡ |
| `TRANSFERRED` | float |  | Açılış tutarı ‡ |
| `AVGVALUE` | float |  | Ortalama Değer ‡ |
| `AVGCURRVAL` | float |  | Ortalama Değer (Raporlama Dövizi) ‡ |
| `PURAMNT` | float |  | Alımlar Miktarı ‡ |
| `PURCASH` | float |  | Alımlar Tutarı ‡ |
| `PURCURR` | float |  | Alımlar Tutarı (RD) ‡ |
| `SALAMNT` | float |  | Satış Miktarı ‡ |
| `SALCASH` | float |  | Satış Tutarı ‡ |
| `SALCURR` | float |  | Satış Tutarı (RD) ‡ |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi ‡ |
| `ONHAND` | float |  | Eldekiler |
| `ACTWHOUSEIN` | float |  | Gerçekleşen Ambar Girişleri ‡ |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen Ambar Çıkışları ‡ |
| `COUNTADD` | float |  | Sayım Fazlası ‡ |
| `COUNTDEC` | float |  | Sayım Eksiği ‡ |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı ‡ |
| `ONVEHICLE` | float |  | Dağıtımda ‡ |
| `VARIANTREF` | int |  | Malzeme varyantı referansı ‡ |
| `INVENCOSTGRP` | int |  | Ambar maliyet grubu ‡ |
| `MEETPLANIN` | int |  | Planlanan karşılama girişi ‡ |
| `PLNRSRVPRODIN` | float |  | Planlanan rezerve üretim girişi ‡ |
| `PLNRSRVPRODOUT` | float |  | Planlanan rezerve üretim çıkışı ‡ |
| `PLNRSRVWHOUSEIN` | float |  | Planlanan rezerve ambar girişi ‡ |
| `PLNRSRVWHOUSEOUT` | float |  | Planlanan rezerve ambar çıkışı ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |


## LV_XXX_XX_GNTOTST

Ambar bazında malzemenin güncel toplamları (tarih kırılımı yok). Güncel stok `ONHAND` alanındadır; `INVENNO = -1` bütün ambarların toplamıdır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `INVENNO` | int |  | Ambar Numarası ( -1 tüm ambarlar) |
| `PLNPRODIN` | float |  | Planlama (üretimden girişler) ‡ |
| `PLNPRODOUT` | float |  | Planlama Sarflar/Fireler ‡ |
| `PLNOTHERIN` | float |  | Planlama (diğer girişler) ‡ |
| `PLNOTHEROUT` | float |  | Planlama (diğer çıkışlar) ‡ |
| `PLNWHOUSEIN` | float |  | Planlama (ambardan girişler) ‡ |
| `PLNWHOUSEOUT` | float |  | Planlama (ambardan çıkışlar) ‡ |
| `TEMPIN` | float |  | Konsinye Girişler ‡ |
| `TEMPOUT` | float |  | Konsinye Çıkışlar ‡ |
| `RESERVED` | float |  | Rezerve miktarı |
| `ACTPORDER` | float |  | Verilen siparişler ‡ |
| `RECEIVED` | float |  | Sevkedilen Alış Siparişleri ‡ |
| `ACTPRODIN` | float |  | Gerçekleşen Üretimden Girişler ‡ |
| `ACTOTHERIN` | float |  | Gerçekleşen Diğer Girişler ‡ |
| `ACTSORDER` | float |  | Alınan Siparişler ‡ |
| `SHIPPED` | float |  | Sevkedilmiş verilen siparişler ‡ |
| `ACTWASTE` | float |  | Gerçekleşen Sarf / Fire ‡ |
| `ACTOTHEROUT` | float |  | Gerçekleşen Diğer Çıkışlar ‡ |
| `TRANSFERRED` | float |  | Açılış tutarı ‡ |
| `AVGVALUE` | float |  | Ortalama Değer ‡ |
| `AVGCURRVAL` | float |  | Ortalama Değer (Raporlama Dövizi) ‡ |
| `PURAMNT` | float |  | Alımlar Miktarı |
| `PURCASH` | float |  | Alımlar Tutarı |
| `PURCURR` | float |  | Alımlar Tutarı (RD) ‡ |
| `SALAMNT` | float |  | Satış Miktarı |
| `SALCASH` | float |  | Satış Tutarı |
| `SALCURR` | float |  | Satış Tutarı (RD) ‡ |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi ‡ |
| `ONHAND` | float |  | Eldekiler |
| `ACTWHOUSEIN` | float |  | Gerçekleşen Ambar Girişleri ‡ |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen Ambar Çıkışları ‡ |
| `COUNTADD` | float |  | Sayım Fazlası ‡ |
| `COUNTDEC` | float |  | Sayım Eksiği ‡ |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı ‡ |
| `ONVEHICLE` | float |  | Dağıtımda ‡ |
| `VARIANTREF` | int |  | Varyant referansı ‡ |
| `PLNRSRVPRODIN` | float |  | Planlanan rezerve (üretimden giriş) ‡ |
| `PLNRSRVPRODOUT` | float |  | Planlanan rezerve (üretime çıkış) ‡ |
| `PLNRSRVWHOUSEIN` | float |  | Planlanan rezerve (ambar girişi) ‡ |
| `PLNRSRVWHOUSEOUT` | float |  | Planlanan rezerve (ambar çıkışı) ‡ |
| `VIRTUALINVEN` | smallint |  | Sanal ambar bilgisi ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |


## LV_XXX_XX_STINVENS

Malzemenin ambar ve ay bazında satış ve satınalma toplamları. Eski `LG_XXX_XX_STINVENS` tablosunun yerini aldı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `STOCKREF` | int |  | Malzemeler referansı ITEMS ‡ |
| `INVENNO` | int |  | Ambar Numarası ‡ |
| `MONTH_` | int |  | Ay ‡ |
| `SALES_AMOUNT` | float |  | Satış Miktarı ‡ |
| `SALES_CASHAMNT` | float |  | Satış Tutarı ‡ |
| `SALES_CURRAMNT` | float |  | Satış Tutarı (RD) ‡ |
| `SALES_VATAMNT` | float |  | Satış KDV tutarı ‡ |
| `SALES_DISCAMNT` | float |  | Satış indirim tutarı ‡ |
| `SALES_RETAMNT` | float |  | Satış iade tutarı ‡ |
| `PURCHASES_AMOUNT` | float |  | Alımlar Miktarı ‡ |
| `PURCHASES_CASHAMNT` | float |  | Alımlar Tutarı ‡ |
| `PURCHASES_CURRAMNT` | float |  | Alımlar Tutarı (RD) ‡ |
| `PURCHASES_VATAMNT` | float |  | Satınalma KDV tutarı ‡ |
| `PURCHASES_DISCAMNT` | float |  | Satınalma indirim tutarı ‡ |
| `PURCHASES_RETAMNT` | float |  | Satınalma iade tutarı ‡ |
| `YEAR_` | int |  | Yıl ‡ |
| `VARIANTREF` | int |  | Malzeme varyantı referansı ‡ |
| `MTRLINC` | int |  | Malzemeyi içerir ‡ |
| `VIRTUALINVEN` | smallint |  | Sanal ambar bilgisi ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |


## LV_XXX_XX_VRNTINVTOT

Ambar ve tarih bazında malzeme varyantı toplamları. Eski `LG_XXX_XX_VRNTINVTOT` tablosunun yerini aldı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `INVENNO` | int |  | Ambar Numarası |
| `DATE_` | datetime |  | Tarih ‡ |
| `PLNPRODIN` | float |  | Planlama (üretimden girişler) ‡ |
| `PLNPRODOUT` | float |  | Planlama Sarflar/Fireler ‡ |
| `PLNOTHERIN` | float |  | Planlama (diğer girişler) ‡ |
| `PLNOTHEROUT` | float |  | Planlama (diğer çıkışlar) ‡ |
| `PLNWHOUSEIN` | float |  | Planlama (ambardan girişler) ‡ |
| `PLNWHOUSEOUT` | float |  | Planlama (ambardan çıkışlar) ‡ |
| `TEMPIN` | float |  | Konsinye Girişler ‡ |
| `TEMPOUT` | float |  | Konsinye Çıkışlar ‡ |
| `RESERVED` | float |  | Rezerve miktarı ‡ |
| `ACTPORDER` | float |  | Verilen siparişler ‡ |
| `RECEIVED` | float |  | Sevkedilen Alış Siparişleri ‡ |
| `ACTPRODIN` | float |  | Gerçekleşen Üretimden Girişler ‡ |
| `ACTOTHERIN` | float |  | Gerçekleşen Diğer Girişler ‡ |
| `ACTSORDER` | float |  | Alınan Siparişler ‡ |
| `SHIPPED` | float |  | Sevkedilmiş verilen siparişler ‡ |
| `ACTWASTE` | float |  | Gerçekleşen Sarf / Fire ‡ |
| `ACTOTHEROUT` | float |  | Gerçekleşen Diğer Çıkışlar ‡ |
| `TRANSFERRED` | float |  | Açılış tutarı ‡ |
| `AVGVALUE` | float |  | Ortalama Değer ‡ |
| `AVGCURRVAL` | float |  | Ortalama Değer (Raporlama Dövizi) ‡ |
| `PURAMNT` | float |  | Alımlar Miktarı ‡ |
| `PURCASH` | float |  | Alımlar Tutarı ‡ |
| `PURCURR` | float |  | Alımlar Tutarı (RD) ‡ |
| `SALAMNT` | float |  | Satış Miktarı ‡ |
| `SALCASH` | float |  | Satış Tutarı ‡ |
| `SALCURR` | float |  | Satış Tutarı (RD) ‡ |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi ‡ |
| `ONHAND` | float |  | Eldekiler |
| `ACTWHOUSEIN` | float |  | Gerçekleşen Ambar Girişleri ‡ |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen Ambar Çıkışları ‡ |
| `COUNTADD` | float |  | Sayım Fazlası ‡ |
| `COUNTDEC` | float |  | Sayım Eksiği ‡ |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı ‡ |
| `ONVEHICLE` | float |  | Dağıtımda ‡ |
| `VARIANTREF` | int |  | Varyant referansı |
| `INVENCOSTGRP` | int |  | Ambar maliyet grubu ‡ |
| `MEETPLANIN` | int |  | Planlanan girişle karşıla ‡ |
| `PLNRSRVPRODIN` | float |  | Planlanan rezerve (üretimden giriş) ‡ |
| `PLNRSRVPRODOUT` | float |  | Planlanan rezerve (üretime çıkış) ‡ |
| `PLNRSRVWHOUSEIN` | float |  | Planlanan rezerve (ambar girişi) ‡ |
| `PLNRSRVWHOUSEOUT` | float |  | Planlanan rezerve (ambar çıkışı) ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |


## LV_XXX_XX_VRNTINVENS

Malzeme varyantının ambar ve ay bazında satış ve satınalma toplamları. Eski `LG_XXX_XX_VRNTINVENS` tablosunun yerini aldı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `STOCKREF` | int |  | Malzeme Kartı Referansı ‡ |
| `INVENNO` | int |  | Ambar Numarası ‡ |
| `MONTH_` | int |  | Ay ‡ |
| `SALES_AMOUNT` | float |  | Satış Miktarı ‡ |
| `SALES_CASHAMNT` | float |  | Satış Tutarı ‡ |
| `SALES_CURRAMNT` | float |  | Satış Tutarı (RD) ‡ |
| `SALES_VATAMNT` | float |  | Satış KDV tutarı ‡ |
| `SALES_DISCAMNT` | float |  | Satış indirim tutarı ‡ |
| `SALES_RETAMNT` | float |  | Satış iade miktarı ‡ |
| `PURCHASES_AMOUNT` | float |  | Alımlar Miktarı ‡ |
| `PURCHASES_CASHAMNT` | float |  | Alımlar Tutarı ‡ |
| `PURCHASES_CURRAMNT` | float |  | Alımlar Tutarı (RD) ‡ |
| `PURCHASES_VATAMNT` | float |  | Alış KDV tutarı ‡ |
| `PURCHASES_DISCAMNT` | float |  | Alış indirim tutarı ‡ |
| `PURCHASES_RETAMNT` | float |  | Alış iade miktarı ‡ |
| `YEAR_` | int |  | Yıl ‡ |
| `VARIANTREF` | int |  | Varyant referansı ‡ |
| `MTRLINC` | int |  | Malzemeyi içerir ‡ |
| `VIRTUALINVEN` | smallint |  | Sanal ambar ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |


## LV_XXX_XX_GNTOTVRNT

Ambar bazında malzeme varyantının güncel toplamları (tarih kırılımı yok) ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `STOCKREF` | int |  | Malzeme Kartı Referansı ‡ |
| `INVENNO` | int |  | Ambar Numarası ‡ |
| `PLNPRODIN` | float |  | Planlama (üretimden girişler) ‡ |
| `PLNPRODOUT` | float |  | Planlama Sarflar/Fireler ‡ |
| `PLNOTHERIN` | float |  | Planlama (diğer girişler) ‡ |
| `PLNOTHEROUT` | float |  | Planlama (diğer çıkışlar) ‡ |
| `PLNWHOUSEIN` | float |  | Planlama (ambardan girişler) ‡ |
| `PLNWHOUSEOUT` | float |  | Planlama (ambardan çıkışlar) ‡ |
| `TEMPIN` | float |  | Konsinye Girişler ‡ |
| `TEMPOUT` | float |  | Konsinye Çıkışlar ‡ |
| `RESERVED` | float |  | Rezerve miktarı ‡ |
| `ACTPORDER` | float |  | Verilen siparişler ‡ |
| `RECEIVED` | float |  | Sevkedilen Alış Siparişleri ‡ |
| `ACTPRODIN` | float |  | Gerçekleşen Üretimden Girişler ‡ |
| `ACTOTHERIN` | float |  | Gerçekleşen Diğer Girişler ‡ |
| `ACTSORDER` | float |  | Alınan Siparişler ‡ |
| `SHIPPED` | float |  | Sevkedilmiş verilen siparişler ‡ |
| `ACTWASTE` | float |  | Gerçekleşen Sarf / Fire ‡ |
| `ACTOTHEROUT` | float |  | Gerçekleşen Diğer Çıkışlar ‡ |
| `TRANSFERRED` | float |  | Açılış tutarı ‡ |
| `AVGVALUE` | float |  | Ortalama Değer ‡ |
| `AVGCURRVAL` | float |  | Ortalama Değer (Raporlama Dövizi) ‡ |
| `PURAMNT` | float |  | Alımlar Miktarı ‡ |
| `PURCASH` | float |  | Alımlar Tutarı ‡ |
| `PURCURR` | float |  | Alımlar Tutarı (RD) ‡ |
| `SALAMNT` | float |  | Satış Miktarı ‡ |
| `SALCASH` | float |  | Satış Tutarı ‡ |
| `SALCURR` | float |  | Satış Tutarı (RD) ‡ |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi ‡ |
| `ONHAND` | float |  | Eldekiler ‡ |
| `ACTWHOUSEIN` | float |  | Gerçekleşen Ambar Girişleri ‡ |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen Ambar Çıkışları ‡ |
| `COUNTADD` | float |  | Sayım Fazlası ‡ |
| `COUNTDEC` | float |  | Sayım Eksiği ‡ |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı ‡ |
| `ONVEHICLE` | float |  | Dağıtımda ‡ |
| `VARIANTREF` | int |  | Varyant referansı ‡ |
| `PLNRSRVPRODIN` | float |  | Planlanan rezerve (üretimden giriş) ‡ |
| `PLNRSRVPRODOUT` | float |  | Planlanan rezerve (üretime çıkış) ‡ |
| `PLNRSRVWHOUSEIN` | float |  | Planlanan rezerve (ambar girişi) ‡ |
| `PLNRSRVWHOUSEOUT` | float |  | Planlanan rezerve (ambar çıkışı) ‡ |
| `VIRTUALINVEN` | smallint |  | Sanal ambar bilgisi ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |


## LV_XXX_XX_GNTOTCL

Cari hesabın toplam borç ve alacağı. Bakiye `DEBIT - CREDIT` ile bulunur; kendi işlem hacmi için `TOTTYP = 1` satırı okunur. Eski `LG_XXX_XX_GNTOTCL` tablosunun yerini aldı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `CARDREF` | int |  | Müşteri Kartı referansı ‡ |
| `TOTTYP` | int |  | Cari Hesap Toplam Türü ‡ |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `BRANCH` | smallint |  | İşyeri ‡ |
| `DEPARTMENT` | smallint |  | Bölüm ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |


## LV_XXX_XX_CLTOTFIL

Cari hesabın ay bazında borç ve alacak toplamları. Eski `LG_XXX_XX_CLTOTFIL` tablosunun yerini aldı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `CARDREF` | int |  | Müşteri Kartı referansı ‡ |
| `TOTTYP` | int |  | Cari Hesap Toplam Türü ‡ |
| `MONTH_` | int |  | Ay ‡ |
| `DEBIT` | float |  | Borç ‡ |
| `CREDIT` | float |  | Alacak ‡ |
| `YEAR_` | smallint |  | Yıl ‡ |
| `BRANCH` | smallint |  | İşyeri numarası ‡ |
| `DEPARTMENT` | smallint |  | Bölüm numarası ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |


## LV_XXX_XX_CLTOTFILV1

Cari hesabın ay, işyeri ve bölüm bazında borç ve alacak toplamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CARDREF` | int |  | Kart referansı ‡ |
| `MONTH_` | int |  | Ay ‡ |
| `YEAR_` | smallint |  | Yıl ‡ |
| `BRANCH` | smallint |  | İşyeri numarası ‡ |
| `DEPARTMENT` | smallint |  | Bölüm numarası ‡ |
| `DEBIT` | float |  | Borç toplamı ‡ |
| `DEBIT_RC` | float |  | Borç toplamı (raporlama dövizi) ‡ |
| `CREDIT` | float |  | Alacak toplamı ‡ |
| `CREDIT_RC` | float |  | Alacak toplamı (raporlama dövizi) ‡ |
| `TRN_CNT_BIG` | bigint |  | Toplama giren hareket sayısı ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |


## LV_XXX_XX_EMUHTOT

Muhasebe hesaplarının ay bazında borç ve alacak toplamları; mizan bu görünümden alınır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `ACCOUNTREF` | int |  | Muhasebe hesabı referansı |
| `TRANCOUNT` | int |  | Hareket sayısı ‡ |
| `TOTTYPE` | int |  | Toplam türü (1: muhasebe tl toplam, 2: muh. dövizli toplam, 3: muh. Birimli toplam, 4: mas.mer. tl toplam, 5: mas.mer. dövizli toplam) |
| `MONTH_` | int |  | Ay ‡ |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `DEBITREM` | int |  | Bakiye borç ‡ |
| `CREDITREM` | int |  | Bakiye alacak ‡ |
| `DEBITINFL` | int |  | Enflasyon Borç Toplamı ‡ |
| `CREDITINFL` | int |  | Enflasyon Alacak Toplamı ‡ |
| `YEAR_` | int |  | Yıl |
| `BRANCH` | smallint |  | İşyeri numarası ‡ |
| `DEPARTMENT` | smallint |  | Bölüm numarası ‡ |
| `DEBITRESRV` | float |  | Rezerve borç toplamı ‡ |
| `CREDITRESRV` | float |  | Rezerve alacak toplamı ‡ |
| `CURRTYP` | int |  | Döviz türü ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |


## LV_XXX_XX_SRVNUMS

Hizmet kartlarının dönem toplam bilgileri. Eski `LG_XXX_XX_SRVNUMS` tablosunun yerini aldı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `CARDREF` | int |  | Hizmet Kartı referansı ‡ |
| `INVENNO` | int |  | Ambar Numarası ‡ |
| `DURATION` | int |  | Süre ‡ |
| `ORDERED` | float |  | Verilen sipariş miktarı ‡ |
| `SHIPPED` | float |  | Sevkedilen Miktar ‡ |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) |  |


## LV_XXX_XX_SRVTOT

Hizmet kartlarının ay bazında toplamları. Eski `LG_XXX_XX_SRVTOT` tablosunun yerini aldı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `CARDREF` | int |  | Hizmet Kartı SRVCARD ‡ |
| `INVENNO` | int |  | Ambar Numarası ‡ |
| `MONTH_` | int |  | Ay ‡ |
| `TOTALS_AMOUNT` | float |  | Alınan / Verilen Hizmet Miktarı ‡ |
| `TOTALS_CASHAMNT` | float |  | Toplam (TRL) ‡ |
| `TOTALS_CURRAMNT` | float |  | Toplam (RD) ‡ |
| `TOTALS_VATAMNT` | int |  | Toplam KDV tutarı ‡ |
| `TOTALS_DISCAMNT` | int |  | Toplam indirim tutarı ‡ |
| `TOTALS_RETAMNT` | int |  | Toplam iade tutarı ‡ |
| `YEAR_` | int |  | Yıl ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) |  |


## LV_XXX_XX_CLEKSTRE

Cari hesap ekstresi: hareketler borç ve alacak sütunlarına ayrılmış olarak ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `CLIENTREF` | int |  | Cari hesap referansı ‡ |
| `SOURCEFREF` | int |  | Kaynak fiş referansı ‡ |
| `DATE_` | datetime |  | Tarih ‡ |
| `TRANNO` | varchar | 17 | İşlem numarası ‡ |
| `TRCODE` | smallint |  | İşlem türü ‡ |
| `LINEEXP` | varchar | 251 | Satır açıklaması ‡ |
| `MODULENR` | smallint |  | Hareketin geldiği modül numarası ‡ |
| `FTIME` | int |  | Fiş saati (kodlanmış sayı) ‡ |
| `AMOUNT` | float |  | Tutar ‡ |
| `CYPHCODE` | varchar | 11 | Yetki kodu ‡ |
| `DEBIT` | float |  | Borç toplamı ‡ |
| `CREDIT` | float |  | Alacak toplamı ‡ |
| `TRCURR` | smallint |  | İşlem dövizi türü ‡ |
| `TRNET` | float |  | İşlem dövizi tutarı ‡ |
| `DOCODE` | varchar | 33 | Belge numarası ‡ |
| `CANCELLED` | smallint |  | İptal durumu (0: geçerli, 1: iptal) ‡ |
| `PAIDINCASH` | smallint |  | Nakit ödendi ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |


## LV_XXX_CCARD

Cari hesap kartları, Türkçe sütun adlarıyla ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `KULLANIM_DURUMU` | varchar | 50 | Kullanım durumu ‡ |
| `KART_TURU` | varchar | 50 | Kart türü ‡ |
| `CARI_HESAP_KODU` | varchar | 17 | Cari hesap kodu ‡ |
| `CARI_HESAP_UNVANI` | varchar | 201 | Cari hesap unvanı ‡ |
| `OZEL_KOD` | varchar | 11 | Özel kod ‡ |
| `YETKI_KODU` | varchar | 11 | Yetki kodu ‡ |
| `ADRES` | varchar | 403 | Adres ‡ |
| `ILCE_KODU` | varchar | 13 | İlçe kodu ‡ |
| `ILCE_ACIKLAMASI` | varchar | 51 | İlçe açıklaması ‡ |
| `SEMT_KODU` | varchar | 13 | Semt kodu ‡ |
| `SEMT_ACIKLAMASI` | varchar | 51 | Semt açıklaması ‡ |
| `IL_KODU` | varchar | 13 | İl kodu ‡ |
| `IL_ACIKLAMASI` | varchar | 21 | İl açıklaması ‡ |
| `ULKE_KODU` | varchar | 13 | Ülke kodu ‡ |
| `ULKE_ACIKLAMASI` | varchar | 41 | Ülke açıklaması ‡ |
| `POSTA_KODU` | varchar | 11 | Posta kodu ‡ |
| `TELEFON_ALAN_KODU_1` | varchar | 9 | Telefon alan kodu 1 ‡ |
| `TELEFON_NUMARASI_1` | varchar | 51 | Telefon numarası 1 ‡ |
| `TELEFON_ALAN_KODU_2` | varchar | 9 | Telefon alan kodu 2 ‡ |
| `TELEFON_NUMARASI_2` | varchar | 51 | Telefon numarası 2 ‡ |
| `FAX_ALAN_KODU` | varchar | 9 | Faks alan kodu ‡ |
| `FAKS_NUMARASI` | varchar | 51 | Faks numarası ‡ |
| `VERGI_NUMARASI` | varchar | 16 | Vergi numarası ‡ |
| `VERGI_DAIRESI` | varchar | 31 | Vergi dairesi ‡ |
| `ILGILI` | varchar | 41 | İlgili kişi ‡ |
| `INDIRIM_YUZDESI` | float |  | İndirim yüzdesi ‡ |
| `E_POSTA` | varchar | 251 | E-posta adresi ‡ |
| `WEB_ADRESI` | varchar | 101 | Web adresi ‡ |
| `E_POSTA_ADRESI_IHTAR` | varchar | 251 | İhtar gönderilecek e-posta adresi ‡ |
| `IHTAR_FAX_NUMARASI` | varchar | 16 | İhtar faks numarası ‡ |
| `ENGELLENMIS` | varchar | 50 | Engellenmiş ‡ |
| `BANKA_SUBE_NUMARASI_1` | varchar | 17 | Banka şube numarası 1 ‡ |
| `BANKA_SUBE_NUMARASI_2` | varchar | 17 | Banka şube numarası 2 ‡ |
| `BANKA_SUBE_NUMARASI_3` | varchar | 17 | Banka şube numarası 3 ‡ |
| `BANKA_SUBE_NUMARASI_4` | varchar | 17 | Banka şube numarası 4 ‡ |
| `BANKA_SUBE_NUMARASI_5` | varchar | 17 | Banka şube numarası 5 ‡ |
| `BANKA_SUBE_NUMARASI_6` | varchar | 17 | Banka şube numarası 6 ‡ |
| `BANKA_SUBE_NUMARASI_7` | varchar | 17 | Banka şube numarası 7 ‡ |
| `BANKA_HESABI_NUMARASI_1` | varchar | 51 | Banka hesabı numarası 1 ‡ |
| `BANKA_HESABI_NUMARASI_2` | varchar | 51 | Banka hesabı numarası 2 ‡ |
| `BANKA_HESABI_NUMARASI_3` | varchar | 51 | Banka hesabı numarası 3 ‡ |
| `BANKA_HESABI_NUMARASI_4` | varchar | 51 | Banka hesabı numarası 4 ‡ |
| `BANKA_HESABI_NUMARASI_5` | varchar | 51 | Banka hesabı numarası 5 ‡ |
| `BANKA_HESABI_NUMARASI_6` | varchar | 51 | Banka hesabı numarası 6 ‡ |
| `BANKA_HESABI_NUMARASI_7` | varchar | 51 | Banka hesabı numarası 7 ‡ |
| `TASIYICI_KODU` | varchar | 13 | Taşıyıcı kodu ‡ |
| `OLUSTURAN` | smallint |  | Oluşturan ‡ |
| `OLUSTURULMA_TARIHI` | datetime |  | Oluşturulma tarihi ‡ |
| `DEGISTIREN` | smallint |  | Değiştiren ‡ |
| `DEGISTIRILME_TARIHI` | datetime |  | Değiştirilme tarihi ‡ |
| `BORC_IZLEME` | varchar | 50 | Borç takibi ‡ |
| `VERGI_DAIRESI_KODU` | varchar | 31 | Vergi dairesi kodu ‡ |
| `SIP_FORMU_GONDERIMI_MAIL` | varchar | 251 | Sipariş formu gönderimi (e-posta) ‡ |
| `SIP_FORMU_GONDERIMI_FAKS` | varchar | 16 | Sipariş formu gönderimi (faks) ‡ |
| `IRS_FORM_GONDERIMI_MAIL` | varchar | 251 | İrsaliye formu gönderimi (e-posta) ‡ |
| `IRS_FORM_GONDERIMI_FAKS` | varchar | 16 | İrsaliye formu gönderimi (faks) ‡ |
| `FATURA_GONDERIMI_MAIL` | varchar | 251 | Fatura gönderimi (e-posta) ‡ |
| `FATURA_GONDERIMI_FAKS` | varchar | 16 | Fatura gönderimi (faks) ‡ |
| `SIPARIS_SIKLIGI_GUN` | smallint |  | Sipariş sıklığı (gün) ‡ |
| `SIPARIS_GUNLERI` | smallint |  | Sipariş günleri ‡ |
| `FATURA_BASIM_SAYISI` | smallint |  | Fatura basım sayısı ‡ |
| `PARCALI_SIPARIS_TESLIMATI` | varchar | 50 | Parçalı sipariş teslimatı ‡ |
| `SATINALMA_ISLEM_KULLANIMI` | varchar | 50 | Satınalma işlem kullanımı ‡ |
| `SATIS_ISLEM_KULLANIMI` | varchar | 50 | Satış işlem kullanımı ‡ |
| `ITHALAT_ISLEM_KULLANIMI` | varchar | 50 | İthalat işlem kullanımı ‡ |
| `IHRACAT_ISLEM_KULLANIMI` | varchar | 50 | İhracat işlem kullanımı ‡ |
| `FINANS_ISLEM_KULLANIMI` | varchar | 50 | Finans işlem kullanımı ‡ |
| `OZEL_KOD_2` | varchar | 11 | Özel kod 2 ‡ |
| `OZEL_KOD_3` | varchar | 11 | Özel kod 3 ‡ |
| `OZEL_KOD_4` | varchar | 11 | Özel kod 4 ‡ |
| `OZEL_KOD_5` | varchar | 11 | Özel kod 5 ‡ |
| `BANKA_HESAP_ADI_1` | varchar | 51 | Banka hesap adı 1 ‡ |
| `BANKA_HESAP_ADI_2` | varchar | 51 | Banka hesap adı 2 ‡ |
| `BANKA_HESAP_ADI_3` | varchar | 51 | Banka hesap adı 3 ‡ |
| `BANKA_HESAP_ADI_4` | varchar | 51 | Banka hesap adı 4 ‡ |
| `BANKA_HESAP_ADI_5` | varchar | 51 | Banka hesap adı 5 ‡ |
| `BANKA_HESAP_ADI_6` | varchar | 51 | Banka hesap adı 6 ‡ |
| `BANKA_HESAP_ADI_7` | varchar | 51 | Banka hesap adı 7 ‡ |
| `BANKA_IBAN_1` | varchar | 51 | Banka IBAN 1 ‡ |
| `BANKA_IBAN_2` | varchar | 51 | Banka IBAN 2 ‡ |
| `BANKA_IBAN_3` | varchar | 51 | Banka IBAN 3 ‡ |
| `BANKA_IBAN_4` | varchar | 51 | Banka IBAN 4 ‡ |
| `BANKA_IBAN_5` | varchar | 51 | Banka IBAN 5 ‡ |
| `BANKA_IBAN_6` | varchar | 51 | Banka IBAN 6 ‡ |
| `BANKA_IBAN_7` | varchar | 51 | Banka IBAN 7 ‡ |
| `TCKIMLIK` | varchar | 16 | T.C. kimlik numarası ‡ |
| `SAHIS_SIRKETI` | varchar | 50 | Şahıs şirketi ‡ |
| `BANKA_BI_KODU_1` | varchar | 25 | Banka BIC kodu 1 ‡ |
| `BANKA_BI_KODU_2` | varchar | 25 | Banka BIC kodu 2 ‡ |
| `BANKA_BI_KODU_3` | varchar | 25 | Banka BIC kodu 3 ‡ |
| `BANKA_BI_KODU_4` | varchar | 25 | Banka BIC kodu 4 ‡ |
| `BANKA_BI_KODU_5` | varchar | 25 | Banka BIC kodu 5 ‡ |
| `BANKA_BI_KODU_6` | varchar | 25 | Banka BIC kodu 6 ‡ |
| `BANKA_BI_KODU_7` | varchar | 25 | Banka BIC kodu 7 ‡ |
| `GECMIS_DONEM_KULLANIM_DURUM` | varchar | 50 | Geçmiş dönemdeki kullanım durumu ‡ |
| `E_FATURA_MUKELLEFI` | varchar | 50 | E-fatura mükellefi ‡ |
| `E_FATURA_SENARYOSU` | varchar | 50 | E-fatura senaryosu ‡ |
| `FACEBOOK_ADRESI` | varchar | 121 | Facebook adresi ‡ |
| `ADI` | varchar | 51 | Adı ‡ |
| `SOYADI` | varchar | 51 | Soyadı ‡ |
| `PERAKENDE_CARI_HESAP` | varchar | 50 | Perakende cari hesap ‡ |
| `TEVKIFAT_UYGULAMA` | varchar | 50 | Tevkifat uygulama ‡ |
| `MERSIS_NUMARASI` | varchar | 17 | MERSİS numarası ‡ |
| `INSTAGRAM_ADRESI` | varchar | 121 | Instagram adresi ‡ |
| `LINKEDIN_ADRESI` | varchar | 121 | LinkedIn adresi ‡ |


## LV_XXX_XX_TRDGRP

Cari hesapların ticari işlem grubuyla birlikte borç, alacak ve bakiyesi ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CARI_REF` | int |  | Cari hesap kartı referansı ‡ |
| `KULLANIM` | smallint |  | Kullanım ‡ |
| `CARI_KODU` | varchar | 17 | Cari kodu ‡ |
| `CARI_UNVANI` | varchar | 201 | Cari unvanı ‡ |
| `OZEL_KOD` | varchar | 11 | Özel kod ‡ |
| `OZEL_KOD2` | varchar | 11 | Özel kod 2 ‡ |
| `OZEL_KOD3` | varchar | 11 | Özel kod 3 ‡ |
| `OZEL_KOD4` | varchar | 11 | Özel kod 4 ‡ |
| `OZEL_KOD5` | varchar | 11 | Özel kod 5 ‡ |
| `YETKI_KODU` | varchar | 11 | Yetki kodu ‡ |
| `TEL_NO1` | varchar | 51 | Telefon numarası 1 ‡ |
| `TEL_NO2` | varchar | 51 | Telefon numarası 2 ‡ |
| `CEP_TELEFONU` | varchar | 18 | Cep telefonu ‡ |
| `ULKE` | varchar | 41 | Ülke ‡ |
| `SEHIR` | varchar | 21 | Şehir ‡ |
| `ILCE` | varchar | 51 | İlçe ‡ |
| `TIG_KODU` | varchar | 17 | Ticari işlem grubu kodu ‡ |
| `TIG_ACIKLAMA` | varchar | 51 | Ticari işlem grubu açıklaması ‡ |
| `BORC` | float |  | Borç ‡ |
| `ALACAK` | float |  | Alacak ‡ |
| `TARIH` | smalldatetime |  | Tarih ‡ |
| `TIG_SAYI` | int |  | Ticari işlem grubu sayısı ‡ |
| `DATE_` | datetime |  | Tarih ‡ |
| `BRANCH` | smallint |  | İşyeri numarası ‡ |
| `BAKIYE` | float |  | Bakiye ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARI_REF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |


## LV_XXX_XX_CLACC_TRX

Cari hesap hareketleri; işyeri, vade, satış elemanı ve döviz bilgileri açılmış olarak ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ISYERI` | varchar | 61 | İşyeri ‡ |
| `ISYERI_NO` | smallint |  | İşyeri numarası ‡ |
| `BOLUM` | varchar | 61 | Bölüm ‡ |
| `BOLUM_NO` | smallint |  | Bölüm numarası ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Satış elemanı kodu ‡ |
| `HAREKET_ID` | int |  | Hareket kayıt numarası ‡ |
| `SATIS_ELEMANI_ADI` | varchar | 51 | Satış elemanı adı ‡ |
| `ISLEM_TURU` | varchar | 50 | İşlem türü ‡ |
| `VADE_TARIHI` | datetime |  | Vade tarihi ‡ |
| `HAREKET_TARIHI` | datetime |  | Hareket tarihi ‡ |
| `VADE_UYG` | int |  | Vade uygunluğu bilgisi ‡ |
| `VADE_GECIKME` | int |  | Vade gecikmesi ‡ |
| `TUTAR_BORC` | float |  | Borç tutarı ‡ |
| `TUTAR_ALACAK` | float |  | Alacak tutarı ‡ |
| `ACIK_KAPALI` | varchar | 50 | Hareketin açık veya kapalı olduğu ‡ |
| `TOPLAM` | float |  | Toplam ‡ |
| `GUN` | int |  | Gün ‡ |
| `CH_KODU` | varchar | 17 | Cari hesap kodu ‡ |
| `CH_UNVANI` | varchar | 201 | Cari hesap unvanı ‡ |
| `CH_OZEL_KODU` | varchar | 11 | Cari hesap özel kodu ‡ |
| `CH_OZEL_KODU2` | varchar | 11 | Cari hesap özel kodu 2 ‡ |
| `CH_OZEL_KODU3` | varchar | 11 | Cari hesap özel kodu 3 ‡ |
| `CH_OZEL_KODU4` | varchar | 11 | Cari hesap özel kodu 4 ‡ |
| `CH_OZEL_KODU5` | varchar | 11 | Cari hesap özel kodu 5 ‡ |
| `CH_YETKI_KODU` | varchar | 11 | Cari hesap yetki kodu ‡ |
| `FIS_NO` | varchar | 17 | Fiş numarası ‡ |
| `KASA_FIS_NO` | varchar | 17 | Kasa fiş numarası ‡ |
| `EVRAK_NO` | varchar | 33 | Evrak numarası ‡ |
| `SATIR_ACIKLAMA` | varchar | 251 | Satır açıklaması ‡ |
| `TARIH` | datetime |  | Tarih ‡ |
| `YIL` | int |  | Yıl ‡ |
| `AY` | varchar | 50 | Ay ‡ |
| `AYNO` | varchar | 2 | Ay numarası ‡ |
| `VADESI` | datetime |  | Vade ‡ |
| `BORC_ALACAK` | varchar | 50 | Hareketin yönü (borç veya alacak) ‡ |
| `TUTAR` | float |  | Tutar ‡ |
| `BORC` | float |  | Borç ‡ |
| `ALACAK` | float |  | Alacak ‡ |
| `BAKIYE` | float |  | Bakiye ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 6 | İşlem dövizi türü ‡ |
| `ISLEM_DOVIZI_KURU` | float |  | İşlem dövizi kuru ‡ |
| `ISLEM_DOVIZI_TUTARI` | float |  | Tutarı (İD) ‡ |
| `ISLEM_DOVIZI_BORC` | float |  | Borç (İD) ‡ |
| `ISLEM_DOVIZI_ALACAK` | float |  | Alacak (İD) ‡ |
| `ISLEM_DOVIZI_BAKIYE` | float |  | Bakiye (İD) ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Raporlama dövizi kuru ‡ |
| `RAPORLAMA_DOVIZ_TUTARI` | float |  | Tutarı (RD) ‡ |
| `RAPORLAMA_DOVIZ_BORC` | float |  | Borç (RD) ‡ |
| `RAPORLAMA_DOVIZI_ALACAK` | float |  | Alacak (RD) ‡ |
| `RAPORLAMA_DOVIZI_BAKIYESI` | float |  | Bakiyesi (RD) ‡ |
| `MUHASEBELESMIS_MI` | varchar | 50 | Muhasebeleşmiş mi ‡ |
| `MUHASEBE_FISI_NO` | varchar | 33 | Muhasebe fişi numarası ‡ |
| `MUHASEBE_FISI_TARIHI` | datetime |  | Muhasebe fişi tarihi ‡ |


## LV_XXX_XX_BACC_TRX

Banka hesap hareketleri; banka, hesap ve cari bilgileri açılmış olarak ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ISYERI` | varchar | 61 | İşyeri ‡ |
| `ISYERI_NO` | smallint |  | İşyeri numarası ‡ |
| `BOLUM` | varchar | 61 | Bölüm ‡ |
| `BOLUM_NO` | smallint |  | Bölüm numarası ‡ |
| `BANKA_ADI` | varchar | 51 | Banka adı ‡ |
| `BANKA_OZEL_KODU` | varchar | 11 | Banka özel kodu ‡ |
| `FIS_OZEL_KODU` | varchar | 11 | Fiş özel kodu ‡ |
| `BANKA_HESAP_KODU` | varchar | 17 | Banka hesap kodu ‡ |
| `BANKA_HESAP_ADI` | varchar | 51 | Banka hesap adı ‡ |
| `BANKA_HESAP_DURUMU` | varchar | 50 | Banka hesap durumu ‡ |
| `BANKA_HESABI_TIPI` | varchar | 50 | Banka hesabı tipi ‡ |
| `HAREKET_TURU` | varchar | 50 | Hareket türü ‡ |
| `ISLEM_TURU` | varchar | 50 | İşlem türü ‡ |
| `ISLEM_NO` | varchar | 17 | İşlem numarası ‡ |
| `BELGE_NO` | varchar | 33 | Belge numarası ‡ |
| `TARIH` | smalldatetime |  | Tarih ‡ |
| `CH_KODU` | varchar | 17 | Cari hesap kodu ‡ |
| `CH_UNVANI` | varchar | 201 | Cari hesap unvanı ‡ |
| `OZEL_KOD` | varchar | 11 | Özel kod ‡ |
| `YETKI_KODU` | varchar | 11 | Yetki kodu ‡ |
| `TICARI_ISLEM_GRUBU` | varchar | 17 | Ticari işlem grubu ‡ |
| `TUTAR` | float |  | Tutar ‡ |
| `BORC` | float |  | Borç ‡ |
| `ALACAK` | float |  | Alacak ‡ |
| `BAKIYE` | float |  | Bakiye ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 50 | İşlem dövizi türü ‡ |
| `ISLEM_DOVIZ_KURU` | float |  | İşlem dövizi kuru ‡ |
| `ISLEM_DOVIZ_TUTARI` | float |  | Tutarı (İD) ‡ |
| `ISLEM_DOVIZI_BORC` | float |  | Borç (İD) ‡ |
| `ISLEM_DOVIZI_ALACAK` | float |  | Alacak (İD) ‡ |
| `ISLEM_DOVIZI_BAKIYE` | float |  | Bakiye (İD) ‡ |
| `RD_TUTARI` | float |  | Tutarı (RD) ‡ |
| `RD_KURU` | float |  | Raporlama dövizi kuru ‡ |
| `RD_BORC` | float |  | Borç (RD) ‡ |
| `RD_ALACAK` | float |  | Alacak (RD) ‡ |
| `RD_BAKIYE` | float |  | Bakiye (RD) ‡ |
| `YIL` | int |  | Yıl ‡ |
| `AY` | varchar | 50 | Ay ‡ |
| `TRANSTYPE` | smallint |  | Hareketin işlendiği alt hesap ‡ |
| `TRCODE` | smallint |  | İşlem türü ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Masraf merkezi kodu ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Masraf merkezi açıklaması ‡ |
| `MODULENR` | smallint |  | Hareketin geldiği modül numarası ‡ |
| `MUHASEBELESMIS_MI` | varchar | 50 | Muhasebeleşmiş mi ‡ |
| `MALIYET` | float |  | Maliyet ‡ |
| `BNFLINE_LOGREF` | int |  | Banka hareketi (`BNFLINE`) kayıt referansı ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BNFLINE_LOGREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) |  |


## LV_XXX_XX_CSH_TRX

Kasa hareketleri; kasa, işyeri ve döviz bilgileri açılmış olarak ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ISYERI` | varchar | 61 | İşyeri ‡ |
| `ISYERI_NO` | smallint |  | İşyeri numarası ‡ |
| `BOLUM` | varchar | 61 | Bölüm ‡ |
| `BOLUM_NO` | smallint |  | Bölüm numarası ‡ |
| `KASA_ADI` | varchar | 51 | Kasa adı ‡ |
| `KASA_KODU` | varchar | 17 | Kasa kodu ‡ |
| `KASA_ACIKLAMASI` | varchar | 51 | Kasa açıklaması ‡ |
| `TARIH` | datetime |  | Tarih ‡ |
| `YIL` | int |  | Yıl ‡ |
| `AY` | varchar | 50 | Ay ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Masraf merkezi kodu ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Masraf merkezi açıklaması ‡ |
| `ISLEM_TURU` | varchar | 50 | İşlem türü ‡ |
| `ISLEM_ACIKLAMA` | varchar | 51 | İşlem açıklaması ‡ |
| `TUTAR` | float |  | Tutar ‡ |
| `BORC` | float |  | Borç ‡ |
| `ALACAK` | float |  | Alacak ‡ |
| `TL_BAKIYE` | float |  | TL bakiye ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 6 | İşlem dövizi türü ‡ |
| `KASA_DOVIZ_TURU` | varchar | 6 | Kasa döviz türü ‡ |
| `CURTYPE` | smallint |  | Döviz türü numarası ‡ |
| `DOVIZ_BAKIYE` | float |  | Döviz bakiye ‡ |
| `ID_BAKIYE` | float |  | Bakiye (İD) ‡ |
| `BORC_ALACAK` | varchar | 50 | Hareketin yönü (borç veya alacak) ‡ |
| `FIRMA_DOVIZ_TURU` | varchar | 50 | Firma döviz türü ‡ |
| `KSLINES_LOGREF` | int |  | Kasa hareketi (`KSLINES`) kayıt referansı ‡ |
| `KSCARD_SPECODE` | varchar | 11 | Kasa kartı özel kodu ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `KSLINES_LOGREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) |  |


## LV_XXX_XX_CSCARD_TRX

Çek ve senet hareketleri; durum, bordro ve vade bilgileri açılmış olarak ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ISYERI_NO` | smallint |  | İşyeri numarası ‡ |
| `ISYERI_ADI` | varchar | 61 | İşyeri adı ‡ |
| `AYNO` | varchar | 2 | Ay numarası ‡ |
| `TARIH` | datetime |  | Tarih ‡ |
| `YIL` | int |  | Yıl ‡ |
| `AY` | varchar | 50 | Ay ‡ |
| `KOD` | varchar | 100 | Kod ‡ |
| `ACIKLAMA` | varchar | 200 | Açıklama ‡ |
| `CS_TURU` | varchar | 50 | Çek/senet türü ‡ |
| `CS_TURU_NO` | smallint |  | Çek/senet türü numarası ‡ |
| `HareketNo` | smallint |  | Hareket numarası ‡ |
| `ISLEM_TURU` | varchar | 50 | İşlem türü ‡ |
| `ISLEM_TURU_NO` | smallint |  | İşlem türü numarası ‡ |
| `DURUMU` | varchar | 50 | Durum ‡ |
| `DURUMU_NO` | smallint |  | Durum numarası ‡ |
| `TAHSIL_DURUMU` | varchar | 50 | Tahsil durumu ‡ |
| `TAHSIL_DURUMU_NO` | smallint |  | Tahsil durumu numarası ‡ |
| `KARTMODUL_NO` | varchar | 50 | Kart modülü numarası ‡ |
| `BANKA_HESAP_KODU` | varchar | 17 | Banka hesap kodu ‡ |
| `BANKA_HESAP_ACIKLAMASI` | varchar | 51 | Banka hesap açıklaması ‡ |
| `PORTFOY_NO` | varchar | 17 | Portföy numarası ‡ |
| `SERI_NO` | varchar | 25 | Seri numarası ‡ |
| `CEKIN_AIT_OLDUGU_BANKA` | varchar | 101 | Çekin ait olduğu banka ‡ |
| `CS_OZEL_KOD` | varchar | 11 | Çek/senet özel kod ‡ |
| `CS_YETKI_KODU` | varchar | 11 | Çek/senet yetki kodu ‡ |
| `ODEME_YERI` | varchar | 51 | Ödeme yeri ‡ |
| `BORCLU` | varchar | 201 | Borçlu ‡ |
| `KEFIL` | varchar | 31 | Kefil ‡ |
| `MUHABIR` | varchar | 101 | Muhabir ‡ |
| `SUBE` | smallint |  | Şube ‡ |
| `VADE_TARIHI` | datetime |  | Vade tarihi ‡ |
| `TANZIM_TARIHI` | datetime |  | Tanzim tarihi ‡ |
| `HEREKET_TARIHI` | datetime |  | Hareket tarihi ‡ |
| `PUL` | float |  | Pul ‡ |
| `TUTAR` | float |  | Tutar ‡ |
| `BORDRO_NO` | varchar | 9 | Bordro numarası ‡ |
| `CEKIN_KACINCI_HAREKETI` | smallint |  | Çekin kaçıncı hareketi olduğu ‡ |
| `BORDRO_SATIR_NO` | smallint |  | Bordro satır numarası ‡ |
| `ISLEM_DOVIZ_TURU` | smallint |  | İşlem dövizi türü ‡ |
| `ISLEM_DOVIZ_KURU` | float |  | İşlem dövizi kuru ‡ |
| `ISLEM_DOVIZ_TUTARI` | float |  | Tutarı (İD) ‡ |
| `RAP_DOVIZ_KURU` | float |  | Raporlama dövizi kuru ‡ |
| `RAP_DOVIZ_TUTARI` | float |  | Tutarı (RD) ‡ |
| `RISKTEN_TUS` | smallint |  | Riskten düşme bilgisi ‡ |
| `MUHASEBE_KODU` | varchar | 101 | Muhasebe kodu ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Masraf merkezi kodu ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Masraf merkezi açıklaması ‡ |
| `KASADAN` | smallint |  | Kasadan işlem bilgisi ‡ |
| `DEVIR_MI` | varchar | 50 | Devir mi ‡ |
| `KULLANIMDA_MI` | varchar | 50 | Kullanımda mı ‡ |
| `CEK_IPTAL_MI` | varchar | 50 | Çek iptal edilmiş mi ‡ |
| `HAREKET_IPTAL` | varchar | 50 | Hareketin iptal durumu ‡ |
| `MUHASEBELESMIS_MI` | varchar | 50 | Muhasebeleşmiş mi ‡ |
| `DEVIR_CEKI_MI` | varchar | 50 | Devir çeki mi ‡ |
| `TAH_EDILEN_RD_KURU` | float |  | Tahsil edilen raporlama dövizi kuru ‡ |
| `TAH_EDILEN_ISLEM_DVZ_KURU` | float |  | Tahsil edilen işlem dövizi kuru ‡ |
| `CS_HAREKET_REF` | int |  | Çek/senet hareketi referansı ‡ |
| `CKAYIT_REF` | int |  | Çek/senet kartı kayıt referansı ‡ |
| `BORDRO_REF` | int |  | Bordro referansı ‡ |
| `BORDRO_KART_REFERANSI` | int |  | Bordro kart referansı ‡ |
| `KARSI_MUH_HES_REF` | int |  | Karşı muhasebe hesabı referansı ‡ |
| `KARSI_MAS_MERK_REF` | int |  | Karşı masraf merkezi referansı ‡ |


## LV_XXX_XX_GLACC_TRX

Muhasebe fişi satırları; hesap, masraf merkezi ve proje bilgileri açılmış olarak ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TARIH` | datetime |  | Tarih ‡ |
| `YIL` | int |  | Yıl ‡ |
| `AY` | int |  | Ay ‡ |
| `FIS_NO` | varchar | 33 | Fiş numarası ‡ |
| `FIS_OZEL_KODU` | varchar | 11 | Fiş özel kodu ‡ |
| `HESAP_KODU` | varchar | 101 | Hesap kodu ‡ |
| `HESAP_ADI` | varchar | 101 | Hesap adı ‡ |
| `HESAP_GRUP_KODU1` | varchar | 101 | Hesap grup kodu 1 ‡ |
| `HESAP_GRUP_ADI1` | varchar | 101 | Hesap grup adı 1 ‡ |
| `HESAP_GRUP_KODU2` | varchar | 101 | Hesap grup kodu 2 ‡ |
| `HESAP_GRUP_ADI2` | varchar | 101 | Hesap grup adı 2 ‡ |
| `HESAP_GRUP_KODU3` | varchar | 101 | Hesap grup kodu 3 ‡ |
| `HESAP_GRUP_ADI3` | varchar | 101 | Hesap grup adı 3 ‡ |
| `HESAP_GRUP_KODU4` | varchar | 101 | Hesap grup kodu 4 ‡ |
| `HESAP_GRUP_ADI4` | varchar | 101 | Hesap grup adı 4 ‡ |
| `HESAP_GRUP_KODU5` | varchar | 101 | Hesap grup kodu 5 ‡ |
| `HESAP_GRUP_ADI5` | varchar | 101 | Hesap grup adı 5 ‡ |
| `KART_OZEL_KODU` | varchar | 11 | Kart özel kodu ‡ |
| `MASRAF_MERKEZI_KODU` | varchar | 101 | Masraf merkezi kodu ‡ |
| `MASRAF_MERKEZI_ACIKLAMASI` | varchar | 101 | Masraf merkezi açıklaması ‡ |
| `FIS_TURU` | varchar | 50 | Fiş türü ‡ |
| `ISYERI_NO` | smallint |  | İşyeri numarası ‡ |
| `ISYERI_ADI` | varchar | 61 | İşyeri adı ‡ |
| `BOLUM_NO` | smallint |  | Bölüm numarası ‡ |
| `BOLUM_ADI` | varchar | 61 | Bölüm adı ‡ |
| `KEBIR_KODU` | varchar | 101 | Kebir kodu ‡ |
| `SATIR_OZEL_KODU` | varchar | 17 | Satır özel kodu ‡ |
| `BORC_ALACAK` | varchar | 50 | Hareketin yönü (borç veya alacak) ‡ |
| `DAGITIM_ORANI` | float |  | Dağıtım oranı ‡ |
| `MASRAF_TUTARI` | float |  | Masraf tutarı ‡ |
| `SATIR_NO` | smallint |  | Satır numarası ‡ |
| `SATIR_ACIKLAMASI` | varchar | 251 | Satır açıklaması ‡ |
| `KUR_FARKI_HESABI` | smallint |  | Kur farkı hesabı ‡ |
| `FIS_ACIKLAMA1` | varchar | 51 | Fiş açıklaması 1 ‡ |
| `RD_DOVIZ_KURU` | float |  | Raporlama dövizi kuru ‡ |
| `RD_BORC` | float |  | Borç (RD) ‡ |
| `RD_ALACAK` | float |  | Alacak (RD) ‡ |
| `RD_BAKIYE` | float |  | Bakiye (RD) ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 6 | İşlem dövizi türü ‡ |
| `ISLEM_DOVIZ_KURU` | float |  | İşlem dövizi kuru ‡ |
| `ID_BORC` | float |  | Borç (İD) ‡ |
| `ID_ALACAK` | float |  | Alacak (İD) ‡ |
| `ID_BAKIYE` | float |  | Bakiye (İD) ‡ |
| `MIKTAR` | float |  | Miktar ‡ |
| `BORC_EURO` | float |  | Borç (euro) ‡ |
| `ALACAK_EURO` | float |  | Alacak (euro) ‡ |
| `DOVIZ_TURU_SATIR` | smallint |  | Döviz türü (satır) ‡ |
| `CARI_KODU` | int |  | Cari kodu ‡ |
| `CARI_ADI` | int |  | Cari adı ‡ |
| `FATURA_OZEL_KODU` | int |  | Fatura özel kodu ‡ |
| `ANA_PROJE_KODU` | varchar | 101 | Ana proje kodu ‡ |
| `PROJE_KODU` | varchar | 101 | Proje kodu ‡ |
| `PROJE_ADI` | varchar | 101 | Proje adı ‡ |
| `BORC` | float |  | Borç ‡ |
| `ALACAK` | float |  | Alacak ‡ |
| `BAKIYE` | float |  | Bakiye ‡ |


## LV_XXX_XX_GLACCTOT_TRX

Muhasebe hesaplarının işyeri ve ay bazında bakiyeleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ISYERI_NO` | varchar | 30 | İşyeri numarası ‡ |
| `ISYERI_ADI` | varchar | 61 | İşyeri adı ‡ |
| `HESAP_KODU` | varchar | 101 | Hesap kodu ‡ |
| `HESAP_ADI` | varchar | 101 | Hesap adı ‡ |
| `BAKIYE` | float |  | Bakiye ‡ |
| `BAKIYE_RD` | float |  | Bakiye (RD) ‡ |
| `YIL` | int |  | Yıl ‡ |
| `AY` | int |  | Ay ‡ |
| `PERIYODBASLANGIC` | datetime |  | Dönem başlangıcı ‡ |
| `PERIYODBITIS` | datetime |  | Dönem bitişi ‡ |


## LV_XXX_ITEMS

Malzeme kartı; malzeme sınıfı, birim seti ve birim bilgileriyle birlikte ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CLASS_ACTIVE` | smallint |  | Malzeme sınıfı: Malzeme Kartı Durumu (0: Aktif, 1: Pasif) ‡ |
| `CLASS_ACTIVE_ADI` | varchar | 35 | Malzeme sınıfı: Malzeme Kartı Durumu (metin karşılığı) ‡ |
| `CLASS_CARDTYPE` | smallint |  | Malzeme sınıfı: Malzeme Kartı Türü (1: (TM) Ticari Mal; 2: (KK) Karma Koli; 3: (DM) Depozitolu Mal; 4: (SK) Sabit Kıymet; 10: (HM) Hammadde; 11: (YM) Yarı Mamul; 12: (MM) Mamul; 13: (TK) Tüketim Malı; 20: (MS) Malzeme Sınıfı (Genel); 21: (MT) Malzeme Sınıfı (Tablolu)) ‡ |
| `CLASS_CARDTYPE_TIPI` | varchar | 49 | Malzeme sınıfı: Malzeme Kartı Türü (metin karşılığı) ‡ |
| `CLASS_CODE` | varchar | 25 | Malzeme sınıfı: Malzeme Kartı Kodu ‡ |
| `CLASS_NAME` | varchar | 51 | Malzeme sınıfı: Malzeme Kartı Açıklaması ‡ |
| `CLASS_STGRPCODE` | varchar | 25 | Malzeme sınıfı: Malzeme Grup Kodu ‡ |
| `CLASS_PRODUCERCODE` | varchar | 101 | Malzeme sınıfı: Üretici Kodu ‡ |
| `CLASS_SPECODE` | varchar | 11 | Malzeme sınıfı: Özel Kod ‡ |
| `CLASS_CYPHCODE` | varchar | 11 | Malzeme sınıfı: Yetki Kodu ‡ |
| `ITEMS_ACTIVE` | smallint |  | Malzeme: Malzeme Kartı Durumu (0: Aktif, 1: Pasif) ‡ |
| `ITEMS_ACTIVE_ADI` | varchar | 35 | Malzeme: Malzeme Kartı Durumu (metin karşılığı) ‡ |
| `ITEMS_CARDTYPE` | smallint |  | Malzeme: Malzeme Kartı Türü (1: (TM) Ticari Mal; 2: (KK) Karma Koli; 3: (DM) Depozitolu Mal; 4: (SK) Sabit Kıymet; 10: (HM) Hammadde; 11: (YM) Yarı Mamul; 12: (MM) Mamul; 13: (TK) Tüketim Malı; 20: (MS) Malzeme Sınıfı (Genel); 21: (MT) Malzeme Sınıfı (Tablolu)) ‡ |
| `ITEMS_CARDTYPE_TIPI` | varchar | 49 | Malzeme: Malzeme Kartı Türü (metin karşılığı) ‡ |
| `ITEMS_CODE` | varchar | 25 | Malzeme: Malzeme Kartı Kodu ‡ |
| `ITEMS_NAME` | varchar | 51 | Malzeme: Malzeme Kartı Açıklaması ‡ |
| `ITEMS_STGRPCODE` | varchar | 25 | Malzeme: Malzeme Grup Kodu ‡ |
| `ITEMS_PRODUCERCODE` | varchar | 101 | Malzeme: Üretici Kodu ‡ |
| `ITEMS_SPECODE` | varchar | 11 | Malzeme: Özel Kod ‡ |
| `ITEMS_CYPHCODE` | varchar | 11 | Malzeme: Yetki Kodu ‡ |
| `ITEMS_TRACKTYPE` | smallint |  | Malzeme: İzleme Yöntemi (0: İzleme Yapılmayacak, 1- Lot Numarasına Göre, 2- Seri Numarasına Göre) ‡ |
| `ITEMS_IZLEME_TURU` | varchar | 41 | Malzeme: izleme türü adı ‡ |
| `UNITSETF_CODE` | varchar | 25 | Birim seti: Birim seti kodu ‡ |
| `UNITSETF_NAME` | varchar | 51 | Birim seti: Birim seti açıklaması ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Birim seti: Özel Kod ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Birim seti: Yetki Kodu ‡ |
| `UNITSETL_CODE` | varchar | 11 | Birim: Birim kodu ‡ |
| `UNITSETL_NAME` | varchar | 51 | Birim: Birim açıklaması ‡ |
| `ITMUNITA_2_KATSAYI` | float |  | 2. birimin çevrim katsayısı ‡ |
| `UNITSETL_2_CODE` | varchar | 11 | 2. birim: Birim kodu ‡ |
| `UNITSETL_2_NAME` | varchar | 51 | 2. birim: Birim açıklaması ‡ |
| `ITMUNITA_3_KATSAYI` | float |  | 3. birimin çevrim katsayısı ‡ |
| `UNITSETL_3_CODE` | varchar | 11 | 3. birim: Birim kodu ‡ |
| `UNITSETL_3_NAME` | varchar | 51 | 3. birim: Birim açıklaması ‡ |
| `ITMUNITA_LINENR` | smallint |  | Malzeme birimi: Satır Numarası ‡ |
| `ITMUNITA_BARCODE` | varchar | 101 | Malzeme birimi: Barkod ‡ |
| `ITMUNITA_WIDTH` | float |  | Malzeme birimi: Genişlik ‡ |
| `WIDTH_CODE` | varchar | 11 | En ölçüsünün birim kodu ‡ |
| `ITMUNITA_LENGTH` | float |  | Malzeme birimi: Uzunluk ‡ |
| `LENGTH_CODE` | varchar | 11 | Boy ölçüsünün birim kodu ‡ |
| `ITMUNITA_HEIGHT` | float |  | Malzeme birimi: Yükseklik ‡ |
| `HEIGHT_CODE` | varchar | 11 | Yükseklik ölçüsünün birim kodu ‡ |
| `ITMUNITA_AREA` | float |  | Malzeme birimi: Alan ‡ |
| `AREA_CODE` | varchar | 11 | Alan ölçüsünün birim kodu ‡ |
| `ITMUNITA_VOLUME_` | float |  | Malzeme birimi: Hacim ‡ |
| `VOLUME_CODE` | varchar | 11 | Hacim ölçüsünün birim kodu ‡ |
| `ITMUNITA_GROSSVOLUME` | float |  | Malzeme birimi: Brüt Hacim ‡ |
| `GROSSVOLUME_CODE` | varchar | 11 | Brüt hacim ölçüsünün birim kodu ‡ |
| `ITMUNITA_WEIGHT` | float |  | Malzeme birimi: Ağırlık ‡ |
| `WEIGHT_CODE` | varchar | 11 | Ağırlık ölçüsünün birim kodu ‡ |
| `ITMUNITA_GROSSWEIGHT` | float |  | Malzeme birimi: Brüt Ağırlık ‡ |
| `GROSSWEIGHT_CODE` | varchar | 11 | Brüt ağırlık ölçüsünün birim kodu ‡ |
| `ITMUNITA_CONVFACT1` | float |  | Malzeme birimi: Çevrim Katsayısı ‡ |
| `ITMUNITA_CONVFACT2` | float |  | Malzeme birimi: Çevrim Katsayısı ‡ |


## LV_XXX_XX_ITEMS_TRX

Malzeme hareketleri; ambar, cari, malzeme ve maliyet bilgileri açılmış olarak ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIS_TURU_NO` | smallint |  | Fiş türü numarası ‡ |
| `FIS_TURU` | varchar | 50 | Fiş türü ‡ |
| `SATIR_TURU` | varchar | 50 | Satır türü ‡ |
| `IPTAL` | varchar | 50 | İptal durumu ‡ |
| `FATURALAMA_DURUMU` | varchar | 50 | Faturalama durumu ‡ |
| `DURUMU` | varchar | 50 | Durum ‡ |
| `GIRIS_CIKIS` | varchar | 50 | Hareketin yönü (giriş veya çıkış) ‡ |
| `FIS_NO` | varchar | 17 | Fiş numarası ‡ |
| `BELGE_NO` | varchar | 33 | Belge numarası ‡ |
| `FATURA_NUMARASI` | varchar | 17 | Fatura numarası ‡ |
| `FIS_TARIHI` | datetime |  | Fiş tarihi ‡ |
| `FIS_OZEL_KODU` | varchar | 11 | Fiş özel kodu ‡ |
| `YETKI_KODU` | varchar | 11 | Yetki kodu ‡ |
| `URETIM_EMRI_NO` | varchar | 17 | Üretim emri numarası ‡ |
| `KAYNAK_TURU` | varchar | 50 | Kaynak türü ‡ |
| `HEDEF_TURU` | varchar | 50 | Hedef türü ‡ |
| `KAYNAK_ISYERI_NO` | smallint |  | Kaynak işyeri numarası ‡ |
| `KAYNAK_BOLUM_NO` | smallint |  | Kaynak bölüm numarası ‡ |
| `KAYNAK_ISYER_ADI` | varchar | 61 | Kaynak işyeri adı ‡ |
| `KAYNAK_ISYER_NO` | smallint |  | Kaynak işyeri numarası ‡ |
| `KAYNAK_BOLUM_ADI` | varchar | 61 | Kaynak bölüm adı ‡ |
| `KAYNAK_FABRIKA` | varchar | 51 | Kaynak fabrika ‡ |
| `KAYNAK_AMBAR` | varchar | 51 | Kaynak ambar ‡ |
| `KAYNAK_AMB_MLYT_GRUBU` | smallint |  | Kaynak ambarı maliyet grubu ‡ |
| `HEDEF_BOLUM_ADI` | varchar | 61 | Hedef bölüm adı ‡ |
| `HEDEF_BOLUM_NO` | smallint |  | Hedef bölüm numarası ‡ |
| `HEDEF_ISYERI` | varchar | 61 | Hedef işyeri ‡ |
| `HEDEF_ISYERI_NO` | smallint |  | Hedef işyeri numarası ‡ |
| `HEDEF_FABRIKA` | varchar | 51 | Hedef fabrika ‡ |
| `HEDEF_AMBAR` | varchar | 51 | Hedef ambar ‡ |
| `CARI_HESAP_KODU` | varchar | 17 | Cari hesap kodu ‡ |
| `CARI_HESAP_ADI` | varchar | 201 | Cari hesap adı ‡ |
| `CARI_OZEL_KODU` | varchar | 11 | Cari özel kodu ‡ |
| `CARI_OZEL_KODU2` | varchar | 11 | Cari özel kodu 2 ‡ |
| `CARI_OZEL_KODU3` | varchar | 11 | Cari özel kodu 3 ‡ |
| `CARI_OZEL_KODU4` | varchar | 11 | Cari özel kodu 4 ‡ |
| `CARI_OZEL_KODU5` | varchar | 11 | Cari özel kodu 5 ‡ |
| `CARI_YETKI_KODU` | varchar | 11 | Cari yetki kodu ‡ |
| `CARI_IL` | varchar | 21 | Cari il ‡ |
| `MUHASEBE_KODU` | varchar | 101 | Muhasebe kodu ‡ |
| `MUHASEBE_ACIKLAMASI` | varchar | 101 | Muhasebe açıklaması ‡ |
| `MASRAF_MERKEZI_KODU` | varchar | 101 | Masraf merkezi kodu ‡ |
| `MASRAF_MERKEZI_ADI` | varchar | 101 | Masraf merkezi adı ‡ |
| `PROMOSYON_KODU` | varchar | 17 | Promosyon kodu ‡ |
| `MALZEME_KODU` | varchar | 25 | Malzeme kodu ‡ |
| `MALZEME_ACIKLAMASI` | varchar | 51 | Malzeme açıklaması ‡ |
| `MALZEME_OZEL_KODU` | varchar | 11 | Malzeme özel kodu ‡ |
| `MALZEME_OZEL_KODU2` | varchar | 11 | Malzeme özel kodu 2 ‡ |
| `MALZEME_OZEL_KODU3` | varchar | 11 | Malzeme özel kodu 3 ‡ |
| `MALZEME_OZEL_KODU4` | varchar | 11 | Malzeme özel kodu 4 ‡ |
| `MALZEME_OZEL_KODU5` | varchar | 11 | Malzeme özel kodu 5 ‡ |
| `MALZEME_YETKI_KODU` | varchar | 11 | Malzeme yetki kodu ‡ |
| `MALZEME_GRUP_KODU` | varchar | 25 | Malzeme grup kodu ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Satış elemanı kodu ‡ |
| `SATIS_ELEMANI_ADI` | varchar | 51 | Satış elemanı adı ‡ |
| `MIKTAR` | float |  | Miktar ‡ |
| `BIRIM_KODU` | varchar | 11 | Birim kodu ‡ |
| `BIRIM_SETI_KODU` | varchar | 25 | Birim seti kodu ‡ |
| `CEVRIM_KATSAYISI1` | float |  | Çevrim katsayısı 1 ‡ |
| `CEVRIM_KATSAYISI2` | float |  | Çevrim katsayısı 2 ‡ |
| `BOYUT_KATSAYISI1` | float |  | Boyut katsayısı 1 ‡ |
| `BOYUT_KATSAYISI2` | float |  | Boyut katsayısı 2 ‡ |
| `BOYUT_KATSAYISI3` | float |  | Boyut katsayısı 3 ‡ |
| `BOYUT_KATSAYISI4` | float |  | Boyut katsayısı 4 ‡ |
| `BOYUT_KATSAYISI5` | float |  | Boyut katsayısı 5 ‡ |
| `BOYUT_KATSAYISI6` | float |  | Boyut katsayısı 6 ‡ |
| `PLANLANAN_MIKTAR` | float |  | Planlanan miktar ‡ |
| `ANA_BIRIM_MIKTAR` | float |  | Ana birim miktarı ‡ |
| `PROMOSYON` | float |  | Promosyon ‡ |
| `BIRIM_FIYAT` | float |  | Birim fiyat ‡ |
| `KDV` | float |  | KDV ‡ |
| `TUTAR` | float |  | Tutar ‡ |
| `KDV_MATRAHI` | float |  | KDV matrahı ‡ |
| `SATIR_NET_TUTARI` | float |  | Satır net tutarı ‡ |
| `INDIRIM` | float |  | İndirim ‡ |
| `MASRAF` | float |  | Masraf ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Raporlama dövizi kuru ‡ |
| `RD_BIRIM_FIYATI` | float |  | Birim fiyatı (RD) ‡ |
| `RD_TUTARI` | float |  | Tutarı (RD) ‡ |
| `RD_KDV` | float |  | KDV (RD) ‡ |
| `RD_NET_SATIR_TUTARI` | float |  | Net satır tutarı (RD) ‡ |
| `ISLEM_DVZ_TURU` | varchar | 6 | İşlem dövizi türü ‡ |
| `ISLEM_DOVIZ_BIRIM_FIYAT` | float |  | Birim fiyat (İD) ‡ |
| `ISLEM_DOVIZ_KDV` | float |  | KDV (İD) ‡ |
| `ISLEM_DVZ_TUTAR` | float |  | Tutar (İD) ‡ |
| `SATIR_OZEL_KODU` | varchar | 17 | Satır özel kodu ‡ |
| `TESLIMAT_KODU` | varchar | 11 | Teslimat kodu ‡ |
| `CIKIS_IZLEME_NUMARASI` | varchar | 25 | Çıkış izleme numarası ‡ |
| `SIPARIS_FIS_NO` | varchar | 17 | Sipariş fiş numarası ‡ |
| `SIPARIS_FIS_TARIHI` | datetime |  | Sipariş fiş tarihi ‡ |
| `SATIR_ODEME_PLANI_KODU` | varchar | 17 | Satır ödeme planı kodu ‡ |
| `SATIR_ODEME_PLANI_ACIKLAMA` | varchar | 201 | Satır ödeme planı açıklaması ‡ |
| `EK_VERGI_ORANI` | float |  | Ek vergi oranı ‡ |
| `EK_VERGI_TUTARI` | float |  | Ek vergi tutarı ‡ |
| `HESAPLANAN_EK_VERGI` | float |  | Hesaplanan ek vergi ‡ |
| `EK_VERGI_MALIYETI` | float |  | Ek vergi maliyeti ‡ |
| `EK_VERGI_IADE_MALIYETI` | float |  | Ek vergi iade maliyeti ‡ |
| `RD_EK_VERGI_MALIYETI` | float |  | Ek vergi maliyeti (RD) ‡ |
| `RD_EK_VERGI_IADE_MALIYETI` | float |  | Ek vergi iade maliyeti (RD) ‡ |
| `IADE_ISLEMI_MALIYET_TURU` | varchar | 50 | İade işlemi maliyet türü ‡ |
| `IADE_MALIYETI` | float |  | İade maliyeti ‡ |
| `DOVIZLI_IADE_MALIYETI` | float |  | Dövizli iade maliyeti ‡ |
| `CIKIS_MALIYETI` | float |  | Çıkış maliyeti ‡ |
| `DOVIZLI_CIKIS_MALIYETI` | float |  | Dövizli çıkış maliyeti ‡ |
| `IADE_MIKTARI` | float |  | İade miktarı ‡ |
| `SEVKIYAT_HESABI_KODU` | varchar | 17 | Sevkiyat hesabı kodu ‡ |
| `SEVKIYAT_HESABI_UNVANI` | varchar | 201 | Sevkiyat hesabı unvanı ‡ |
| `SEVKIYAT_ADRESI_KODU` | varchar | 25 | Sevkiyat adresi kodu ‡ |
| `SEVKIYAT_ADRESI_ACIKLAMASI` | varchar | 201 | Sevkiyat adresi açıklaması ‡ |
| `ACIKLAMA_1` | varchar | 51 | Açıklama 1 ‡ |
| `ACIKLAMA_2` | varchar | 51 | Açıklama 2 ‡ |
| `ACIKLAMA_3` | varchar | 51 | Açıklama 3 ‡ |
| `ACIKLAMA_4` | varchar | 51 | Açıklama 4 ‡ |
| `DOKUMAN_IZLEME_NUMARASI` | varchar | 21 | Doküman izleme numarası ‡ |
| `SEVKIYAT_TURU` | varchar | 13 | Sevkiyat türü ‡ |
| `SEVKIYAT_TURU_ACIKLAMASI` | varchar | 51 | Sevkiyat türü açıklaması ‡ |
| `TASIYICI_KODU` | varchar | 13 | Taşıyıcı kodu ‡ |
| `TASIYICI_ACIKLAMASI` | varchar | 51 | Taşıyıcı açıklaması ‡ |
| `PAKET_KOLI_NO` | varchar | 65 | Paket koli numarası ‡ |
| `VARYANT_KODU` | varchar | 25 | Varyant kodu ‡ |
| `VARYANT_ADI` | varchar | 51 | Varyant adı ‡ |
| `TICARI_ISLEM_GRUBU` | varchar | 17 | Ticari işlem grubu ‡ |
| `SATIR_INDIRIMI` | float |  | Satır indirimi ‡ |
| `FATURA_ALT_INDIRIMI` | float |  | Fatura alt indirimi ‡ |


## LV_XXX_XX_ORDERS_TRX

Sipariş satırları; bekleyen ve sevk edilen miktarlar, cari ve malzeme bilgileriyle ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ISLEM_TURU` | varchar | 50 | İşlem türü ‡ |
| `ISLEM_TURU_NO` | smallint |  | İşlem türü numarası ‡ |
| `TARIH` | datetime |  | Tarih ‡ |
| `FIS_NO` | varchar | 17 | Fiş numarası ‡ |
| `BELGE_NO` | varchar | 33 | Belge numarası ‡ |
| `CARI_KODU` | varchar | 17 | Cari kodu ‡ |
| `CARI_UNVANI` | varchar | 201 | Cari unvanı ‡ |
| `CARI_HESAP_VERGI_DAIRESI` | varchar | 31 | Cari hesap vergi dairesi ‡ |
| `CARI_HESAP_VERGI_NUMARASI` | varchar | 16 | Cari hesap vergi numarası ‡ |
| `CARI_OZEL_KODU` | varchar | 11 | Cari özel kodu ‡ |
| `CARI_YETKI_KODU` | varchar | 11 | Cari yetki kodu ‡ |
| `CARI_OZEL_KODU2` | varchar | 11 | Cari özel kodu 2 ‡ |
| `CARI_OZEL_KODU3` | varchar | 11 | Cari özel kodu 3 ‡ |
| `CARI_OZEL_KODU4` | varchar | 11 | Cari özel kodu 4 ‡ |
| `CARI_OZEL_KODU5` | varchar | 11 | Cari özel kodu 5 ‡ |
| `CARI_SEHIR` | varchar | 21 | Cari şehir ‡ |
| `CARI_ULKE` | varchar | 41 | Cari ülke ‡ |
| `ODEME_PLANI_KODU` | varchar | 17 | Ödeme planı kodu ‡ |
| `ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Ödeme planı açıklaması ‡ |
| `ISYERI` | varchar | 61 | İşyeri ‡ |
| `ISYERI_NO` | smallint |  | İşyeri numarası ‡ |
| `BOLUM` | varchar | 61 | Bölüm ‡ |
| `BOLUM_NO` | smallint |  | Bölüm numarası ‡ |
| `FABRIKA` | varchar | 51 | Fabrika ‡ |
| `AMBAR` | varchar | 51 | Ambar ‡ |
| `FIS_OZEL_KODU` | varchar | 11 | Fiş özel kodu ‡ |
| `YETKI_KODU` | varchar | 11 | Yetki kodu ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Satış elemanı kodu ‡ |
| `SATIS_ELEMANI_ACIKLAMASI` | varchar | 51 | Satış elemanı açıklaması ‡ |
| `SATIR_TURU` | varchar | 50 | Satır türü ‡ |
| `MALZEME_KODU` | varchar | 25 | Malzeme kodu ‡ |
| `MALZEME_ACIKLAMASI` | varchar | 51 | Malzeme açıklaması ‡ |
| `MALZEME_ACIKLAMASI_2` | varchar | 201 | Malzeme açıklaması 2 ‡ |
| `MALZEME_OZEL_KODU` | varchar | 11 | Malzeme özel kodu ‡ |
| `MALZEME_OZEL_KODU2` | varchar | 11 | Malzeme özel kodu 2 ‡ |
| `MALZEME_OZEL_KODU3` | varchar | 11 | Malzeme özel kodu 3 ‡ |
| `MALZEME_OZEL_KODU4` | varchar | 11 | Malzeme özel kodu 4 ‡ |
| `MALZEME_OZEL_KODU5` | varchar | 11 | Malzeme özel kodu 5 ‡ |
| `MALZEME_GRUP_KODU` | varchar | 41 | Malzeme grup kodu ‡ |
| `MALZEME_GRUP_ADI` | varchar | 41 | Malzeme grup adı ‡ |
| `BIRIM_FIYAT` | float |  | Birim fiyat ‡ |
| `MIKTAR` | float |  | Miktar ‡ |
| `BEKLEYEN_MIKTAR` | float |  | Bekleyen miktar ‡ |
| `SEVKEDILEN_MIKTAR` | float |  | Sevk edilen miktar ‡ |
| `BEKLEYEN_TUTAR` | float |  | Bekleyen tutar ‡ |
| `SEVKEDILEN_TUTAR` | float |  | Sevk edilen tutar ‡ |
| `ANABIRIM_MIKTAR` | float |  | Ana birim miktarı ‡ |
| `ANABIRIM_SEVKEDILEN_MIKTAR` | float |  | Ana birim sevk edilen miktar ‡ |
| `ANABIRIM_BEKLEYEN_MIKTAR` | float |  | Ana birim bekleyen miktar ‡ |
| `BIRIM_KODU` | varchar | 11 | Birim kodu ‡ |
| `BIRIM_SETI_KODU` | varchar | 25 | Birim seti kodu ‡ |
| `KDV` | float |  | KDV ‡ |
| `BRUT_TUTAR` | float |  | Brüt tutar ‡ |
| `KDV_MATRAHI` | float |  | KDV matrahı ‡ |
| `NET_SATIR_TUTARI` | float |  | Net satır tutarı ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Raporlama dövizi kuru ‡ |
| `RD_BIRIM_FIYATI` | float |  | Birim fiyatı (RD) ‡ |
| `RD_BRUT_TUTARI` | float |  | Brüt tutarı (RD) ‡ |
| `RD_KDV` | float |  | KDV (RD) ‡ |
| `RD_NET_TUTARI` | float |  | Net tutarı (RD) ‡ |
| `ISLEM_DOVIZI` | smallint |  | İşlem dövizi ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 6 | İşlem dövizi türü ‡ |
| `SATIR_ISLEM_DOVIZ_KURU` | float |  | Satır işlem dövizi kuru ‡ |
| `ISLEM_DVZ_BIRIM_FIYATI` | float |  | Birim fiyatı (İD) ‡ |
| `ISLEM_DVZ_KDV` | float |  | KDV (İD) ‡ |
| `ISLEM_DVZ_TUTAR` | float |  | Tutar (İD) ‡ |
| `ISLEM_DVZ_NET_SATIS_TUTARI` | float |  | Net satış tutarı (İD) ‡ |
| `HAREKET_OZEL_KODU` | varchar | 17 | Hareket özel kodu ‡ |
| `HAREKET_OZEL_KODU2` | varchar | 41 | Hareket özel kodu 2 ‡ |
| `TESLIMAT_KODU` | varchar | 11 | Teslimat kodu ‡ |
| `TESLIM_TARIHI` | datetime |  | Teslim tarihi ‡ |
| `SATIR_ODEME_PLANI_KODU` | varchar | 17 | Satır ödeme planı kodu ‡ |
| `SATIR_ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Satır ödeme planı açıklaması ‡ |
| `INDIRIM_YUZDESI` | float |  | İndirim yüzdesi ‡ |
| `SATIRA_DAGILAN_MALIYET` | float |  | Satıra dağılan maliyet ‡ |
| `SATIRA_DAGILAN_INDIRIM` | float |  | Satıra dağılan indirim ‡ |
| `SATIRA_DAGILAN_MASRAF` | float |  | Satıra dağılan masraf ‡ |
| `SATIRA_DAGILAN_PROMOSYON` | float |  | Satıra dağılan promosyon ‡ |
| `SATIR_SATICI_KODU` | varchar | 25 | Satır satış elemanı kodu ‡ |
| `SATIR_SATICI_ACIKLAMASI` | varchar | 51 | Satır satış elemanı açıklaması ‡ |
| `SATIR_ACIKLAMASI` | varchar | 251 | Satır açıklaması ‡ |
| `STATU` | varchar | 50 | Statü ‡ |
| `REZERVE` | varchar | 50 | Rezerve ‡ |
| `ONAY_BILGISI` | varchar | 50 | Onay bilgisi ‡ |
| `MUHASEBE_KODU` | varchar | 101 | Muhasebe kodu ‡ |
| `MUHASEBE_ACIKLAMASI` | varchar | 101 | Muhasebe açıklaması ‡ |
| `MASRAF_MRK_KODU` | varchar | 101 | Masraf merkezi kodu ‡ |
| `MASRAF_MRK_ADI` | varchar | 101 | Masraf merkezi adı ‡ |
| `MUSTERI_SIPARIS_NUMARASI` | varchar | 51 | Müşteri sipariş numarası ‡ |
| `SEVKIYAT_HESABI_KODU` | varchar | 17 | Sevkiyat hesabı kodu ‡ |
| `SEVKIYAT_HESABI_UNVANI` | varchar | 201 | Sevkiyat hesabı unvanı ‡ |
| `SEVKIYAT_ADRESI_KODU` | varchar | 25 | Sevkiyat adresi kodu ‡ |
| `SEVKIYAT_ADRESI_ACIKLAMASI` | varchar | 201 | Sevkiyat adresi açıklaması ‡ |
| `ACIKLAMA_SATIRI_1` | varchar | 51 | Açıklama satırı 1 ‡ |
| `TESLIM_SEKLI` | varchar | 13 | Teslim şekli ‡ |
| `TASIYICI_KODU` | varchar | 13 | Taşıyıcı kodu ‡ |
| `VARYANT_KODU` | varchar | 25 | Varyant kodu ‡ |
| `VARYANT_ADI` | varchar | 51 | Varyant adı ‡ |
| `PROJE_KODU` | varchar | 101 | Proje kodu ‡ |
| `PROJE_ADI` | varchar | 101 | Proje adı ‡ |
| `FIS_PROJE_KODU` | varchar | 101 | Fiş proje kodu ‡ |
| `FIS_PROJE_ADI` | varchar | 101 | Fiş proje adı ‡ |
| `YIL` | int |  | Yıl ‡ |
| `AY` | varchar | 50 | Ay ‡ |


## LV_XXX_XX_SALES_INV_TRX

Satış faturası satırları; cari, malzeme, satış elemanı ve maliyet bilgileriyle ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt referansı ‡ |
| `FATURA_TURU_NO` | smallint |  | Fatura türü numarası ‡ |
| `FATURA_TURU` | varchar | 50 | Fatura türü ‡ |
| `IRSALIYE_NO` | varchar | 17 | İrsaliye numarası ‡ |
| `FATURA_NO` | varchar | 17 | Fatura numarası ‡ |
| `TARIH` | datetime |  | Tarih ‡ |
| `BELGE_NO` | varchar | 33 | Belge numarası ‡ |
| `FATURA_TIPI` | varchar | 50 | Fatura tipi ‡ |
| `E_FATURA_STATU` | varchar | 100 | E-fatura statüsü ‡ |
| `CARI_HESAP_KODU` | varchar | 17 | Cari hesap kodu ‡ |
| `CARI_HESAP_UNVANI` | varchar | 201 | Cari hesap unvanı ‡ |
| `CARI_HESAP_VERGI_DAIRESI` | varchar | 31 | Cari hesap vergi dairesi ‡ |
| `CARI_HESAP_VERGI_NUMARASI` | varchar | 16 | Cari hesap vergi numarası ‡ |
| `CH_OZEL_KODU` | varchar | 11 | Cari hesap özel kodu ‡ |
| `CH_OZEL_KODU2` | varchar | 11 | Cari hesap özel kodu 2 ‡ |
| `CH_OZEL_KODU3` | varchar | 11 | Cari hesap özel kodu 3 ‡ |
| `CH_OZEL_KODU4` | varchar | 11 | Cari hesap özel kodu 4 ‡ |
| `CH_OZEL_KODU5` | varchar | 11 | Cari hesap özel kodu 5 ‡ |
| `CH_YETKI_KODU` | varchar | 11 | Cari hesap yetki kodu ‡ |
| `CH_SEHIR` | varchar | 21 | Cari hesap şehir ‡ |
| `CH_ULKE` | varchar | 41 | Cari hesap ülke ‡ |
| `CH_ILCE` | varchar | 51 | Cari hesap ilçe ‡ |
| `ODEME_PLANI_KODU` | varchar | 17 | Ödeme planı kodu ‡ |
| `ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Ödeme planı açıklaması ‡ |
| `ISYERI` | varchar | 61 | İşyeri ‡ |
| `ISYERI_NO` | smallint |  | İşyeri numarası ‡ |
| `BOLUM` | varchar | 61 | Bölüm ‡ |
| `BOLUM_NO` | smallint |  | Bölüm numarası ‡ |
| `FABRIKA` | varchar | 51 | Fabrika ‡ |
| `AMBAR` | varchar | 51 | Ambar ‡ |
| `FATURA_OZEL_KODU` | varchar | 11 | Fatura özel kodu ‡ |
| `FATURA_YETKI_KODU` | varchar | 11 | Fatura yetki kodu ‡ |
| `IRSALIYE_OZEL_KODU` | varchar | 11 | İrsaliye özel kodu ‡ |
| `IRSALIYE_YETKI_KODU` | varchar | 11 | İrsaliye yetki kodu ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Satış elemanı kodu ‡ |
| `SATIS_ELEMANI_ADI` | varchar | 51 | Satış elemanı adı ‡ |
| `MALZEME_OZEL_KODU` | varchar | 11 | Malzeme özel kodu ‡ |
| `MALZEME_OZEL_KODU2` | varchar | 11 | Malzeme özel kodu 2 ‡ |
| `MALZEME_OZEL_KODU3` | varchar | 11 | Malzeme özel kodu 3 ‡ |
| `MALZEME_OZEL_KODU4` | varchar | 11 | Malzeme özel kodu 4 ‡ |
| `MALZEME_OZEL_KODU5` | varchar | 11 | Malzeme özel kodu 5 ‡ |
| `MALZEME_YETKI_KODU` | varchar | 11 | Malzeme yetki kodu ‡ |
| `SATIR_OZEL_KODU` | varchar | 17 | Satır özel kodu ‡ |
| `SATIR_OZEL_KODU2` | varchar | 41 | Satır özel kodu 2 ‡ |
| `SATIR_TURU` | varchar | 50 | Satır türü ‡ |
| `AY` | varchar | 50 | Ay ‡ |
| `STOK_GRUP_KODU` | varchar | 41 | Stok grup kodu ‡ |
| `STOK_GRUP_ADI` | varchar | 41 | Stok grup adı ‡ |
| `MALZEME_KODU` | varchar | 25 | Malzeme kodu ‡ |
| `MALZEME_ACIKLAMASI` | varchar | 51 | Malzeme açıklaması ‡ |
| `MAZLEME_ACIKLAMASI_2` | varchar | 201 | Malzeme açıklaması 2 ‡ |
| `VARYANT_KODU` | varchar | 25 | Varyant kodu ‡ |
| `VARYANT_ADI` | varchar | 51 | Varyant adı ‡ |
| `MIKTAR` | decimal(18 |  | Miktar ‡ |
| `NET_MIKTAR` | decimal(20 |  | Net miktar ‡ |
| `BIRIM_FIYAT` | decimal(38 |  | Birim fiyat ‡ |
| `TUTAR` | decimal(38 |  | Tutar ‡ |
| `INDIRIM` | float |  | İndirim ‡ |
| `PROMOSYON` | float |  | Promosyon ‡ |
| `MASRAF` | float |  | Masraf ‡ |
| `KDV_ORANI` | float |  | KDV oranı ‡ |
| `NET_SATIS_TUTARI` | float |  | Net satış tutarı ‡ |
| `KDV_MATRAHI` | float |  | KDV matrahı ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Raporlama dövizi kuru ‡ |
| `RD_BIRIM_FIYATI` | float |  | Birim fiyatı (RD) ‡ |
| `RD_TUTARI` | float |  | Tutarı (RD) ‡ |
| `RD_NET_SATIR_TUTARI` | float |  | Net satır tutarı (RD) ‡ |
| `BIRIM_KODU` | varchar | 11 | Birim kodu ‡ |
| `BIRIM_SETI_KODU` | varchar | 25 | Birim seti kodu ‡ |
| `SIPARIS_FIS_NO` | varchar | 17 | Sipariş fiş numarası ‡ |
| `SIPARIS_FIS_TARIHI` | datetime |  | Sipariş fiş tarihi ‡ |
| `SATIR_ODEME_PLANI_KODU` | varchar | 17 | Satır ödeme planı kodu ‡ |
| `SATIR_ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Satır ödeme planı açıklaması ‡ |
| `CIKIS_MALIYETI` | float |  | Çıkış maliyeti ‡ |
| `CIKIS_MALIYETI_RD` | float |  | Çıkış maliyeti (RD) ‡ |
| `SATIR_ACIKLAMASI` | varchar | 251 | Satır açıklaması ‡ |
| `SEVKIYAT_HESABI_KODU` | varchar | 17 | Sevkiyat hesabı kodu ‡ |
| `SEVKIYAT_HESABI_UNVANI` | varchar | 201 | Sevkiyat hesabı unvanı ‡ |
| `SEVLIYAT_ADRESI_KODU` | varchar | 25 | Sevkiyat adresi kodu ‡ |
| `SEVKIYAT_ADRESI_ACIKLAMASI` | varchar | 201 | Sevkiyat adresi açıklaması ‡ |
| `DOKUMAN_IZLEME_NUMARASI` | varchar | 21 | Doküman izleme numarası ‡ |
| `SEVKIYAT_TURU` | varchar | 13 | Sevkiyat türü ‡ |
| `TASIYICI_KODU` | varchar | 13 | Taşıyıcı kodu ‡ |
| `PAKET_KOLI_NO` | varchar | 65 | Paket koli numarası ‡ |
| `HIZMET_ACIKLAMASI` | varchar | 51 | Hizmet açıklaması ‡ |
| `SATIR_NET_TUTARI` | decimal(18 |  | Satır net tutarı ‡ |
| `SATIS_ELEMANI_KODU_SATIR` | varchar | 25 | Satış elemanı kodu (satır) ‡ |
| `SATIS_ELEMANI_ADI_SATIR` | varchar | 51 | Satış elemanı adı (satır) ‡ |
| `ISLEM_DVZ_TURU` | varchar | 6 | İşlem dövizi türü ‡ |
| `ISLEM_DVZ_BIRIM_FIYATI` | float |  | Birim fiyatı (İD) ‡ |
| `ISLEM_DVZ_TUTARI` | float |  | Tutarı (İD) ‡ |
| `ISLEM_DVZ_NET_ALIM_TUTARI` | float |  | Net alım tutarı (İD) ‡ |
| `AYNO` | varchar | 2 | Ay numarası ‡ |
| `YIL` | int |  | Yıl ‡ |
| `PROJE_KODU_SATIR` | varchar | 101 | Proje kodu (satır) ‡ |
| `PROJE_ADI_SATIR` | varchar | 101 | Proje adı (satır) ‡ |
| `PROJE_KODU_GENEL` | varchar | 101 | Proje kodu (genel) ‡ |
| `PROJE_ADI_GENEL` | varchar | 101 | Proje adı (genel) ‡ |
| `PROJE_OZEL_KODU_GENEL` | varchar | 11 | Proje özel kodu (genel) ‡ |
| `PROJE_YETKI_KODU_GENEL` | varchar | 11 | Proje yetki kodu (genel) ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Masraf merkezi kodu ‡ |
| `TICARI_ISLEM_GRUBU` | varchar | 17 | Ticari işlem grubu ‡ |
| `MARKA_KODU` | varchar | 25 | Marka kodu ‡ |
| `MARKA_ACIKLAMASI` | varchar | 51 | Marka açıklaması ‡ |
| `BIRIM_NET_HACIM` | float |  | Birim net hacim ‡ |
| `BIRIM_NET_AGIRLIK` | float |  | Birim net ağırlık ‡ |
| `BIRIM_BRUT_HACIM` | float |  | Birim brüt hacim ‡ |
| `BIRIM_BRUT_AGIRLIK` | float |  | Birim brüt ağırlık ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Masraf merkezi açıklaması ‡ |
| `MUHASEBE_KODU` | varchar | 101 | Muhasebe kodu ‡ |
| `MUHASEBE_HESABI` | varchar | 101 | Muhasebe hesabı ‡ |


## LV_XXX_XX_PURCHASE_INV_TRX

Alış faturası satırları; cari, malzeme ve ithalat bilgileriyle ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FATURA_NO` | varchar | 17 | Fatura numarası ‡ |
| `TARIH` | datetime |  | Tarih ‡ |
| `BELGE_NO` | varchar | 33 | Belge numarası ‡ |
| `FATURA_TURU` | varchar | 50 | Fatura türü ‡ |
| `FATURA_TURU_NO` | smallint |  | Fatura türü numarası ‡ |
| `IRSALIYE_NO` | varchar | 17 | İrsaliye numarası ‡ |
| `ISYERI` | varchar | 61 | İşyeri ‡ |
| `ISYERI_NO` | smallint |  | İşyeri numarası ‡ |
| `BOLUM` | varchar | 61 | Bölüm ‡ |
| `BOLUM_NO` | smallint |  | Bölüm numarası ‡ |
| `FABRIKA` | varchar | 51 | Fabrika ‡ |
| `AMBAR` | varchar | 51 | Ambar ‡ |
| `FATURA_OZEL_KODU` | varchar | 11 | Fatura özel kodu ‡ |
| `FATURA_YETKI_KODU` | varchar | 11 | Fatura yetki kodu ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Satış elemanı kodu ‡ |
| `SATIS_ELEMANI_ADI` | varchar | 51 | Satış elemanı adı ‡ |
| `ODEME_PLANI_KODU` | varchar | 17 | Ödeme planı kodu ‡ |
| `ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Ödeme planı açıklaması ‡ |
| `TICARI_ISLEM_GRUP_KODU` | varchar | 17 | Ticari işlem grup kodu ‡ |
| `TICARI_ISLEM_GRUP_ACIKLAMASI` | varchar | 51 | Ticari işlem grup açıklaması ‡ |
| `CARI_HESAP_KODU` | varchar | 17 | Cari hesap kodu ‡ |
| `CARI_HESAP_UNVANI` | varchar | 201 | Cari hesap unvanı ‡ |
| `CARI_HESAP_VERGI_DAIRESI` | varchar | 31 | Cari hesap vergi dairesi ‡ |
| `CARI_HESAP_VERGI_NUMARASI` | varchar | 16 | Cari hesap vergi numarası ‡ |
| `CARI_OZEL_KODU` | varchar | 11 | Cari özel kodu ‡ |
| `CARI_YETKI_KODU` | varchar | 11 | Cari yetki kodu ‡ |
| `CARI_OZEL_KODU2` | varchar | 11 | Cari özel kodu 2 ‡ |
| `CARI_OZEL_KODU3` | varchar | 11 | Cari özel kodu 3 ‡ |
| `CARI_OZEL_KODU4` | varchar | 11 | Cari özel kodu 4 ‡ |
| `CARI_OZEL_KODU5` | varchar | 11 | Cari özel kodu 5 ‡ |
| `CARI_SEHIR` | varchar | 21 | Cari şehir ‡ |
| `CARI_ULKE` | varchar | 41 | Cari ülke ‡ |
| `SATIR_TURU` | varchar | 50 | Satır türü ‡ |
| `MALZEME_KODU` | varchar | 25 | Malzeme kodu ‡ |
| `MALZEME_ACIKLAMASI` | varchar | 51 | Malzeme açıklaması ‡ |
| `MALZEME_ACIKLAMASI2` | varchar | 201 | Malzeme açıklaması 2 ‡ |
| `MALZEME_OZEL_KODU` | varchar | 11 | Malzeme özel kodu ‡ |
| `MALZEME_OZEL_KODU2` | varchar | 11 | Malzeme özel kodu 2 ‡ |
| `MALZEME_OZEL_KODU3` | varchar | 11 | Malzeme özel kodu 3 ‡ |
| `MALZEME_OZEL_KODU4` | varchar | 11 | Malzeme özel kodu 4 ‡ |
| `MALZEME_OZEL_KODU5` | varchar | 11 | Malzeme özel kodu 5 ‡ |
| `MIKTAR` | float |  | Miktar ‡ |
| `BIRIM_KODU` | varchar | 11 | Birim kodu ‡ |
| `BIRIM_SETI_KODU` | varchar | 25 | Birim seti kodu ‡ |
| `NET_ALIM_MIKTAR` | float |  | Net alım miktar ‡ |
| `DURUM` | varchar | 50 | Durum ‡ |
| `STOK_GRUP_KODU` | varchar | 41 | Stok grup kodu ‡ |
| `STOK_GRUP_ADI` | varchar | 41 | Stok grup adı ‡ |
| `BIRIM_FIYAT` | float |  | Birim fiyat ‡ |
| `TUTAR` | float |  | Tutar ‡ |
| `INDIRIM` | decimal(38 |  | İndirim ‡ |
| `PROMOSYON` | float |  | Promosyon ‡ |
| `MASRAF` | decimal(38 |  | Masraf ‡ |
| `KDV_ORANI` | float |  | KDV oranı ‡ |
| `SATIR_NET_TUTARI` | float |  | Satır net tutarı ‡ |
| `NET_ALIM_TUTARI` | float |  | Net alım tutarı ‡ |
| `KDV_MATRAHI` | float |  | KDV matrahı ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Raporlama dövizi kuru ‡ |
| `RD_BIRIM_FIYATI` | float |  | Birim fiyatı (RD) ‡ |
| `RD_TUTARI` | float |  | Tutarı (RD) ‡ |
| `RD_NET_SATIR_TUTARI` | float |  | Net satır tutarı (RD) ‡ |
| `RD_NET_ALIM_TUTARI` | float |  | Net alım tutarı (RD) ‡ |
| `ISLEM_DVZ_TURU` | varchar | 6 | İşlem dövizi türü ‡ |
| `ISLEM_DVZ_BIRIM_FIYATI` | float |  | Birim fiyatı (İD) ‡ |
| `ISLEM_DVZ_TUTAR` | float |  | Tutar (İD) ‡ |
| `ISLEM_DVZ_NET_ALIM_TUTARI` | float |  | Net alım tutarı (İD) ‡ |
| `CEVRIM_KATSYISI_2` | float |  | Çevrim katsayısı 2 ‡ |
| `SATIR_OZEL_KODU` | varchar | 17 | Satır özel kodu ‡ |
| `SATIR_OZEL_KODU2` | varchar | 41 | Satır özel kodu 2 ‡ |
| `SATIR_OZEL_KODU_ACIKLAMASI` | varchar | 41 | Satır özel kodu açıklaması ‡ |
| `FATURA_TIPI` | varchar | 50 | Fatura tipi ‡ |
| `E_FATURA_STATU` | varchar | 100 | E-fatura statüsü ‡ |
| `TESLIMAT_KODU` | varchar | 11 | Teslimat kodu ‡ |
| `TESLIMAT_ACIKLAMASI` | varchar | 41 | Teslimat açıklaması ‡ |
| `CIKIS_IZLEME_NUMARASI` | varchar | 25 | Çıkış izleme numarası ‡ |
| `SIPARIS_FIS_NO` | varchar | 17 | Sipariş fiş numarası ‡ |
| `SIPARIS_FIS_TARIHI` | datetime |  | Sipariş fiş tarihi ‡ |
| `SATIR_ODEME_PLANI_KODU` | varchar | 17 | Satır ödeme planı kodu ‡ |
| `SATIR_ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Satır ödeme planı açıklaması ‡ |
| `EK_VERGI_ORANI` | float |  | Ek vergi oranı ‡ |
| `EK_VERGI_TUTARI` | float |  | Ek vergi tutarı ‡ |
| `HESAPLANAN_EK_VERGI` | float |  | Hesaplanan ek vergi ‡ |
| `EK_VERGI_MALIYETI` | float |  | Ek vergi maliyeti ‡ |
| `EK_VERGI_IADE_MALIYETI` | float |  | Ek vergi iade maliyeti ‡ |
| `RD_EK_VERGI_MALIYETI` | float |  | Ek vergi maliyeti (RD) ‡ |
| `RD_EK_VERGI_IADE_MALIYETI` | float |  | Ek vergi iade maliyeti (RD) ‡ |
| `IADE_ISLEMI_MALIYET_TURU` | varchar | 50 | İade işlemi maliyet türü ‡ |
| `IADE_MALIYETI` | float |  | İade maliyeti ‡ |
| `DOVIZLI_IADE_MALIYETI` | float |  | Dövizli iade maliyeti ‡ |
| `CIKIS_MALIYETI` | float |  | Çıkış maliyeti ‡ |
| `DOVIZLI_CIKIS_MALIYETI` | float |  | Dövizli çıkış maliyeti ‡ |
| `IADE_MIKTARI` | float |  | İade miktarı ‡ |
| `SEVKIYAT_HESABI_KODU` | varchar | 17 | Sevkiyat hesabı kodu ‡ |
| `SEVKIYAT_HESABI_UNVANI` | varchar | 201 | Sevkiyat hesabı unvanı ‡ |
| `SEVKIYAT_ADRESI_KODU` | varchar | 25 | Sevkiyat adresi kodu ‡ |
| `SEVKIYAT_ADRESI_ACIKLAMASI` | varchar | 201 | Sevkiyat adresi açıklaması ‡ |
| `ACIKLAMA_1` | varchar | 51 | Açıklama 1 ‡ |
| `ACIKLAMA_2` | varchar | 51 | Açıklama 2 ‡ |
| `ACIKLAMA_3` | varchar | 51 | Açıklama 3 ‡ |
| `ACIKLAMA_4` | varchar | 51 | Açıklama 4 ‡ |
| `DOKUMAN_IZLEME_NUMARASI` | varchar | 21 | Doküman izleme numarası ‡ |
| `SEVKIYAT_TURU` | varchar | 13 | Sevkiyat türü ‡ |
| `SEVKIYAT_TURU_ACIKLAMASI` | varchar | 51 | Sevkiyat türü açıklaması ‡ |
| `TASIYICI_KODU` | varchar | 13 | Taşıyıcı kodu ‡ |
| `TASIYICI_ACIKLAMASI` | varchar | 51 | Taşıyıcı açıklaması ‡ |
| `PAKET_KOLI_NO` | varchar | 65 | Paket koli numarası ‡ |
| `ITH_GENEL_OPERASYON_FIS_TIPI` | varchar | 100 | İthalat genel operasyon fiş tipi ‡ |
| `ITH_OPERASYON_DOSYA_KODU` | varchar | 25 | İthalat operasyon dosya kodu ‡ |
| `ITH_OPERASYON_DOSYA_ADI` | varchar | 51 | İthalat operasyon dosya adı ‡ |
| `ITH_GENEL_ULKE_TIPI` | smallint |  | İthalat genel ülke tipi ‡ |
| `ITH_GENEL_ULKE_KODU` | varchar | 13 | İthalat genel ülke kodu ‡ |
| `ITH_GENEL_ULKE_ADI` | varchar | 41 | İthalat genel ülke adı ‡ |
| `ITH_GENEL_ODEME_TIPI_KODU` | varchar | 13 | İthalat genel ödeme tipi kodu ‡ |
| `ITH_GENEL_ODEME_TIPI_ADI` | varchar | 51 | İthalat genel ödeme tipi adı ‡ |
| `ITH_GENEL_GUMRUK_KODU` | int |  | İthalat genel gümrük kodu ‡ |
| `ITH_GENEL_GUMRUK_ADI` | int |  | İthalat genel gümrük adı ‡ |
| `ITH_GUMRUK_BYN_NO` | varchar | 25 | İthalat gümrük beyanname numarası ‡ |
| `ITH_GUMRUK_BYN_TARIHI` | datetime |  | İthalat gümrük beyanname tarihi ‡ |
| `ITH_GENEL_ARAC_PLAKASI` | varchar | 25 | İthalat genel araç plakası ‡ |
| `ITH_GENEL_SONUC_TARIHI` | int |  | İthalat genel sonuç tarihi ‡ |
| `ITH_GENEL_TESLIM_KODU` | varchar | 13 | İthalat genel teslim kodu ‡ |
| `ITH_GENEL_TESLIM_ADI` | varchar | 51 | İthalat genel teslim adı ‡ |
| `ITH_YUKLEME_ACENTASI_KODU` | varchar | 13 | İthalat yükleme acentesi kodu ‡ |
| `ITH_YUKLEME_ACENTASI_ADI` | varchar | 51 | İthalat yükleme acentesi adı ‡ |
| `ITH_GENEL_NAKLIYE_TUTARI` | float |  | İthalat genel nakliye tutarı ‡ |
| `ITH_GENEL_SIGORTA_TUTARI` | float |  | İthalat genel sigorta tutarı ‡ |
| `ITH_SATIR_GUMRUK_KODU` | int |  | İthalat satır gümrük kodu ‡ |
| `ITH_SATIR_GUMRUK_ADI` | int |  | İthalat satır gümrük adı ‡ |
| `ITH_SATIR_EXIM_KREDI_KODU` | varchar | 25 | İthalat satır Eximbank kredi kodu ‡ |
| `ITH_SATIR_EXIM_KREDI_ADI` | varchar | 51 | İthalat satır Eximbank kredi adı ‡ |
| `ITH_SATIR_GUMRUK_BYN_NO` | varchar | 25 | İthalat satır gümrük beyanname numarası ‡ |
| `ITH_SATIR_GUMRUK_BYN_TARIHI` | datetime |  | İthalat satır gümrük beyanname tarihi ‡ |
| `ITH_SATIR_EXIMBANK_PARITESI` | float |  | İthalat satır Eximbank paritesi ‡ |
| `ITH_SATIR_IPL_PARITESI` | float |  | İthalat satır IPL paritesi ‡ |
| `ITH_SATIR_HEDEF_ULKE_TIPI` | smallint |  | İthalat satır hedef ülke tipi ‡ |
| `ITH_SATIR_HEDEF_ULKE_KODU` | varchar | 13 | İthalat satır hedef ülke kodu ‡ |
| `ITH_SATIR_HEDEF_ULKE_ADI` | varchar | 41 | İthalat satır hedef ülke adı ‡ |
| `ITH_SATIR_CIF_BEDELI` | float |  | İthalat satır CIF bedeli ‡ |
| `SATIR_ACIKLAMA` | varchar | 251 | Satır açıklaması ‡ |
| `MUHASEBE_KODU` | varchar | 101 | Muhasebe kodu ‡ |
| `MUHASEBE_ADI` | varchar | 101 | Muhasebe adı ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Masraf merkezi kodu ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Masraf merkezi açıklaması ‡ |
| `PROJE_KODU_GENEL` | varchar | 101 | Proje kodu (genel) ‡ |
| `PROJE_ADI_GENEL` | varchar | 101 | Proje adı (genel) ‡ |
| `PROJE_OZEL_KODU_GENEL` | varchar | 11 | Proje özel kodu (genel) ‡ |
| `PROJE_YETKI_KODU_GENEL` | varchar | 11 | Proje yetki kodu (genel) ‡ |
| `PROJE_BASLANGIC_TARIHI_GENEL` | datetime |  | Proje başlangıç tarihi (genel) ‡ |
| `PROJE_BITIS_TARIHI_GENEL` | datetime |  | Proje bitiş tarihi (genel) ‡ |
| `PROJE_SORUMLUSU_GENEL` | varchar | 81 | Proje sorumlusu (genel) ‡ |
| `VARYANT_KODU` | varchar | 25 | Varyant kodu ‡ |
| `VARYANT_ADI` | varchar | 51 | Varyant adı ‡ |
| `PROJE_KODU` | varchar | 101 | Proje kodu ‡ |
| `PROJE_ADI` | varchar | 101 | Proje adı ‡ |


## LV_XXX_ORDER_ITEMS

Siparişlerin malzeme satırları; bağlı kart ve fiş alanlarıyla birlikte ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD` | int |  | Dönem numarası ‡ |
| `CLASS_ACTIVE` | smallint |  | Malzeme sınıfı: Malzeme Kartı Durumu (0: Aktif, 1: Pasif) ‡ |
| `CLASS_ACTIVE_ADI` | varchar | 35 | Malzeme sınıfı: Malzeme Kartı Durumu (metin karşılığı) ‡ |
| `CLASS_CARDTYPE` | smallint |  | Malzeme sınıfı: Malzeme Kartı Türü (1: (TM) Ticari Mal; 2: (KK) Karma Koli; 3: (DM) Depozitolu Mal; 4: (SK) Sabit Kıymet; 10: (HM) Hammadde; 11: (YM) Yarı Mamul; 12: (MM) Mamul; 13: (TK) Tüketim Malı; 20: (MS) Malzeme Sınıfı (Genel); 21: (MT) Malzeme Sınıfı (Tablolu)) ‡ |
| `CLASS_CARDTYPE_TIPI` | varchar | 49 | Malzeme sınıfı: Malzeme Kartı Türü (metin karşılığı) ‡ |
| `CLASS_CODE` | varchar | 25 | Malzeme sınıfı: Malzeme Kartı Kodu ‡ |
| `CLASS_NAME` | varchar | 51 | Malzeme sınıfı: Malzeme Kartı Açıklaması ‡ |
| `CLASS_STGRPCODE` | varchar | 25 | Malzeme sınıfı: Malzeme Grup Kodu ‡ |
| `CLASS_PRODUCERCODE` | varchar | 101 | Malzeme sınıfı: Üretici Kodu ‡ |
| `CLASS_SPECODE` | varchar | 11 | Malzeme sınıfı: Özel Kod ‡ |
| `CLASS_CYPHCODE` | varchar | 11 | Malzeme sınıfı: Yetki Kodu ‡ |
| `ITEMS_ACTIVE` | smallint |  | Malzeme: Malzeme Kartı Durumu (0: Aktif, 1: Pasif) ‡ |
| `ITEMS_ACTIVE_ADI` | varchar | 35 | Malzeme: Malzeme Kartı Durumu (metin karşılığı) ‡ |
| `ITEMS_CARDTYPE` | smallint |  | Malzeme: Malzeme Kartı Türü (1: (TM) Ticari Mal; 2: (KK) Karma Koli; 3: (DM) Depozitolu Mal; 4: (SK) Sabit Kıymet; 10: (HM) Hammadde; 11: (YM) Yarı Mamul; 12: (MM) Mamul; 13: (TK) Tüketim Malı; 20: (MS) Malzeme Sınıfı (Genel); 21: (MT) Malzeme Sınıfı (Tablolu)) ‡ |
| `ITEMS_MALZEME_TIPI` | varchar | 49 | Malzeme: kart türü adı ‡ |
| `ITEMS_CODE` | varchar | 25 | Malzeme: Malzeme Kartı Kodu ‡ |
| `ITEMS_NAME` | varchar | 51 | Malzeme: Malzeme Kartı Açıklaması ‡ |
| `ITEMS_STGRPCODE` | varchar | 25 | Malzeme: Malzeme Grup Kodu ‡ |
| `ITEMS_PRODUCERCODE` | varchar | 101 | Malzeme: Üretici Kodu ‡ |
| `ITEMS_SPECODE` | varchar | 11 | Malzeme: Özel Kod ‡ |
| `ITEMS_CYPHCODE` | varchar | 11 | Malzeme: Yetki Kodu ‡ |
| `ITEMS_TRACKTYPE` | smallint |  | Malzeme: İzleme Yöntemi (0: İzleme Yapılmayacak, 1- Lot Numarasına Göre, 2- Seri Numarasına Göre) ‡ |
| `ITEMS_IZLEME_TURU` | varchar | 41 | Malzeme: izleme türü adı ‡ |
| `UNITSETF_CODE` | varchar | 25 | Birim seti: Birim seti kodu ‡ |
| `UNITSETF_NAME` | varchar | 51 | Birim seti: Birim seti açıklaması ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Birim seti: Özel Kod ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Birim seti: Yetki Kodu ‡ |
| `UNITSETL_CODE` | varchar | 11 | Birim: Birim kodu ‡ |
| `UNITSETL_NAME` | varchar | 51 | Birim: Birim açıklaması ‡ |
| `ITMUNITA_2_KATSAYI` | float |  | 2. birimin çevrim katsayısı ‡ |
| `UNITSETL_2_CODE` | varchar | 11 | 2. birim: Birim kodu ‡ |
| `UNITSETL_2_NAME` | varchar | 51 | 2. birim: Birim açıklaması ‡ |
| `ITMUNITA_3_KATSAYI` | float |  | 3. birimin çevrim katsayısı ‡ |
| `UNITSETL_3_CODE` | varchar | 11 | 3. birim: Birim kodu ‡ |
| `UNITSETL_3_NAME` | varchar | 51 | 3. birim: Birim açıklaması ‡ |
| `ITMUNITA_LINENR` | smallint |  | Malzeme birimi: Satır Numarası ‡ |
| `ITMUNITA_BARCODE` | varchar | 101 | Malzeme birimi: Barkod ‡ |
| `ITMUNITA_WIDTH` | float |  | Malzeme birimi: Genişlik ‡ |
| `WIDTH_CODE` | varchar | 11 | En ölçüsünün birim kodu ‡ |
| `ITMUNITA_LENGTH` | float |  | Malzeme birimi: Uzunluk ‡ |
| `LENGTH_CODE` | varchar | 11 | Boy ölçüsünün birim kodu ‡ |
| `ITMUNITA_HEIGHT` | float |  | Malzeme birimi: Yükseklik ‡ |
| `HEIGHT_CODE` | varchar | 11 | Yükseklik ölçüsünün birim kodu ‡ |
| `ITMUNITA_AREA` | float |  | Malzeme birimi: Alan ‡ |
| `AREA_CODE` | varchar | 11 | Alan ölçüsünün birim kodu ‡ |
| `ITMUNITA_VOLUME_` | float |  | Malzeme birimi: Hacim ‡ |
| `VOLUME_CODE` | varchar | 11 | Hacim ölçüsünün birim kodu ‡ |
| `ITMUNITA_GROSSVOLUME` | float |  | Malzeme birimi: Brüt Hacim ‡ |
| `GROSSVOLUME_CODE` | varchar | 11 | Brüt hacim ölçüsünün birim kodu ‡ |
| `ITMUNITA_WEIGHT` | float |  | Malzeme birimi: Ağırlık ‡ |
| `WEIGHT_CODE` | varchar | 11 | Ağırlık ölçüsünün birim kodu ‡ |
| `ITMUNITA_GROSSWEIGHT` | float |  | Malzeme birimi: Brüt Ağırlık ‡ |
| `GROSSWEIGHT_CODE` | varchar | 11 | Brüt ağırlık ölçüsünün birim kodu ‡ |
| `ITMUNITA_CONVFACT1` | float |  | Malzeme birimi: Çevrim Katsayısı ‡ |
| `ITMUNITA_CONVFACT2` | float |  | Malzeme birimi: Çevrim Katsayısı ‡ |
| `ORFLINE_LOGICALREF` | int |  | Sipariş satırı: Kayıt numarası ‡ |
| `ORFLINE_LINETYPE` | smallint |  | Sipariş satırı: Satır türü (0: Malzeme satırı; 1: Promosyon; 2: İndirim; 3: Masraf; 4: Hizmet; 5: Depozito; 6: Karma koli satırı; 7: Karma koli detayı; 8: Sabit kıymet satırı) ‡ |
| `ORFLINE_SATIR_TURU` | varchar | 39 | Sipariş satırı: satır türü adı ‡ |
| `ORFLINE_PREVLINEREF` | int |  | Sipariş satırı: Üst Malzeme Sınıfı Satır Referansı ‡ |
| `ORFLINE_PREVLINENO` | smallint |  | Sipariş satırı: Üst Malzeme Sınıfı Satır Numarası ‡ |
| `ORFLINE_TRCODE` | smallint |  | Sipariş satırı: Fiş Türü (1: Alınan siparişler; 2: Verilen siparişler) ‡ |
| `ORFLINE_DATE_` | datetime |  | Sipariş satırı: Tarih ‡ |
| `ORFLINE_YEAR` | int |  | Sipariş satırı tarihinden yıl ‡ |
| `ORFLINE_HALF` | int |  | Sipariş satırı tarihinden yarıyıl ‡ |
| `ORFLINE_QUARTER` | int |  | Sipariş satırı tarihinden çeyrek ‡ |
| `ORFLINE_MONTH` | int |  | Sipariş satırı tarihinden ay ‡ |
| `ORFLINE_WEEK` | int |  | Sipariş satırı tarihinden hafta ‡ |
| `ORFLINE_DAY` | int |  | Sipariş satırı tarihinden gün ‡ |
| `ORFLINE_TIME_` | int |  | Sipariş satırı: Zaman ‡ |
| `ORFLINE_GLOBTRANS` | smallint |  | Sipariş satırı: İndirim / Masraf ve Promosyon Satırları (0: Satır; 1: Genel) ‡ |
| `ORFLINE_SOURCEINDEX` | smallint |  | Sipariş satırı: Ambar Numarası ‡ |
| `ORFLINE_SOURCECOSTGRP` | smallint |  | Sipariş satırı: Ambar maliyet grubu ‡ |
| `ORFLINE_ORDFICHEREF` | int |  | Sipariş satırı: Sipariş fişi referansı ‡ |
| `ORFLINE_LINENO_` | smallint |  | Sipariş satırı: Satır Numarası ‡ |
| `ORFLINE_CLIENTREF` | int |  | Sipariş satırı: Cari Hesap referansı ‡ |
| `ORFLINE_SPECODE` | varchar | 17 | Sipariş satırı: Özel Kod ‡ |
| `ORFLINE_DELVRYCODE` | varchar | 11 | Sipariş satırı: Teslimat Kodu ‡ |
| `ORFLINE_INPUT_AMOUNT` | float |  | Sipariş satırı: Miktar (girişlerde) ‡ |
| `ORFLINE_OUTPUT_AMOUNT` | float |  | Sipariş satırı: Miktar (çıkışlarda) ‡ |
| `ORFLINE_INPUT_PRICE` | float |  | Sipariş satırı: Fiyat (girişlerde) ‡ |
| `ORFLINE_OUTPUT_PRICE` | float |  | Sipariş satırı: Fiyat (çıkışlarda) ‡ |
| `ORFLINE_INPUT_TOTAL` | float |  | Sipariş satırı: Toplam (girişlerde) ‡ |
| `ORFLINE_OUTPUT_TOTAL` | float |  | Sipariş satırı: Toplam (çıkışlarda) ‡ |
| `ORFLINE_PRCURR` | smallint |  | Sipariş satırı: Fiyatlandırma dövizi kuru ‡ |
| `ORFLINE_INPUT_PRPRICE` | float |  | Sipariş satırı: Fiyat (Fiyatlandırma dövizi) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_PRPRICE` | float |  | Sipariş satırı: Fiyat (Fiyatlandırma dövizi) (çıkışlarda) ‡ |
| `ORFLINE_TRCURR` | smallint |  | Sipariş satırı: İD Türü ‡ |
| `ORFLINE_TRRATE` | float |  | Sipariş satırı: İşlem dövizi kuru ‡ |
| `ORFLINE_REPORTRATE` | float |  | Sipariş satırı: Fiyat (Raporlama dövizi) ‡ |
| `ORFLINE_INPUT_DISTCOST` | float |  | Sipariş satırı: Satıra Dağıtılan Maliyet (Karma Koli) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_DISTCOST` | float |  | Sipariş satırı: Satıra Dağıtılan Maliyet (Karma Koli) (çıkışlarda) ‡ |
| `ORFLINE_INPUT_DISTDISC` | float |  | Sipariş satırı: Satıra Dağıtılan İndirim (Karma Koli) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_DISTDISC` | float |  | Sipariş satırı: Satıra Dağıtılan İndirim (Karma Koli) (çıkışlarda) ‡ |
| `ORFLINE_INPUT_DISTEXP` | float |  | Sipariş satırı: Satıra Dağıtılan Masraf (Karma Koli) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_DISTEXP` | float |  | Sipariş satırı: Satıra Dağıtılan Masraf (Karma Koli) (çıkışlarda) ‡ |
| `ORFLINE_INPUT_DISTPROM` | float |  | Sipariş satırı: Satıra Dağıtılan Promosyon (Karma Koli) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_DISTPROM` | float |  | Sipariş satırı: Satıra Dağıtılan Promosyon (Karma Koli) (çıkışlarda) ‡ |
| `ORFLINE_DISCPER` | float |  | Sipariş satırı: İndirim yüzdesi ‡ |
| `ORFLINE_LINEEXP` | varchar | 251 | Sipariş satırı: Satır Açıklaması ‡ |
| `ORFLINE_UOMREF` | int |  | Sipariş satırı: Birim referansı ‡ |
| `ORFLINE_USREF` | int |  | Sipariş satırı: Birim Seti Referansı ‡ |
| `ORFLINE_UINFO1` | float |  | Sipariş satırı: Çevrim Katsayısı ‡ |
| `ORFLINE_UINFO2` | float |  | Sipariş satırı: Çevrim Katsayısı ‡ |
| `ORFLINE_VATINC` | smallint |  | Sipariş satırı: KDV dahil / hariç ‡ |
| `ORFLINE_VAT` | float |  | Sipariş satırı: KDV ‡ |
| `ORFLINE_INPUT_VATAMNT` | float |  | Sipariş satırı: Net KDV Tutarı (girişlerde) ‡ |
| `ORFLINE_OUTPUT_VATAMNT` | float |  | Sipariş satırı: Net KDV Tutarı (çıkışlarda) ‡ |
| `ORFLINE_INPUT_VATMATRAH` | float |  | Sipariş satırı: KDV matrahı (girişlerde) ‡ |
| `ORFLINE_OUTPUT_VATMATRAH` | float |  | Sipariş satırı: KDV matrahı (çıkışlarda) ‡ |
| `ORFLINE_CANCELLED` | smallint |  | Sipariş satırı: İptal Edilmiş ‡ |
| `ORFLINE_INPUT_LINENET` | float |  | Sipariş satırı: Net Satır Toplamı (girişlerde) ‡ |
| `ORFLINE_OUTPUT_LINENET` | float |  | Sipariş satırı: Net Satır Toplamı (çıkışlarda) ‡ |
| `ORFICHE_TRCODE` | smallint |  | Sipariş: Fiş Türü (1: Alınan siparişler; 2: Verilen siparişler) ‡ |
| `ORFICHE_TRCODE_ADI` | varchar | 45 | Sipariş: Fiş Türü (metin karşılığı) ‡ |
| `ORFICHE_FICHENO` | varchar | 17 | Sipariş: Fiş Numarası ‡ |
| `ORFICHE_DATE_` | datetime |  | Sipariş: Tarih ‡ |
| `ORFICHE_TIME_` | int |  | Sipariş: Zaman ‡ |
| `ORFICHE_DOCODE` | varchar | 33 | Sipariş: Belge Numarası ‡ |
| `ORFICHE_SPECODE` | varchar | 11 | Sipariş: Özel Kod ‡ |
| `ORFICHE_CYPHCODE` | varchar | 11 | Sipariş: Yetki Kodu ‡ |
| `ORFICHE_STATUS` | smallint |  | Sipariş: Onay bilgisi (1: Öneri, 2: Sevkedilemez, 4: Sevkedilebilir) ‡ |
| `ORFICHE_STATUS_ADI` | varchar | 35 | Sipariş: Onay bilgisi (metin karşılığı) ‡ |
| `FORFICHE_CLIENTREF` | int |  | Sipariş: Cari Hesap referansı ‡ |
| `ORFICHE_RECVREF` | int |  | Sipariş: Müşteri Cari Hesap Referansı ‡ |
| `ORFICHE_INPUT_ADDDISCOUNTS` | float |  | Sipariş: Ek İndirimler (girişlerde) ‡ |
| `ORFICHE_OUTPUT_ADDDISCOUNTS` | float |  | Sipariş: Ek İndirimler (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALDISCOUNTS` | float |  | Sipariş: Toplam İndirimler (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALDISCOUNTS` | float |  | Sipariş: Toplam İndirimler (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALDISCOUNTED` | float |  | Sipariş: İndirimler Satır Toplamı (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALDISCOUNTED` | float |  | Sipariş: İndirimler Satır Toplamı (çıkışlarda) ‡ |
| `ORFICHE_INPUT_ADDEXPENSES` | float |  | Sipariş: Ek Masraflar (girişlerde) ‡ |
| `ORFICHE_OUTPUT_ADDEXPENSES` | float |  | Sipariş: Ek Masraflar (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALEXPENSES` | float |  | Sipariş: Toplam Masraflar (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALEXPENSES` | float |  | Sipariş: Toplam Masraflar (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALPROMOTIONS` | float |  | Sipariş: Toplam Promosyonlar (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALPROMOTIONS` | float |  | Sipariş: Toplam Promosyonlar (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALVAT` | float |  | Sipariş: Toplam KDV (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALVAT` | float |  | Sipariş: Toplam KDV (çıkışlarda) ‡ |
| `ORFICHE_INPUT_GROSSTOTAL` | float |  | Sipariş: Toplam (girişlerde) ‡ |
| `ORFICHE_OUTPUT_GROSSTOTAL` | float |  | Sipariş: Toplam (çıkışlarda) ‡ |
| `ORFICHE_INPUT_NETTOTAL` | float |  | Sipariş: Net Toplam (girişlerde) ‡ |
| `ORFICHE_OUTPUT_NETTOTAL` | float |  | Sipariş: Net Toplam (çıkışlarda) ‡ |
| `ORFICHE_REPORTRATE` | float |  | Sipariş: RD Kuru ‡ |
| `ORFICHE_INPUT_REPORTNET` | float |  | Sipariş: RD Tutarı (girişlerde) ‡ |
| `ORFICHE_OUTPUT_REPORTNET` | float |  | Sipariş: RD Tutarı (çıkışlarda) ‡ |
| `ORFICHE_TRCURR` | smallint |  | Sipariş: İD Türü ‡ |
| `ORFICHE_TRRATE` | float |  | Sipariş: İşlem dövizi kuru ‡ |
| `ORFICHE_INPUT_TRNET` | float |  | Sipariş: İşlem dövizi tutarı (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TRNET` | float |  | Sipariş: İşlem dövizi tutarı (çıkışlarda) ‡ |
| `ORFICHE_CANCELLED` | smallint |  | Sipariş: İptal Edilmiş ‡ |
| `ORFICHE_CANCELLED_AÇIKLAMA` | varchar | 43 | Sipariş: İptal Edilmiş (metin karşılığı) ‡ |
| `SHIPINFO_CODE` | varchar | 25 | Sevkiyat adresi: Kod ‡ |
| `SHIPINFO_NAME` | varchar | 201 | Sevkiyat adresi: Açıklama ‡ |
| `SHIPINFO_SPECODE` | varchar | 11 | Sevkiyat adresi: Özel Kod ‡ |
| `SHIPINFO_CYPHCODE` | varchar | 11 | Sevkiyat adresi: Yetki Kodu ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Ambar: Numara ‡ |
| `CAPIWHOUSE_NAME` | varchar | 51 | Ambar: Ad/açıklama ‡ |
| `CAPIDIV_NR` | smallint |  | İşyeri: Numara ‡ |
| `CAPIDIV_NAME` | varchar | 61 | İşyeri: Ad/açıklama ‡ |
| `CAPIDEPT_NR` | smallint |  | Bölüm: Numara ‡ |
| `CAPIDEPT_NAME` | varchar | 61 | Bölüm: Ad/açıklama ‡ |
| `CLCARD_CODE` | varchar | 17 | Cari hesap: Cari Hesap Kodu ‡ |
| `CLCARD_DEFINITION_` | varchar | 201 | Cari hesap: Cari Hesap Ünvanı ‡ |
| `CLCARD_SPECODE` | varchar | 11 | Cari hesap: Özel Kod ‡ |
| `CLCARD_TAXOFFICE` | varchar | 31 | Cari hesap: Vergi dairesi ‡ |
| `CLCARD_TAXNR` | varchar | 16 | Cari hesap: Vergi numarası ‡ |
| `CLCARD_CYPHCODE` | varchar | 11 | Cari hesap: Yetki Kodu ‡ |
| `CLCARD_INCHARGE` | varchar | 41 | Cari hesap: İlgili ‡ |
| `CLCARD_ACTIVE` | smallint |  | Cari hesap: Durum (0: Kullanımda, 1: Kullanım dışı) ‡ |
| `CLCARD_ACTIVE_ADI` | varchar | 35 | Cari hesap: Durum (metin karşılığı) ‡ |
| `CLCARD_CITY` | varchar | 21 | Cari hesap: Şehir Açıklaması ‡ |
| `CLCARD_TRADINGGRP` | varchar | 17 | Cari hesap: Ticari İşlem Grubu ‡ |
| `CLCARD_CARDTYPE` | smallint |  | Cari hesap: Kart tipi (1: Alıcı, 2: Satıcı, 3: Alıcı+Satıcı) ‡ |
| `CLCARD_CARDTYPE_ADI` | varchar | 40 | Cari hesap: Kart tipi (metin karşılığı) ‡ |
| `PAYPLANS_CODE` | varchar | 17 | Ödeme planı: Ödeme planı kodu ‡ |
| `PAYPLANS_DEFINITION_` | varchar | 201 | Ödeme planı: Ödeme planı açıklaması ‡ |
| `PAYPLANS_SPECODE` | varchar | 11 | Ödeme planı: Özel Kod ‡ |
| `PAYPLANS_CYPHCODE` | varchar | 11 | Ödeme planı: Yetki Kodu ‡ |
| `PROJECT_CODE` | varchar | 101 | Proje: Proje kodu ‡ |
| `PROJECT_NAME` | varchar | 101 | Proje: Proje açıklaması ‡ |
| `EMCENTER_CODE` | varchar | 101 | Masraf merkezi: Genel gider kodu ‡ |
| `EMCENTER_DEFINITION_` | varchar | 101 | Masraf merkezi: Genel gider açıklaması ‡ |
| `SLSMAN_CODE` | varchar | 25 | Satış elemanı: Satış Temsilcisi Kodu ‡ |
| `SLSMAN_DEFINITION_` | varchar | 51 | Satış elemanı: Satış Temsilcisi Açıklaması ‡ |


## LV_XXX_ORDER_SERVICE

Siparişlerin hizmet satırları; bağlı kart ve fiş alanlarıyla birlikte ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD` | int |  | Dönem numarası ‡ |
| `SRVCARD_ACTIVE` | smallint |  | Hizmet kartı: 0: Kullanımda, 1: Kullanım dışı ‡ |
| `SRVCARD_ACTIVE_ADI` | varchar | 35 | Hizmet kartı: 0: Kullanımda, 1: Kullanım dışı (metin karşılığı) ‡ |
| `SRVCARD_CARDTYPE` | smallint |  | Hizmet kartı: Kart tipi (1: Alınan hizmet kartları, 2: Verilen hizmet kartları) ‡ |
| `SRVCARD_CODE` | varchar | 25 | Hizmet kartı: Hizmet Kartı Kodu ‡ |
| `SRVCARD_DEFINITION_` | varchar | 51 | Hizmet kartı: Hizmet Kartı Açıklaması ‡ |
| `SRVCARD_SPECODE` | varchar | 11 | Hizmet kartı: Özel Kod ‡ |
| `SRVCARD_CYPHCODE` | varchar | 11 | Hizmet kartı: Yetki Kodu ‡ |
| `UNITSETF_CODE` | varchar | 25 | Birim seti: Birim seti kodu ‡ |
| `UNITSETF_NAME` | varchar | 51 | Birim seti: Birim seti açıklaması ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Birim seti: Özel Kod ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Birim seti: Yetki Kodu ‡ |
| `UNITSETL_CODE` | varchar | 11 | Birim: Birim kodu ‡ |
| `UNITSETL_NAME` | varchar | 51 | Birim: Birim açıklaması ‡ |
| `UNITSETL_2_CODE` | varchar | 11 | 2. birim: Birim kodu ‡ |
| `UNITSETL_2_NAME` | varchar | 51 | 2. birim: Birim açıklaması ‡ |
| `UNITSETL_3_CODE` | varchar | 11 | 3. birim: Birim kodu ‡ |
| `UNITSETL_3_NAME` | varchar | 51 | 3. birim: Birim açıklaması ‡ |
| `SRVUNITA_LINENR` | smallint |  | Hizmet birimi: Satır Numarası ‡ |
| `ORFLINE_LOGICALREF` | int |  | Sipariş satırı: Kayıt numarası ‡ |
| `ORFLINE_LINETYPE` | smallint |  | Sipariş satırı: Satır türü (0: Malzeme satırı; 1: Promosyon; 2: İndirim; 3: Masraf; 4: Hizmet; 5: Depozito; 6: Karma koli satırı; 7: Karma koli detayı; 8: Sabit kıymet satırı) ‡ |
| `ORFLINE_SATIR_TURU` | varchar | 39 | Sipariş satırı: satır türü adı ‡ |
| `ORFLINE_PREVLINEREF` | int |  | Sipariş satırı: Üst Malzeme Sınıfı Satır Referansı ‡ |
| `ORFLINE_PREVLINENO` | smallint |  | Sipariş satırı: Üst Malzeme Sınıfı Satır Numarası ‡ |
| `ORFLINE_TRCODE` | smallint |  | Sipariş satırı: Fiş Türü (1: Alınan siparişler; 2: Verilen siparişler) ‡ |
| `ORFLINE_DATE_` | datetime |  | Sipariş satırı: Tarih ‡ |
| `ORFLINE_YEAR` | int |  | Sipariş satırı tarihinden yıl ‡ |
| `ORFLINE_HALF` | int |  | Sipariş satırı tarihinden yarıyıl ‡ |
| `ORFLINE_QUARTER` | int |  | Sipariş satırı tarihinden çeyrek ‡ |
| `ORFLINE_MONTH` | int |  | Sipariş satırı tarihinden ay ‡ |
| `ORFLINE_WEEK` | int |  | Sipariş satırı tarihinden hafta ‡ |
| `ORFLINE_DAY` | int |  | Sipariş satırı tarihinden gün ‡ |
| `ORFLINE_TIME_` | int |  | Sipariş satırı: Zaman ‡ |
| `ORFLINE_GLOBTRANS` | smallint |  | Sipariş satırı: İndirim / Masraf ve Promosyon Satırları (0: Satır; 1: Genel) ‡ |
| `ORFLINE_SOURCEINDEX` | smallint |  | Sipariş satırı: Ambar Numarası ‡ |
| `ORFLINE_SOURCECOSTGRP` | smallint |  | Sipariş satırı: Ambar maliyet grubu ‡ |
| `ORFLINE_ORDFICHEREF` | int |  | Sipariş satırı: Sipariş fişi referansı ‡ |
| `ORFLINE_LINENO_` | smallint |  | Sipariş satırı: Satır Numarası ‡ |
| `ORFLINE_CLIENTREF` | int |  | Sipariş satırı: Cari Hesap referansı ‡ |
| `ORFLINE_SPECODE` | varchar | 17 | Sipariş satırı: Özel Kod ‡ |
| `ORFICHE_STATUS` | smallint |  | Sipariş: Onay bilgisi (1: Öneri, 2: Sevkedilemez, 4: Sevkedilebilir) ‡ |
| `ORFICHE_STATUS_ADI` | varchar | 35 | Sipariş: Onay bilgisi (metin karşılığı) ‡ |
| `ORFLINE_DELVRYCODE` | varchar | 11 | Sipariş satırı: Teslimat Kodu ‡ |
| `ORFLINE_INPUT_AMOUNT` | float |  | Sipariş satırı: Miktar (girişlerde) ‡ |
| `ORFLINE_OUTPUT_AMOUNT` | float |  | Sipariş satırı: Miktar (çıkışlarda) ‡ |
| `ORFLINE_INPUT_PRICE` | float |  | Sipariş satırı: Fiyat (girişlerde) ‡ |
| `ORFLINE_OUTPUT_PRICE` | float |  | Sipariş satırı: Fiyat (çıkışlarda) ‡ |
| `ORFLINE_INPUT_TOTAL` | float |  | Sipariş satırı: Toplam (girişlerde) ‡ |
| `ORFLINE_OUTPUT_TOTAL` | float |  | Sipariş satırı: Toplam (çıkışlarda) ‡ |
| `ORFLINE_PRCURR` | smallint |  | Sipariş satırı: Fiyatlandırma dövizi kuru ‡ |
| `ORFLINE_INPUT_PRPRICE` | float |  | Sipariş satırı: Fiyat (Fiyatlandırma dövizi) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_PRPRICE` | float |  | Sipariş satırı: Fiyat (Fiyatlandırma dövizi) (çıkışlarda) ‡ |
| `ORFLINE_TRCURR` | smallint |  | Sipariş satırı: İD Türü ‡ |
| `ORFLINE_TRRATE` | float |  | Sipariş satırı: İşlem dövizi kuru ‡ |
| `ORFLINE_REPORTRATE` | float |  | Sipariş satırı: Fiyat (Raporlama dövizi) ‡ |
| `ORFLINE_INPUT_DISTCOST` | float |  | Sipariş satırı: Satıra Dağıtılan Maliyet (Karma Koli) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_DISTCOST` | float |  | Sipariş satırı: Satıra Dağıtılan Maliyet (Karma Koli) (çıkışlarda) ‡ |
| `ORFLINE_INPUT_DISTDISC` | float |  | Sipariş satırı: Satıra Dağıtılan İndirim (Karma Koli) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_DISTDISC` | float |  | Sipariş satırı: Satıra Dağıtılan İndirim (Karma Koli) (çıkışlarda) ‡ |
| `ORFLINE_INPUT_DISTEXP` | float |  | Sipariş satırı: Satıra Dağıtılan Masraf (Karma Koli) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_DISTEXP` | float |  | Sipariş satırı: Satıra Dağıtılan Masraf (Karma Koli) (çıkışlarda) ‡ |
| `ORFLINE_INPUT_DISTPROM` | float |  | Sipariş satırı: Satıra Dağıtılan Promosyon (Karma Koli) (girişlerde) ‡ |
| `ORFLINE_OUTPUT_DISTPROM` | float |  | Sipariş satırı: Satıra Dağıtılan Promosyon (Karma Koli) (çıkışlarda) ‡ |
| `ORFLINE_DISCPER` | float |  | Sipariş satırı: İndirim yüzdesi ‡ |
| `ORFLINE_LINEEXP` | varchar | 251 | Sipariş satırı: Satır Açıklaması ‡ |
| `ORFLINE_UOMREF` | int |  | Sipariş satırı: Birim referansı ‡ |
| `ORFLINE_USREF` | int |  | Sipariş satırı: Birim Seti Referansı ‡ |
| `ORFLINE_UINFO1` | float |  | Sipariş satırı: Çevrim Katsayısı ‡ |
| `ORFLINE_UINFO2` | float |  | Sipariş satırı: Çevrim Katsayısı ‡ |
| `ORFLINE_VATINC` | smallint |  | Sipariş satırı: KDV dahil / hariç ‡ |
| `ORFLINE_VAT` | float |  | Sipariş satırı: KDV ‡ |
| `ORFLINE_INPUT_VATAMNT` | float |  | Sipariş satırı: Net KDV Tutarı (girişlerde) ‡ |
| `ORFLINE_OUTPUT_VATAMNT` | float |  | Sipariş satırı: Net KDV Tutarı (çıkışlarda) ‡ |
| `ORFLINE_INPUT_VATMATRAH` | float |  | Sipariş satırı: KDV matrahı (girişlerde) ‡ |
| `ORFLINE_OUTPUT_VATMATRAH` | float |  | Sipariş satırı: KDV matrahı (çıkışlarda) ‡ |
| `ORFLINE_CANCELLED` | smallint |  | Sipariş satırı: İptal Edilmiş ‡ |
| `ORFLINE_INPUT_LINENET` | float |  | Sipariş satırı: Net Satır Toplamı (girişlerde) ‡ |
| `ORFLINE_OUTPUT_LINENET` | float |  | Sipariş satırı: Net Satır Toplamı (çıkışlarda) ‡ |
| `ORFICHE_TRCODE` | smallint |  | Sipariş: Fiş Türü (1: Alınan siparişler; 2: Verilen siparişler) ‡ |
| `ORFICHE_TRCODE_ADI` | varchar | 45 | Sipariş: Fiş Türü (metin karşılığı) ‡ |
| `ORFICHE_FICHENO` | varchar | 17 | Sipariş: Fiş Numarası ‡ |
| `ORFICHE_DATE_` | datetime |  | Sipariş: Tarih ‡ |
| `ORFICHE_TIME_` | int |  | Sipariş: Zaman ‡ |
| `ORFICHE_DOCODE` | varchar | 33 | Sipariş: Belge Numarası ‡ |
| `ORFICHE_SPECODE` | varchar | 11 | Sipariş: Özel Kod ‡ |
| `ORFICHE_CYPHCODE` | varchar | 11 | Sipariş: Yetki Kodu ‡ |
| `FORFICHE_CLIENTREF` | int |  | Sipariş: Cari Hesap referansı ‡ |
| `ORFICHE_RECVREF` | int |  | Sipariş: Müşteri Cari Hesap Referansı ‡ |
| `ORFICHE_INPUT_ADDDISCOUNTS` | float |  | Sipariş: Ek İndirimler (girişlerde) ‡ |
| `ORFICHE_OUTPUT_ADDDISCOUNTS` | float |  | Sipariş: Ek İndirimler (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALDISCOUNTS` | float |  | Sipariş: Toplam İndirimler (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALDISCOUNTS` | float |  | Sipariş: Toplam İndirimler (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALDISCOUNTED` | float |  | Sipariş: İndirimler Satır Toplamı (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALDISCOUNTED` | float |  | Sipariş: İndirimler Satır Toplamı (çıkışlarda) ‡ |
| `ORFICHE_INPUT_ADDEXPENSES` | float |  | Sipariş: Ek Masraflar (girişlerde) ‡ |
| `ORFICHE_OUTPUT_ADDEXPENSES` | float |  | Sipariş: Ek Masraflar (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALEXPENSES` | float |  | Sipariş: Toplam Masraflar (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALEXPENSES` | float |  | Sipariş: Toplam Masraflar (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALPROMOTIONS` | float |  | Sipariş: Toplam Promosyonlar (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALPROMOTIONS` | float |  | Sipariş: Toplam Promosyonlar (çıkışlarda) ‡ |
| `ORFICHE_INPUT_TOTALVAT` | float |  | Sipariş: Toplam KDV (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TOTALVAT` | float |  | Sipariş: Toplam KDV (çıkışlarda) ‡ |
| `ORFICHE_INPUT_GROSSTOTAL` | float |  | Sipariş: Toplam (girişlerde) ‡ |
| `ORFICHE_OUTPUT_GROSSTOTAL` | float |  | Sipariş: Toplam (çıkışlarda) ‡ |
| `ORFICHE_INPUT_NETTOTAL` | float |  | Sipariş: Net Toplam (girişlerde) ‡ |
| `ORFICHE_OUTPUT_NETTOTAL` | float |  | Sipariş: Net Toplam (çıkışlarda) ‡ |
| `ORFICHE_REPORTRATE` | float |  | Sipariş: RD Kuru ‡ |
| `ORFICHE_INPUT_REPORTNET` | float |  | Sipariş: RD Tutarı (girişlerde) ‡ |
| `ORFICHE_OUTPUT_REPORTNET` | float |  | Sipariş: RD Tutarı (çıkışlarda) ‡ |
| `ORFICHE_TRCURR` | smallint |  | Sipariş: İD Türü ‡ |
| `ORFICHE_TRRATE` | float |  | Sipariş: İşlem dövizi kuru ‡ |
| `ORFICHE_INPUT_TRNET` | float |  | Sipariş: İşlem dövizi tutarı (girişlerde) ‡ |
| `ORFICHE_OUTPUT_TRNET` | float |  | Sipariş: İşlem dövizi tutarı (çıkışlarda) ‡ |
| `ORFICHE_CANCELLED` | smallint |  | Sipariş: İptal Edilmiş ‡ |
| `ORFICHE_CANCELLED_AÇIKLAMA` | varchar | 43 | Sipariş: İptal Edilmiş (metin karşılığı) ‡ |
| `SHIPINFO_CODE` | varchar | 25 | Sevkiyat adresi: Kod ‡ |
| `SHIPINFO_NAME` | varchar | 201 | Sevkiyat adresi: Açıklama ‡ |
| `SHIPINFO_SPECODE` | varchar | 11 | Sevkiyat adresi: Özel Kod ‡ |
| `SHIPINFO_CYPHCODE` | varchar | 11 | Sevkiyat adresi: Yetki Kodu ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Ambar: Numara ‡ |
| `CAPIWHOUSE_NAME` | varchar | 51 | Ambar: Ad/açıklama ‡ |
| `CAPIDIV_NR` | smallint |  | İşyeri: Numara ‡ |
| `CAPIDIV_NAME` | varchar | 61 | İşyeri: Ad/açıklama ‡ |
| `CAPIDEPT_NR` | smallint |  | Bölüm: Numara ‡ |
| `CAPIDEPT_NAME` | varchar | 61 | Bölüm: Ad/açıklama ‡ |
| `CLCARD_CODE` | varchar | 17 | Cari hesap: Cari Hesap Kodu ‡ |
| `CLCARD_DEFINITION_` | varchar | 201 | Cari hesap: Cari Hesap Ünvanı ‡ |
| `CLCARD_SPECODE` | varchar | 11 | Cari hesap: Özel Kod ‡ |
| `CLCARD_TAXOFFICE` | varchar | 31 | Cari hesap: Vergi dairesi ‡ |
| `CLCARD_TAXNR` | varchar | 16 | Cari hesap: Vergi numarası ‡ |
| `CLCARD_CYPHCODE` | varchar | 11 | Cari hesap: Yetki Kodu ‡ |
| `CLCARD_INCHARGE` | varchar | 41 | Cari hesap: İlgili ‡ |
| `CLCARD_ACTIVE` | smallint |  | Cari hesap: Durum (0: Kullanımda, 1: Kullanım dışı) ‡ |
| `CLCARD_ACTIVE_ADI` | varchar | 35 | Cari hesap: Durum (metin karşılığı) ‡ |
| `CLCARD_CITY` | varchar | 21 | Cari hesap: Şehir Açıklaması ‡ |
| `CLCARD_TRADINGGRP` | varchar | 17 | Cari hesap: Ticari İşlem Grubu ‡ |
| `CLCARD_CARDTYPE` | smallint |  | Cari hesap: Kart tipi (1: Alıcı, 2: Satıcı, 3: Alıcı+Satıcı) ‡ |
| `CLCARD_CARDTYPE_ADI` | varchar | 40 | Cari hesap: Kart tipi (metin karşılığı) ‡ |
| `PAYPLANS_CODE` | varchar | 17 | Ödeme planı: Ödeme planı kodu ‡ |
| `PAYPLANS_DEFINITION_` | varchar | 201 | Ödeme planı: Ödeme planı açıklaması ‡ |
| `PAYPLANS_SPECODE` | varchar | 11 | Ödeme planı: Özel Kod ‡ |
| `PAYPLANS_CYPHCODE` | varchar | 11 | Ödeme planı: Yetki Kodu ‡ |
| `PROJECT_CODE` | varchar | 101 | Proje: Proje kodu ‡ |
| `PROJECT_NAME` | varchar | 101 | Proje: Proje açıklaması ‡ |
| `EMCENTER_CODE` | varchar | 101 | Masraf merkezi: Genel gider kodu ‡ |
| `EMCENTER_DEFINITION_` | varchar | 101 | Masraf merkezi: Genel gider açıklaması ‡ |
| `SLSMAN_CODE` | varchar | 25 | Satış elemanı: Satış Temsilcisi Kodu ‡ |
| `SLSMAN_DEFINITION_` | varchar | 51 | Satış elemanı: Satış Temsilcisi Açıklaması ‡ |


## LV_XXX_SALES_ITEMS

Malzeme hareketi satırları; bağlı malzeme, irsaliye, fatura ve cari alanlarıyla birlikte ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD` | int |  | Dönem numarası ‡ |
| `CLASS_ACTIVE` | smallint |  | Malzeme sınıfı: Malzeme Kartı Durumu (0: Aktif, 1: Pasif) ‡ |
| `CLASS_ACTIVE_ADI` | varchar | 35 | Malzeme sınıfı: Malzeme Kartı Durumu (metin karşılığı) ‡ |
| `CLASS_CARDTYPE` | smallint |  | Malzeme sınıfı: Malzeme Kartı Türü (1: (TM) Ticari Mal; 2: (KK) Karma Koli; 3: (DM) Depozitolu Mal; 4: (SK) Sabit Kıymet; 10: (HM) Hammadde; 11: (YM) Yarı Mamul; 12: (MM) Mamul; 13: (TK) Tüketim Malı; 20: (MS) Malzeme Sınıfı (Genel); 21: (MT) Malzeme Sınıfı (Tablolu)) ‡ |
| `CLASS_CARDTYPE_TIPI` | varchar | 49 | Malzeme sınıfı: Malzeme Kartı Türü (metin karşılığı) ‡ |
| `CLASS_CODE` | varchar | 25 | Malzeme sınıfı: Malzeme Kartı Kodu ‡ |
| `CLASS_NAME` | varchar | 51 | Malzeme sınıfı: Malzeme Kartı Açıklaması ‡ |
| `CLASS_STGRPCODE` | varchar | 25 | Malzeme sınıfı: Malzeme Grup Kodu ‡ |
| `CLASS_PRODUCERCODE` | varchar | 101 | Malzeme sınıfı: Üretici Kodu ‡ |
| `CLASS_SPECODE` | varchar | 11 | Malzeme sınıfı: Özel Kod ‡ |
| `CLASS_CYPHCODE` | varchar | 11 | Malzeme sınıfı: Yetki Kodu ‡ |
| `ITEMS_ACTIVE` | smallint |  | Malzeme: Malzeme Kartı Durumu (0: Aktif, 1: Pasif) ‡ |
| `ITEMS_ACTIVE_ADI` | varchar | 35 | Malzeme: Malzeme Kartı Durumu (metin karşılığı) ‡ |
| `ITEMS_CARDTYPE` | smallint |  | Malzeme: Malzeme Kartı Türü (1: (TM) Ticari Mal; 2: (KK) Karma Koli; 3: (DM) Depozitolu Mal; 4: (SK) Sabit Kıymet; 10: (HM) Hammadde; 11: (YM) Yarı Mamul; 12: (MM) Mamul; 13: (TK) Tüketim Malı; 20: (MS) Malzeme Sınıfı (Genel); 21: (MT) Malzeme Sınıfı (Tablolu)) ‡ |
| `ITEMS_CARDTYPE_TIPI` | varchar | 49 | Malzeme: Malzeme Kartı Türü (metin karşılığı) ‡ |
| `ITEMS_CODE` | varchar | 25 | Malzeme: Malzeme Kartı Kodu ‡ |
| `ITEMS_NAME` | varchar | 51 | Malzeme: Malzeme Kartı Açıklaması ‡ |
| `ITEMS_STGRPCODE` | varchar | 25 | Malzeme: Malzeme Grup Kodu ‡ |
| `ITEMS_PRODUCERCODE` | varchar | 101 | Malzeme: Üretici Kodu ‡ |
| `ITEMS_SPECODE` | varchar | 11 | Malzeme: Özel Kod ‡ |
| `ITEMS_CYPHCODE` | varchar | 11 | Malzeme: Yetki Kodu ‡ |
| `ITEMS_TRACKTYPE` | smallint |  | Malzeme: İzleme Yöntemi (0: İzleme Yapılmayacak, 1- Lot Numarasına Göre, 2- Seri Numarasına Göre) ‡ |
| `ITEMS_IZLEME_TURU` | varchar | 41 | Malzeme: izleme türü adı ‡ |
| `UNITSETF_CODE` | varchar | 25 | Birim seti: Birim seti kodu ‡ |
| `UNITSETF_NAME` | varchar | 51 | Birim seti: Birim seti açıklaması ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Birim seti: Özel Kod ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Birim seti: Yetki Kodu ‡ |
| `UNITSETL_CODE` | varchar | 11 | Birim: Birim kodu ‡ |
| `UNITSETL_NAME` | varchar | 51 | Birim: Birim açıklaması ‡ |
| `ITMUNITA_2_KATSAYI` | float |  | 2. birimin çevrim katsayısı ‡ |
| `UNITSETL_2_CODE` | varchar | 11 | 2. birim: Birim kodu ‡ |
| `UNITSETL_2_NAME` | varchar | 51 | 2. birim: Birim açıklaması ‡ |
| `ITMUNITA_3_KATSAYI` | float |  | 3. birimin çevrim katsayısı ‡ |
| `UNITSETL_3_CODE` | varchar | 11 | 3. birim: Birim kodu ‡ |
| `UNITSETL_3_NAME` | varchar | 51 | 3. birim: Birim açıklaması ‡ |
| `ITMUNITA_LINENR` | smallint |  | Malzeme birimi: Satır Numarası ‡ |
| `ITMUNITA_BARCODE` | varchar | 101 | Malzeme birimi: Barkod ‡ |
| `ITMUNITA_WIDTH` | float |  | Malzeme birimi: Genişlik ‡ |
| `WIDTH_CODE` | varchar | 11 | En ölçüsünün birim kodu ‡ |
| `ITMUNITA_LENGTH` | float |  | Malzeme birimi: Uzunluk ‡ |
| `LENGTH_CODE` | varchar | 11 | Boy ölçüsünün birim kodu ‡ |
| `ITMUNITA_HEIGHT` | float |  | Malzeme birimi: Yükseklik ‡ |
| `HEIGHT_CODE` | varchar | 11 | Yükseklik ölçüsünün birim kodu ‡ |
| `ITMUNITA_AREA` | float |  | Malzeme birimi: Alan ‡ |
| `AREA_CODE` | varchar | 11 | Alan ölçüsünün birim kodu ‡ |
| `ITMUNITA_VOLUME_` | float |  | Malzeme birimi: Hacim ‡ |
| `VOLUME_CODE` | varchar | 11 | Hacim ölçüsünün birim kodu ‡ |
| `ITMUNITA_GROSSVOLUME` | float |  | Malzeme birimi: Brüt Hacim ‡ |
| `GROSSVOLUME_CODE` | varchar | 11 | Brüt hacim ölçüsünün birim kodu ‡ |
| `ITMUNITA_WEIGHT` | float |  | Malzeme birimi: Ağırlık ‡ |
| `WEIGHT_CODE` | varchar | 11 | Ağırlık ölçüsünün birim kodu ‡ |
| `ITMUNITA_GROSSWEIGHT` | float |  | Malzeme birimi: Brüt Ağırlık ‡ |
| `GROSSWEIGHT_CODE` | varchar | 11 | Brüt ağırlık ölçüsünün birim kodu ‡ |
| `ITMUNITA_CONVFACT1` | float |  | Malzeme birimi: Çevrim Katsayısı ‡ |
| `ITMUNITA_CONVFACT2` | float |  | Malzeme birimi: Çevrim Katsayısı ‡ |
| `STLINE_LOGICALREF` | int |  | Hareket: Kayıt numarası ‡ |
| `STLINE_LINETYPE` | smallint |  | Hareket: Satır türü (0: Malzeme; 1: Promosyon; 2: İndirim; 3: Masraf; 4: Hizmet; 5: Depozit; 6: Karma koli; 7: Karma koli satırı; 8: Sabit kıymet; 9: Ek Malzeme; 10: Malzeme sınıfı; 11: Fason) ‡ |
| `STLINE_SATIR_TURU` | varchar | 39 | Hareket: satır türü adı ‡ |
| `STLINE_PREVLINEREF` | int |  | Hareket: Üst Malzeme Sınıfı Satır Referansı ‡ |
| `STLINE_PREVLINENO` | smallint |  | Hareket: Üst Malzeme Sınıfı Satır Numarası ‡ |
| `STLINE_TRCODE` | smallint |  | Hareket: Bağlı fişin türü (kodlar STFICHE tablosundaki TRCODE ile aynıdır) ‡ |
| `STLINE_DATE_` | datetime |  | Hareket: Fiş Tarihi ‡ |
| `STLINE_YEAR` | int |  | Hareket tarihinden yıl ‡ |
| `STLINE_QUARTER` | int |  | Hareket tarihinden çeyrek ‡ |
| `STLINE_HALF` | int |  | Hareket tarihinden yarıyıl ‡ |
| `STLINE_MONTH` | int |  | Hareket tarihinden ay ‡ |
| `STLINE_WEEK` | int |  | Hareket tarihinden hafta ‡ |
| `STLINE_DAY` | int |  | Hareket tarihinden gün ‡ |
| `STLINE_FTIME` | int |  | Hareket: Fiş Zamanı ‡ |
| `STLINE_GLOBTRANS` | smallint |  | Hareket: (İndirim, Masraf, Promosyon satırları için) Fiş geneline uygulanan (1: Genel, 0 - Detay) (1: Evet, 0 - Hayır) ‡ |
| `STLINE_SOURCEINDEX` | smallint |  | Hareket: Kaynak Ambar Numarası ‡ |
| `STLINE_SOURCECOSTGRP` | smallint |  | Hareket: Kaynak Ambar Maliyet Grubu ‡ |
| `STLINE_DESTINDEX` | smallint |  | Hareket: Hedef Ambar Numarası ‡ |
| `STLINE_DESTCOSTGRP` | smallint |  | Hareket: Hedef Ambar Maliyet Grubu ‡ |
| `STLINE_IOCODE` | smallint |  | Hareket: Girdi/Çıktı kodu (1: Girdi; 2: Ambardan giriş; 3: Ambardan çıkış; 4: Çıktı) ‡ |
| `STLINE_IOCODE_TURU` | varchar | 33 | Hareket: Girdi/Çıktı kodu (metin karşılığı) ‡ |
| `STLINE_STFICHEREF` | int |  | Hareket: Malzeme Fiş Türü ‡ |
| `STLINE_STFICHELNNO` | smallint |  | Hareket: Malzeme Fişi Satır Numarası ‡ |
| `STLINE_INVOICEREF` | int |  | Hareket: Fatura referansı ‡ |
| `STLINE_INVOICELNNO` | smallint |  | Hareket: Fatura Satır Numarası ‡ |
| `STLINE_CLIENTREF` | int |  | Hareket: Cari Hesap Referansı ‡ |
| `STLINE_ORDTRANSREF` | int |  | Hareket: Sipariş fiş satırı log. referansı ‡ |
| `STLINE_ORDFICHEREF` | int |  | Hareket: Sipariş fişi referansı ‡ |
| `STLINE_SPECODE` | varchar | 17 | Hareket: Özel Kod ‡ |
| `STLINE_DELVRYCODE` | varchar | 11 | Hareket: Teslimat Kodu ‡ |
| `STLINE_INPUT_AMOUNT` | float |  | Hareket: Miktar (girişlerde) ‡ |
| `STLINE_OUTPUT_AMOUNT` | float |  | Hareket: Miktar (çıkışlarda) ‡ |
| `STLINE_INPUT_PRICE` | float |  | Hareket: Birim fiyat (girişlerde) ‡ |
| `STLINE_OUTPUT_PRICE` | float |  | Hareket: Birim fiyat (çıkışlarda) ‡ |
| `STLINE_INPUT_TOTAL` | float |  | Hareket: Toplam (girişlerde) ‡ |
| `STLINE_OUTPUT_TOTAL` | float |  | Hareket: Toplam (çıkışlarda) ‡ |
| `STLINE_PRCURR` | smallint |  | Hareket: Fiyatlandırma dövizi türü ‡ |
| `STLINE_INPUT_PRPRICE` | float |  | Hareket: Fiyat (Fiyatlandırma dövizi) (girişlerde) ‡ |
| `STLINE_OUTPUT_PRPRICE` | float |  | Hareket: Fiyat (Fiyatlandırma dövizi) (çıkışlarda) ‡ |
| `STLINE_TRCURR` | smallint |  | Hareket: İD Türü ‡ |
| `STLINE_TRRATE` | float |  | Hareket: İşlem dövizi kuru ‡ |
| `STLINE_REPORTRATE` | float |  | Hareket: RD Kuru ‡ |
| `STLINE_INPUT_DISTCOST` | float |  | Hareket: Satıra Dağıtılan Maliyet (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTCOST` | float |  | Hareket: Satıra Dağıtılan Maliyet (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTDISC` | float |  | Hareket: Satıra Dağıtılan İndirim (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTDISC` | float |  | Hareket: Satıra Dağıtılan İndirim (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTEXP` | float |  | Hareket: Satıra Dağıtılan Masraf (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTEXP` | float |  | Hareket: Satıra Dağıtılan Masraf (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTPROM` | float |  | Hareket: Satıra Dağıtılan Promosyon (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTPROM` | float |  | Hareket: Satıra Dağıtılan Promosyon (çıkışlarda) ‡ |
| `STLINE_DISCPER` | float |  | Hareket: İndirim yüzdesi ‡ |
| `STLINE_LINEEXP` | varchar | 251 | Hareket: Satır Açıklaması ‡ |
| `STLINE_UOMREF` | int |  | Hareket: Birim referansı ‡ |
| `STLINE_USREF` | int |  | Hareket: Birim Seti Referansı ‡ |
| `STLINE_UINFO1` | float |  | Hareket: Çevrim Katsayısı ‡ |
| `STLINE_UINFO2` | float |  | Hareket: Çevrim Katsayısı ‡ |
| `STLINE_VATINC` | smallint |  | Hareket: KDV Dahil/Hariç (0: Hariç, 1: Dahil) ‡ |
| `STLINE_VAT` | float |  | Hareket: KDV ‡ |
| `STLINE_INPUT_VATAMNT` | float |  | Hareket: Net KDV Tutarı (girişlerde) ‡ |
| `STLINE_OUTPUT_VATAMNT` | float |  | Hareket: Net KDV Tutarı (çıkışlarda) ‡ |
| `STLINE_INPUT_VATMATRAH` | float |  | Hareket: KDV matrahı (girişlerde) ‡ |
| `STLINE_OUTPUT_VATMATRAH` | float |  | Hareket: KDV matrahı (çıkışlarda) ‡ |
| `STLINE_BILLED` | smallint |  | Hareket: Faturalanmış ‡ |
| `STLINE_BILLED_TIPI` | varchar | 49 | Hareket: Faturalanmış (metin karşılığı) ‡ |
| `STLINE_INPUT_OUTCOST` | float |  | Hareket: Çıkış fişi maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_OUTCOST` | float |  | Hareket: Çıkış fişi maliyeti (çıkışlarda) ‡ |
| `STLINE_CANCELLED` | smallint |  | Hareket: İptal Edilmiş (1: Evet, 0: Hayır) ‡ |
| `STLINE_INPUT_LINENET` | float |  | Hareket: Net Satır Toplamı (girişlerde) ‡ |
| `STLINE_OUTPUT_LINENET` | float |  | Hareket: Net Satır Toplamı (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFPRCOST` | float |  | Hareket: Fiyat Farkı Maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFPRCOST` | float |  | Hareket: Fiyat Farkı Maliyeti (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFREPPRICE` | float |  | Hareket: Toplam fiyat farkı (RD) (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFREPPRICE` | float |  | Hareket: Toplam fiyat farkı (RD) (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFPRCRCOST` | float |  | Hareket: Fiyat farkıyla oluşan RD maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFPRCRCOST` | float |  | Hareket: Fiyat farkıyla oluşan RD maliyeti (çıkışlarda) ‡ |
| `STFICHE_GRPCODE` | smallint |  | Malzeme fişi: Grup Kodu (1: Satınalma; 2: Satış; 3: Malzeme Yönetimi) ‡ |
| `STFICHE_GRPCODE_TIPI` | varchar | 46 | Malzeme fişi: Grup Kodu (metin karşılığı) ‡ |
| `STFICHE_TRCODE` | smallint |  | Malzeme fişi: Fiş türü (1: Mal alım irsaliyesi, 2: Per. sat. iade irs., 3: Topt.sat. iade irs., 4: Kons. çıkış iade irs., 5: Konsinye giriş irs., 6: Alım iade irs., 7: Perakende satış irs., 8: Toptan satış irs., 9: Konsinye çıkış irs., 10: Konsinye giriş iade irs., 11: Fire fişi, 12: Sarf fişi, 13: üretimden giriş fişi, 14: Devir fişi, 25: Ambar fişi, 26: Müstahsil irs., 50: Sayım Fazlası Fişi, 51: Sayım Eksiği Fişi) ‡ |
| `STFICHE_TRCODE_ADI` | varchar | 59 | Malzeme fişi: Fiş türü (metin karşılığı) ‡ |
| `STFICHE_IOCODE` | smallint |  | Malzeme fişi: Girdi/Çıktı kodu (TRCODE=1,2,3,4,5,13,14,15,16,17,18,19,26,30,31,32,33,34,50; IOCODE=1; TRCODE=25; IOCODE=2; TRCODE=6,7,8,9,10,11,12,20,21,22,23,24,35,36,37,38,39,51; IOCODE=3; 1: Girdi; 2: Ambar; 3: Çıktı) ‡ |
| `STFICHE_FICHENO` | varchar | 17 | Malzeme fişi: Fiş Numarası ‡ |
| `STFICHE_DATE_` | datetime |  | Malzeme fişi: Fiş Tarihi ‡ |
| `STFICHE_FTIME` | int |  | Malzeme fişi: Fiş Zamanı ‡ |
| `STFICHE_DOCODE` | varchar | 33 | Malzeme fişi: Belge Numarası ‡ |
| `STFICHE_INVNO` | varchar | 17 | Malzeme fişi: Fatura Numarası ‡ |
| `STFICHE_SPECODE` | varchar | 11 | Malzeme fişi: Özel Kod ‡ |
| `STFICHE_CYPHCODE` | varchar | 11 | Malzeme fişi: Yetki Kodu ‡ |
| `STFICHE_INVOICEREF` | int |  | Malzeme fişi: Fatura Referansı ‡ |
| `FSTFICHE_CLIENTREF` | int |  | Malzeme fişi: Cari Hesap Referansı ‡ |
| `STFICHE_RECVREF` | int |  | Malzeme fişi: Müşteri Cari Hesap Referansı ‡ |
| `STFICHE_INPUT_ADDDISCOUNTS` | float |  | Malzeme fişi: Ek İndirimler (girişlerde) ‡ |
| `STFICHE_OUTPUT_ADDDISCOUNTS` | float |  | Malzeme fişi: Ek İndirimler (çıkışlarda) ‡ |
| `STFICHE_INPUT_TOTALDISCOUNTS` | float |  | Malzeme fişi: Toplam İndirimler (girişlerde) ‡ |
| `STFICHE_OUTPUT_TOTALDISCOUNTS` | float |  | Malzeme fişi: Toplam İndirimler (çıkışlarda) ‡ |
| `STFICHE_INPUT_TOTALDISCOUNTED` | float |  | Malzeme fişi: İndirimler Satır Toplamı (girişlerde) ‡ |
| `STFICHE_OUTPUT_TOTALDISCOUNTED` | float |  | Malzeme fişi: İndirimler Satır Toplamı (çıkışlarda) ‡ |
| `STFICHE_INPUT_ADDEXPENSES` | float |  | Malzeme fişi: Ek Masraflar (girişlerde) ‡ |
| `STFICHE_OUTPUT_ADDEXPENSES` | float |  | Malzeme fişi: Ek Masraflar (çıkışlarda) ‡ |
| `STFICHE_INPUT_TOTALEXPENSES` | float |  | Malzeme fişi: Toplam Masraflar (girişlerde) ‡ |
| `STFICHE_OUTPUT_TOTALEXPENSES` | float |  | Malzeme fişi: Toplam Masraflar (çıkışlarda) ‡ |
| `STFICHE_INPUT_TOTALDEPOZITO` | float |  | Malzeme fişi: Toplam Depozito (girişlerde) ‡ |
| `STFICHE_OUTPUT_TOTALDEPOZITO` | float |  | Malzeme fişi: Toplam Depozito (çıkışlarda) ‡ |
| `STFICHE_INPUT_TOTALPROMOTIONS` | float |  | Malzeme fişi: Toplam Promosyonlar (girişlerde) ‡ |
| `STFICHE_OUTPUT_TOTALPROMOTIONS` | float |  | Malzeme fişi: Toplam Promosyonlar (çıkışlarda) ‡ |
| `STFICHE_INPUT_TOTALVAT` | float |  | Malzeme fişi: Toplam KDV (girişlerde) ‡ |
| `STFICHE_OUTPUT_TOTALVAT` | float |  | Malzeme fişi: Toplam KDV (çıkışlarda) ‡ |
| `STFICHE_INPUT_GROSSTOTAL` | float |  | Malzeme fişi: Toplam (girişlerde) ‡ |
| `STFICHE_OUTPUT_GROSSTOTAL` | float |  | Malzeme fişi: Toplam (çıkışlarda) ‡ |
| `STFICHE_INPUT_NETTOTAL` | float |  | Malzeme fişi: Net Toplam (girişlerde) ‡ |
| `STFICHE_OUTPUT_NETTOTAL` | float |  | Malzeme fişi: Net Toplam (çıkışlarda) ‡ |
| `STFICHE_REPORTRATE` | float |  | Malzeme fişi: RD Kuru ‡ |
| `STFICHE_INPUT_REPORTNET` | float |  | Malzeme fişi: RD Tutarı (girişlerde) ‡ |
| `STFICHE_OUTPUT_REPORTNET` | float |  | Malzeme fişi: RD Tutarı (çıkışlarda) ‡ |
| `STFICHE_TRCURR` | smallint |  | Malzeme fişi: İD Türü ‡ |
| `STFICHE_TRRATE` | float |  | Malzeme fişi: İD Kuru ‡ |
| `STFICHE_INPUT_TRNET` | float |  | Malzeme fişi: İD Net Tutar (girişlerde) ‡ |
| `STFICHE_OUTPUT_TRNET` | float |  | Malzeme fişi: İD Net Tutar (çıkışlarda) ‡ |
| `STFICHE_BILLED` | smallint |  | Malzeme fişi: Faturalanmış ‡ |
| `STFICHE_BILLED_TIPI` | varchar | 36 | Malzeme fişi: Faturalanmış (metin karşılığı) ‡ |
| `STFICHE_PRODSTAT` | smallint |  | Malzeme fişi: Durumu (0: Güncel, 1: Planlanan) ‡ |
| `STFICHE_PRODSTAT_AÇIKLAMA` | varchar | 34 | Malzeme fişi: Durumu (metin karşılığı) ‡ |
| `STFICHE_CANCELLED` | smallint |  | Malzeme fişi: İptal Edilmiş ‡ |
| `STFICHE_CANCELLED_AÇIKLAMA` | varchar | 43 | Malzeme fişi: İptal Edilmiş (metin karşılığı) ‡ |
| `INVOICE_GRPCODE` | smallint |  | Fatura: Grup Kodu (1: Alış Faturası; 2: Satış Faturası) ‡ |
| `INVOICE_GRPCODE_AÇIKLAMA` | varchar | 44 | Fatura: Grup Kodu (metin karşılığı) ‡ |
| `INVOICE_TRCODE` | smallint |  | Fatura: Fatura türü (1: Mal alım faturası, 2: Perakende satış iade faturası, 3: Toptan satış iade faturası, 4: Alınan hizmet faturası, 5: Alınan proforma fatura, 6: alım iade faturası, 7: Perakende satış faturası, 8: Toptan satış faturası, 9: Verilen hizmet faturası, 10: Verilen proforma fatura, 13: Alınan Fiyat farkı faturası, 14: Verilen fiyat farkı faturası, 26: Müstahsil makbuzu) ‡ |
| `INVOICE_TRCODE_ADI` | varchar | 54 | Fatura: Fatura türü (metin karşılığı) ‡ |
| `INVOICE_FICHENO` | varchar | 17 | Fatura: Fatura Numarası ‡ |
| `INVOICE_DATE_` | datetime |  | Fatura: Tarih ‡ |
| `INVOICE_TIME_` | int |  | Fatura: Zaman ‡ |
| `INVOICE_DOCODE` | varchar | 33 | Fatura: Belge Numarası ‡ |
| `INVOICE_SPECODE` | varchar | 11 | Fatura: Özel Kod ‡ |
| `INVOICE_CYPHCODE` | varchar | 11 | Fatura: Yetki Kodu ‡ |
| `INVOICE_CLIENTREF` | int |  | Fatura: Cari Hesap referansı ‡ |
| `INVOICE_RECVREF` | int |  | Fatura: Borçlu Cari Hesabın (Teslimat) Referansı ‡ |
| `INVOICE_INPUT_ADDDISCOUNTS` | float |  | Fatura: Satıra Uygulanan Ek İndirimler (girişlerde) ‡ |
| `INVOICE_OUTPUT_ADDDISCOUNTS` | float |  | Fatura: Satıra Uygulanan Ek İndirimler (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALDISCOUNTS` | float |  | Fatura: Toplam İndirimler (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALDISCOUNTS` | float |  | Fatura: Toplam İndirimler (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALDISCOUNTED` | float |  | Fatura: İndirimler Satır Toplamı (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALDISCOUNTED` | float |  | Fatura: İndirimler Satır Toplamı (çıkışlarda) ‡ |
| `INVOICE_INPUT_ADDEXPENSES` | float |  | Fatura: Satıra Uygulanan Ek Masraflar (girişlerde) ‡ |
| `INVOICE_OUTPUT_ADDEXPENSES` | float |  | Fatura: Satıra Uygulanan Ek Masraflar (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALEXPENSES` | float |  | Fatura: Toplam Masraflar (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALEXPENSES` | float |  | Fatura: Toplam Masraflar (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALDEPOZITO` | float |  | Fatura: Toplam Depozito (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALDEPOZITO` | float |  | Fatura: Toplam Depozito (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALPROMOTIONS` | float |  | Fatura: Toplam Promosyonlar (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALPROMOTIONS` | float |  | Fatura: Toplam Promosyonlar (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALVAT` | float |  | Fatura: Toplam KDV (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALVAT` | float |  | Fatura: Toplam KDV (çıkışlarda) ‡ |
| `INVOICE_INPUT_GROSSTOTAL` | float |  | Fatura: Toplam (girişlerde) ‡ |
| `INVOICE_OUTPUT_GROSSTOTAL` | float |  | Fatura: Toplam (çıkışlarda) ‡ |
| `INVOICE_INPUT_NETTOTAL` | float |  | Fatura: Net Toplam (girişlerde) ‡ |
| `INVOICE_OUTPUT_NETTOTAL` | float |  | Fatura: Net Toplam (çıkışlarda) ‡ |
| `INVOICE_REPORTRATE` | float |  | Fatura: RD Kuru ‡ |
| `INVOICE_INPUT_REPORTNET` | float |  | Fatura: RD Tutarı (girişlerde) ‡ |
| `INVOICE_OUTPUT_REPORTNET` | float |  | Fatura: RD Tutarı (çıkışlarda) ‡ |
| `INVOICE_TRCURR` | smallint |  | Fatura: İD Türü ‡ |
| `INVOICE_TRRATE` | float |  | Fatura: İşlem dövizi kuru ‡ |
| `INVOICE_INPUT_TRNET` | float |  | Fatura: İşlem dövizi tutarı (girişlerde) ‡ |
| `INVOICE_OUTPUT_TRNET` | float |  | Fatura: İşlem dövizi tutarı (çıkışlarda) ‡ |
| `SHIPINFO_CODE` | varchar | 25 | Sevkiyat adresi: Kod ‡ |
| `SHIPINFO_NAME` | varchar | 201 | Sevkiyat adresi: Açıklama ‡ |
| `SHIPINFO_SPECODE` | varchar | 11 | Sevkiyat adresi: Özel Kod ‡ |
| `SHIPINFO_CYPHCODE` | varchar | 11 | Sevkiyat adresi: Yetki Kodu ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Ambar: Numara ‡ |
| `CAPIWHOUSE_NAME` | varchar | 51 | Ambar: Ad/açıklama ‡ |
| `CAPIDIV_NR` | smallint |  | İşyeri: Numara ‡ |
| `CAPIDIV_NAME` | varchar | 61 | İşyeri: Ad/açıklama ‡ |
| `CAPIDEPT_NR` | smallint |  | Bölüm: Numara ‡ |
| `CAPIDEPT_NAME` | varchar | 61 | Bölüm: Ad/açıklama ‡ |
| `CLCARD_CODE` | varchar | 17 | Cari hesap: Cari Hesap Kodu ‡ |
| `CLCARD_DEFINITION_` | varchar | 201 | Cari hesap: Cari Hesap Ünvanı ‡ |
| `CLCARD_SPECODE` | varchar | 11 | Cari hesap: Özel Kod ‡ |
| `CLCARD_TAXOFFICE` | varchar | 31 | Cari hesap: Vergi dairesi ‡ |
| `CLCARD_TAXNR` | varchar | 16 | Cari hesap: Vergi numarası ‡ |
| `CLCARD_CYPHCODE` | varchar | 11 | Cari hesap: Yetki Kodu ‡ |
| `CLCARD_INCHARGE` | varchar | 41 | Cari hesap: İlgili ‡ |
| `CLCARD_ACTIVE` | smallint |  | Cari hesap: Durum (0: Kullanımda, 1: Kullanım dışı) ‡ |
| `CLCARD_ACTIVE_ADI` | varchar | 35 | Cari hesap: Durum (metin karşılığı) ‡ |
| `CLCARD_CITY` | varchar | 21 | Cari hesap: Şehir Açıklaması ‡ |
| `CLCARD_TRADINGGRP` | varchar | 17 | Cari hesap: Ticari İşlem Grubu ‡ |
| `CLCARD_CARDTYPE` | smallint |  | Cari hesap: Kart tipi (1: Alıcı, 2: Satıcı, 3: Alıcı+Satıcı) ‡ |
| `CLCARD_CARDTYPE_ADI` | varchar | 40 | Cari hesap: Kart tipi (metin karşılığı) ‡ |
| `PAYPLANS_CODE` | varchar | 17 | Ödeme planı: Ödeme planı kodu ‡ |
| `PAYPLANS_DEFINITION_` | varchar | 201 | Ödeme planı: Ödeme planı açıklaması ‡ |
| `PAYPLANS_SPECODE` | varchar | 11 | Ödeme planı: Özel Kod ‡ |
| `PAYPLANS_CYPHCODE` | varchar | 11 | Ödeme planı: Yetki Kodu ‡ |
| `PROJECT_CODE` | varchar | 101 | Proje: Proje kodu ‡ |
| `PROJECT_NAME` | varchar | 101 | Proje: Proje açıklaması ‡ |
| `EMCENTER_CODE` | varchar | 101 | Masraf merkezi: Genel gider kodu ‡ |
| `EMCENTER_DEFINITION_` | varchar | 101 | Masraf merkezi: Genel gider açıklaması ‡ |
| `SLSMAN_CODE` | varchar | 25 | Satış elemanı: Satış Temsilcisi Kodu ‡ |
| `SLSMAN_DEFINITION_` | varchar | 51 | Satış elemanı: Satış Temsilcisi Açıklaması ‡ |


## LV_XXX_SALES_ITEMS_TOTAL

Malzeme hareketlerinin malzeme sınıfı, fatura türü ve zaman bazında toplamları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD` | int |  | Dönem numarası ‡ |
| `CLASS_CODE` | varchar | 25 | Malzeme sınıfı: Malzeme Kartı Kodu ‡ |
| `ITEMS_STGRPCODE` | varchar | 25 | Malzeme: Malzeme Grup Kodu ‡ |
| `INVOICE_GRPCODE` | smallint |  | Fatura: Grup Kodu (1: Alış Faturası; 2: Satış Faturası) ‡ |
| `INVOICE_GRPCODE_TIPI` | varchar | 40 | Fatura: Grup Kodu (metin karşılığı) ‡ |
| `STLINE_CANCELLED` | smallint |  | Hareket: İptal Edilmiş (1: Evet, 0: Hayır) ‡ |
| `STLINE_CANCELLED_AÇIKLAMA` | varchar | 43 | Hareket: İptal Edilmiş (metin karşılığı) ‡ |
| `STLINE_BILLED` | smallint |  | Hareket: Faturalanmış ‡ |
| `STLINE_BILLED_TIPI` | varchar | 49 | Hareket: Faturalanmış (metin karşılığı) ‡ |
| `STLINE_YEAR` | int |  | Hareket tarihinden yıl ‡ |
| `STLINE_QUARTER` | int |  | Hareket tarihinden çeyrek ‡ |
| `STLINE_HALF` | int |  | Hareket tarihinden yarıyıl ‡ |
| `STLINE_MONTH` | int |  | Hareket tarihinden ay ‡ |
| `STLINE_WEEK` | int |  | Hareket tarihinden hafta ‡ |
| `STLINE_DAY` | int |  | Hareket tarihinden gün ‡ |
| `CAPIDIV_NR` | smallint |  | İşyeri: Numara ‡ |
| `CAPIDEPT_NR` | smallint |  | Bölüm: Numara ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Ambar: Numara ‡ |
| `SLSMAN_CODE` | varchar | 25 | Satış elemanı: Satış Temsilcisi Kodu ‡ |
| `STLINE_INPUT_AMOUNT` | float |  | Hareket: Miktar (girişlerde) ‡ |
| `STLINE_OUTPUT_AMOUNT` | float |  | Hareket: Miktar (çıkışlarda) ‡ |
| `STLINE_INPUT_PRICE` | float |  | Hareket: Birim fiyat (girişlerde) ‡ |
| `STLINE_OUTPUT_PRICE` | float |  | Hareket: Birim fiyat (çıkışlarda) ‡ |
| `STLINE_INPUT_TOTAL` | float |  | Hareket: Toplam (girişlerde) ‡ |
| `STLINE_OUTPUT_TOTAL` | float |  | Hareket: Toplam (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTCOST` | float |  | Hareket: Satıra Dağıtılan Maliyet (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTCOST` | float |  | Hareket: Satıra Dağıtılan Maliyet (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTDISC` | float |  | Hareket: Satıra Dağıtılan İndirim (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTDISC` | float |  | Hareket: Satıra Dağıtılan İndirim (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTEXP` | float |  | Hareket: Satıra Dağıtılan Masraf (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTEXP` | float |  | Hareket: Satıra Dağıtılan Masraf (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTPROM` | float |  | Hareket: Satıra Dağıtılan Promosyon (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTPROM` | float |  | Hareket: Satıra Dağıtılan Promosyon (çıkışlarda) ‡ |
| `STLINE_INPUT_VATAMNT` | float |  | Hareket: Net KDV Tutarı (girişlerde) ‡ |
| `STLINE_OUTPUT_VATAMNT` | float |  | Hareket: Net KDV Tutarı (çıkışlarda) ‡ |
| `STLINE_INPUT_VATMATRAH` | float |  | Hareket: KDV matrahı (girişlerde) ‡ |
| `STLINE_OUTPUT_VATMATRAH` | float |  | Hareket: KDV matrahı (çıkışlarda) ‡ |
| `STLINE_INPUT_OUTCOST` | float |  | Hareket: Çıkış fişi maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_OUTCOST` | float |  | Hareket: Çıkış fişi maliyeti (çıkışlarda) ‡ |
| `STLINE_INPUT_LINENET` | float |  | Hareket: Net Satır Toplamı (girişlerde) ‡ |
| `STLINE_OUTPUT_LINENET` | float |  | Hareket: Net Satır Toplamı (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFPRCOST` | float |  | Hareket: Fiyat Farkı Maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFPRCOST` | float |  | Hareket: Fiyat Farkı Maliyeti (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFREPPRICE` | float |  | Hareket: Toplam fiyat farkı (RD) (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFREPPRICE` | float |  | Hareket: Toplam fiyat farkı (RD) (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFPRCRCOST` | float |  | Hareket: Fiyat farkıyla oluşan RD maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFPRCRCOST` | float |  | Hareket: Fiyat farkıyla oluşan RD maliyeti (çıkışlarda) ‡ |


## LV_XXX_SALES_SERVICE

Hizmet hareketi satırları; bağlı hizmet kartı, fatura ve cari alanlarıyla birlikte ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD` | int |  | Dönem numarası ‡ |
| `SRVCARD_ACTIVE` | smallint |  | Hizmet kartı: 0: Kullanımda, 1: Kullanım dışı ‡ |
| `SRVCARD_ACTIVE_ADI` | varchar | 35 | Hizmet kartı: 0: Kullanımda, 1: Kullanım dışı (metin karşılığı) ‡ |
| `SRVCARD_CARDTYPE` | smallint |  | Hizmet kartı: Kart tipi (1: Alınan hizmet kartları, 2: Verilen hizmet kartları) ‡ |
| `SRVCARD_CODE` | varchar | 25 | Hizmet kartı: Hizmet Kartı Kodu ‡ |
| `SRVCARD_DEFINITION_` | varchar | 51 | Hizmet kartı: Hizmet Kartı Açıklaması ‡ |
| `SRVCARD_SPECODE` | varchar | 11 | Hizmet kartı: Özel Kod ‡ |
| `SRVCARD_CYPHCODE` | varchar | 11 | Hizmet kartı: Yetki Kodu ‡ |
| `UNITSETF_CODE` | varchar | 25 | Birim seti: Birim seti kodu ‡ |
| `UNITSETF_NAME` | varchar | 51 | Birim seti: Birim seti açıklaması ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Birim seti: Özel Kod ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Birim seti: Yetki Kodu ‡ |
| `UNITSETL_CODE` | varchar | 11 | Birim: Birim kodu ‡ |
| `UNITSETL_NAME` | varchar | 51 | Birim: Birim açıklaması ‡ |
| `STLINE_LOGICALREF` | int |  | Hareket: Kayıt numarası ‡ |
| `STLINE_LINETYPE` | smallint |  | Hareket: Satır türü (0: Malzeme; 1: Promosyon; 2: İndirim; 3: Masraf; 4: Hizmet; 5: Depozit; 6: Karma koli; 7: Karma koli satırı; 8: Sabit kıymet; 9: Ek Malzeme; 10: Malzeme sınıfı; 11: Fason) ‡ |
| `STLINE_SATIR_TURU` | varchar | 39 | Hareket: satır türü adı ‡ |
| `STLINE_PREVLINEREF` | int |  | Hareket: Üst Malzeme Sınıfı Satır Referansı ‡ |
| `STLINE_PREVLINENO` | smallint |  | Hareket: Üst Malzeme Sınıfı Satır Numarası ‡ |
| `STLINE_TRCODE` | smallint |  | Hareket: Bağlı fişin türü (kodlar STFICHE tablosundaki TRCODE ile aynıdır) ‡ |
| `STLINE_DATE_` | datetime |  | Hareket: Fiş Tarihi ‡ |
| `STLINE_YEAR` | int |  | Hareket tarihinden yıl ‡ |
| `STLINE_HALF` | int |  | Hareket tarihinden yarıyıl ‡ |
| `STLINE_QUARTER` | int |  | Hareket tarihinden çeyrek ‡ |
| `STLINE_MONTH` | int |  | Hareket tarihinden ay ‡ |
| `STLINE_WEEK` | int |  | Hareket tarihinden hafta ‡ |
| `STLINE_DAY` | int |  | Hareket tarihinden gün ‡ |
| `STLINE_FTIME` | int |  | Hareket: Fiş Zamanı ‡ |
| `STLINE_GLOBTRANS` | smallint |  | Hareket: (İndirim, Masraf, Promosyon satırları için) Fiş geneline uygulanan (1: Genel, 0 - Detay) (1: Evet, 0 - Hayır) ‡ |
| `STLINE_SOURCEINDEX` | smallint |  | Hareket: Kaynak Ambar Numarası ‡ |
| `STLINE_SOURCECOSTGRP` | smallint |  | Hareket: Kaynak Ambar Maliyet Grubu ‡ |
| `STLINE_DESTINDEX` | smallint |  | Hareket: Hedef Ambar Numarası ‡ |
| `STLINE_DESTCOSTGRP` | smallint |  | Hareket: Hedef Ambar Maliyet Grubu ‡ |
| `STLINE_IOCODE` | smallint |  | Hareket: Girdi/Çıktı kodu (1: Girdi; 2: Ambardan giriş; 3: Ambardan çıkış; 4: Çıktı) ‡ |
| `STLINE_IOCODE_TURU` | varchar | 33 | Hareket: Girdi/Çıktı kodu (metin karşılığı) ‡ |
| `STLINE_INVOICEREF` | int |  | Hareket: Fatura referansı ‡ |
| `STLINE_INVOICELNNO` | smallint |  | Hareket: Fatura Satır Numarası ‡ |
| `STLINE_CLIENTREF` | int |  | Hareket: Cari Hesap Referansı ‡ |
| `STLINE_ORDTRANSREF` | int |  | Hareket: Sipariş fiş satırı log. referansı ‡ |
| `STLINE_ORDFICHEREF` | int |  | Hareket: Sipariş fişi referansı ‡ |
| `STLINE_SPECODE` | varchar | 17 | Hareket: Özel Kod ‡ |
| `STLINE_DELVRYCODE` | varchar | 11 | Hareket: Teslimat Kodu ‡ |
| `STLINE_INPUT_AMOUNT` | float |  | Hareket: Miktar (girişlerde) ‡ |
| `STLINE_OUTPUT_AMOUNT` | float |  | Hareket: Miktar (çıkışlarda) ‡ |
| `STLINE_INPUT_PRICE` | float |  | Hareket: Birim fiyat (girişlerde) ‡ |
| `STLINE_OUTPUT_PRICE` | float |  | Hareket: Birim fiyat (çıkışlarda) ‡ |
| `STLINE_INPUT_TOTAL` | float |  | Hareket: Toplam (girişlerde) ‡ |
| `STLINE_OUTPUT_TOTAL` | float |  | Hareket: Toplam (çıkışlarda) ‡ |
| `STLINE_PRCURR` | smallint |  | Hareket: Fiyatlandırma dövizi türü ‡ |
| `STLINE_INPUT_PRPRICE` | float |  | Hareket: Fiyat (Fiyatlandırma dövizi) (girişlerde) ‡ |
| `STLINE_OUTPUT_PRPRICE` | float |  | Hareket: Fiyat (Fiyatlandırma dövizi) (çıkışlarda) ‡ |
| `STLINE_TRCURR` | smallint |  | Hareket: İD Türü ‡ |
| `STLINE_TRRATE` | float |  | Hareket: İşlem dövizi kuru ‡ |
| `STLINE_REPORTRATE` | float |  | Hareket: RD Kuru ‡ |
| `STLINE_INPUT_DISTCOST` | float |  | Hareket: Satıra Dağıtılan Maliyet (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTCOST` | float |  | Hareket: Satıra Dağıtılan Maliyet (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTDISC` | float |  | Hareket: Satıra Dağıtılan İndirim (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTDISC` | float |  | Hareket: Satıra Dağıtılan İndirim (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTEXP` | float |  | Hareket: Satıra Dağıtılan Masraf (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTEXP` | float |  | Hareket: Satıra Dağıtılan Masraf (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTPROM` | float |  | Hareket: Satıra Dağıtılan Promosyon (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTPROM` | float |  | Hareket: Satıra Dağıtılan Promosyon (çıkışlarda) ‡ |
| `STLINE_DISCPER` | float |  | Hareket: İndirim yüzdesi ‡ |
| `STLINE_LINEEXP` | varchar | 251 | Hareket: Satır Açıklaması ‡ |
| `STLINE_UOMREF` | int |  | Hareket: Birim referansı ‡ |
| `STLINE_USREF` | int |  | Hareket: Birim Seti Referansı ‡ |
| `STLINE_UINFO1` | float |  | Hareket: Çevrim Katsayısı ‡ |
| `STLINE_UINFO2` | float |  | Hareket: Çevrim Katsayısı ‡ |
| `STLINE_VATINC` | smallint |  | Hareket: KDV Dahil/Hariç (0: Hariç, 1: Dahil) ‡ |
| `STLINE_VAT` | float |  | Hareket: KDV ‡ |
| `STLINE_INPUT_VATAMNT` | float |  | Hareket: Net KDV Tutarı (girişlerde) ‡ |
| `STLINE_OUTPUT_VATAMNT` | float |  | Hareket: Net KDV Tutarı (çıkışlarda) ‡ |
| `STLINE_INPUT_VATMATRAH` | float |  | Hareket: KDV matrahı (girişlerde) ‡ |
| `STLINE_OUTPUT_VATMATRAH` | float |  | Hareket: KDV matrahı (çıkışlarda) ‡ |
| `STLINE_INPUT_OUTCOST` | float |  | Hareket: Çıkış fişi maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_OUTCOST` | float |  | Hareket: Çıkış fişi maliyeti (çıkışlarda) ‡ |
| `STLINE_CANCELLED` | smallint |  | Hareket: İptal Edilmiş (1: Evet, 0: Hayır) ‡ |
| `STLINE_INPUT_LINENET` | float |  | Hareket: Net Satır Toplamı (girişlerde) ‡ |
| `STLINE_OUTPUT_LINENET` | float |  | Hareket: Net Satır Toplamı (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFPRCOST` | float |  | Hareket: Fiyat Farkı Maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFPRCOST` | float |  | Hareket: Fiyat Farkı Maliyeti (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFREPPRICE` | float |  | Hareket: Toplam fiyat farkı (RD) (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFREPPRICE` | float |  | Hareket: Toplam fiyat farkı (RD) (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFPRCRCOST` | float |  | Hareket: Fiyat farkıyla oluşan RD maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFPRCRCOST` | float |  | Hareket: Fiyat farkıyla oluşan RD maliyeti (çıkışlarda) ‡ |
| `INVOICE_CANCELLED` | smallint |  | Fatura: İptal Edilmiş ‡ |
| `INVOICE_CANCELLED_AÇIKLAMA` | varchar | 49 | Fatura: İptal Edilmiş (metin karşılığı) ‡ |
| `INVOICE_GRPCODE` | smallint |  | Fatura: Grup Kodu (1: Alış Faturası; 2: Satış Faturası) ‡ |
| `INVOICE_GRPCODE_AÇIKLAMA` | varchar | 44 | Fatura: Grup Kodu (metin karşılığı) ‡ |
| `INVOICE_TRCODE` | smallint |  | Fatura: Fatura türü (1: Mal alım faturası, 2: Perakende satış iade faturası, 3: Toptan satış iade faturası, 4: Alınan hizmet faturası, 5: Alınan proforma fatura, 6: alım iade faturası, 7: Perakende satış faturası, 8: Toptan satış faturası, 9: Verilen hizmet faturası, 10: Verilen proforma fatura, 13: Alınan Fiyat farkı faturası, 14: Verilen fiyat farkı faturası, 26: Müstahsil makbuzu) ‡ |
| `INVOICE_TRCODE_ADI` | varchar | 54 | Fatura: Fatura türü (metin karşılığı) ‡ |
| `INVOICE_FICHENO` | varchar | 17 | Fatura: Fatura Numarası ‡ |
| `INVOICE_DATE_` | datetime |  | Fatura: Tarih ‡ |
| `INVOICE_TIME_` | int |  | Fatura: Zaman ‡ |
| `INVOICE_DOCODE` | varchar | 33 | Fatura: Belge Numarası ‡ |
| `INVOICE_SPECODE` | varchar | 11 | Fatura: Özel Kod ‡ |
| `INVOICE_CYPHCODE` | varchar | 11 | Fatura: Yetki Kodu ‡ |
| `INVOICE_CLIENTREF` | int |  | Fatura: Cari Hesap referansı ‡ |
| `INVOICE_RECVREF` | int |  | Fatura: Borçlu Cari Hesabın (Teslimat) Referansı ‡ |
| `INVOICE_INPUT_ADDDISCOUNTS` | float |  | Fatura: Satıra Uygulanan Ek İndirimler (girişlerde) ‡ |
| `INVOICE_OUTPUT_ADDDISCOUNTS` | float |  | Fatura: Satıra Uygulanan Ek İndirimler (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALDISCOUNTS` | float |  | Fatura: Toplam İndirimler (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALDISCOUNTS` | float |  | Fatura: Toplam İndirimler (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALDISCOUNTED` | float |  | Fatura: İndirimler Satır Toplamı (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALDISCOUNTED` | float |  | Fatura: İndirimler Satır Toplamı (çıkışlarda) ‡ |
| `INVOICE_INPUT_ADDEXPENSES` | float |  | Fatura: Satıra Uygulanan Ek Masraflar (girişlerde) ‡ |
| `INVOICE_OUTPUT_ADDEXPENSES` | float |  | Fatura: Satıra Uygulanan Ek Masraflar (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALEXPENSES` | float |  | Fatura: Toplam Masraflar (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALEXPENSES` | float |  | Fatura: Toplam Masraflar (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALDEPOZITO` | float |  | Fatura: Toplam Depozito (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALDEPOZITO` | float |  | Fatura: Toplam Depozito (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALPROMOTIONS` | float |  | Fatura: Toplam Promosyonlar (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALPROMOTIONS` | float |  | Fatura: Toplam Promosyonlar (çıkışlarda) ‡ |
| `INVOICE_INPUT_TOTALVAT` | float |  | Fatura: Toplam KDV (girişlerde) ‡ |
| `INVOICE_OUTPUT_TOTALVAT` | float |  | Fatura: Toplam KDV (çıkışlarda) ‡ |
| `INVOICE_INPUT_GROSSTOTAL` | float |  | Fatura: Toplam (girişlerde) ‡ |
| `INVOICE_OUTPUT_GROSSTOTAL` | float |  | Fatura: Toplam (çıkışlarda) ‡ |
| `INVOICE_INPUT_NETTOTAL` | float |  | Fatura: Net Toplam (girişlerde) ‡ |
| `INVOICE_OUTPUT_NETTOTAL` | float |  | Fatura: Net Toplam (çıkışlarda) ‡ |
| `INVOICE_REPORTRATE` | float |  | Fatura: RD Kuru ‡ |
| `INVOICE_INPUT_REPORTNET` | float |  | Fatura: RD Tutarı (girişlerde) ‡ |
| `INVOICE_OUTPUT_REPORTNET` | float |  | Fatura: RD Tutarı (çıkışlarda) ‡ |
| `INVOICE_TRCURR` | smallint |  | Fatura: İD Türü ‡ |
| `INVOICE_TRRATE` | float |  | Fatura: İşlem dövizi kuru ‡ |
| `INVOICE_INPUT_TRNET` | float |  | Fatura: İşlem dövizi tutarı (girişlerde) ‡ |
| `INVOICE_OUTPUT_TRNET` | float |  | Fatura: İşlem dövizi tutarı (çıkışlarda) ‡ |
| `SHIPINFO_CODE` | varchar | 25 | Sevkiyat adresi: Kod ‡ |
| `SHIPINFO_NAME` | varchar | 201 | Sevkiyat adresi: Açıklama ‡ |
| `SHIPINFO_SPECODE` | varchar | 11 | Sevkiyat adresi: Özel Kod ‡ |
| `SHIPINFO_CYPHCODE` | varchar | 11 | Sevkiyat adresi: Yetki Kodu ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Ambar: Numara ‡ |
| `CAPIWHOUSE_NAME` | varchar | 51 | Ambar: Ad/açıklama ‡ |
| `CAPIDIV_NR` | smallint |  | İşyeri: Numara ‡ |
| `CAPIDIV_NAME` | varchar | 61 | İşyeri: Ad/açıklama ‡ |
| `CAPIDEPT_NR` | smallint |  | Bölüm: Numara ‡ |
| `CAPIDEPT_NAME` | varchar | 61 | Bölüm: Ad/açıklama ‡ |
| `CLCARD_CODE` | varchar | 17 | Cari hesap: Cari Hesap Kodu ‡ |
| `CLCARD_DEFINITION_` | varchar | 201 | Cari hesap: Cari Hesap Ünvanı ‡ |
| `CLCARD_SPECODE` | varchar | 11 | Cari hesap: Özel Kod ‡ |
| `CLCARD_TAXOFFICE` | varchar | 31 | Cari hesap: Vergi dairesi ‡ |
| `CLCARD_TAXNR` | varchar | 16 | Cari hesap: Vergi numarası ‡ |
| `CLCARD_CYPHCODE` | varchar | 11 | Cari hesap: Yetki Kodu ‡ |
| `CLCARD_INCHARGE` | varchar | 41 | Cari hesap: İlgili ‡ |
| `CLCARD_ACTIVE` | smallint |  | Cari hesap: Durum (0: Kullanımda, 1: Kullanım dışı) ‡ |
| `CLCARD_ACTIVE_ADI` | varchar | 35 | Cari hesap: Durum (metin karşılığı) ‡ |
| `CLCARD_CITY` | varchar | 21 | Cari hesap: Şehir Açıklaması ‡ |
| `CLCARD_TRADINGGRP` | varchar | 17 | Cari hesap: Ticari İşlem Grubu ‡ |
| `CLCARD_CARDTYPE` | smallint |  | Cari hesap: Kart tipi (1: Alıcı, 2: Satıcı, 3: Alıcı+Satıcı) ‡ |
| `CLCARD_CARDTYPE_ADI` | varchar | 40 | Cari hesap: Kart tipi (metin karşılığı) ‡ |
| `PAYPLANS_CODE` | varchar | 17 | Ödeme planı: Ödeme planı kodu ‡ |
| `PAYPLANS_DEFINITION_` | varchar | 201 | Ödeme planı: Ödeme planı açıklaması ‡ |
| `PAYPLANS_SPECODE` | varchar | 11 | Ödeme planı: Özel Kod ‡ |
| `PAYPLANS_CYPHCODE` | varchar | 11 | Ödeme planı: Yetki Kodu ‡ |
| `PROJECT_CODE` | varchar | 101 | Proje: Proje kodu ‡ |
| `PROJECT_NAME` | varchar | 101 | Proje: Proje açıklaması ‡ |
| `EMCENTER_CODE` | varchar | 101 | Masraf merkezi: Genel gider kodu ‡ |
| `EMCENTER_DEFINITION_` | varchar | 101 | Masraf merkezi: Genel gider açıklaması ‡ |
| `SLSMAN_CODE` | varchar | 25 | Satış elemanı: Satış Temsilcisi Kodu ‡ |
| `SLSMAN_DEFINITION_` | varchar | 51 | Satış elemanı: Satış Temsilcisi Açıklaması ‡ |


## LV_XXX_SALES_SERVICE_TOTAL

Hizmet hareketlerinin hizmet kartı, fatura türü ve zaman bazında toplamları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD` | int |  | Dönem numarası ‡ |
| `SRVCARD_CODE` | varchar | 25 | Hizmet kartı: Hizmet Kartı Kodu ‡ |
| `INVOICE_GRPCODE` | smallint |  | Fatura: Grup Kodu (1: Alış Faturası; 2: Satış Faturası) ‡ |
| `INVOICE_GRPCODE_TIPI` | varchar | 40 | Fatura: Grup Kodu (metin karşılığı) ‡ |
| `STLINE_CANCELLED` | smallint |  | Hareket: İptal Edilmiş (1: Evet, 0: Hayır) ‡ |
| `STLINE_CANCELLED_AÇIKLAMA` | varchar | 43 | Hareket: İptal Edilmiş (metin karşılığı) ‡ |
| `STLINE_YEAR` | int |  | Hareket tarihinden yıl ‡ |
| `STLINE_QUARTER` | int |  | Hareket tarihinden çeyrek ‡ |
| `STLINE_HALF` | int |  | Hareket tarihinden yarıyıl ‡ |
| `STLINE_MONTH` | int |  | Hareket tarihinden ay ‡ |
| `STLINE_WEEK` | int |  | Hareket tarihinden hafta ‡ |
| `STLINE_DAY` | int |  | Hareket tarihinden gün ‡ |
| `CAPIDIV_NR` | smallint |  | İşyeri: Numara ‡ |
| `CAPIDEPT_NR` | smallint |  | Bölüm: Numara ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Ambar: Numara ‡ |
| `SLSMAN_CODE` | varchar | 25 | Satış elemanı: Satış Temsilcisi Kodu ‡ |
| `STLINE_INPUT_AMOUNT` | float |  | Hareket: Miktar (girişlerde) ‡ |
| `STLINE_OUTPUT_AMOUNT` | float |  | Hareket: Miktar (çıkışlarda) ‡ |
| `STLINE_INPUT_PRICE` | float |  | Hareket: Birim fiyat (girişlerde) ‡ |
| `STLINE_OUTPUT_PRICE` | float |  | Hareket: Birim fiyat (çıkışlarda) ‡ |
| `STLINE_INPUT_TOTAL` | float |  | Hareket: Toplam (girişlerde) ‡ |
| `STLINE_OUTPUT_TOTAL` | float |  | Hareket: Toplam (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTCOST` | float |  | Hareket: Satıra Dağıtılan Maliyet (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTCOST` | float |  | Hareket: Satıra Dağıtılan Maliyet (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTDISC` | float |  | Hareket: Satıra Dağıtılan İndirim (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTDISC` | float |  | Hareket: Satıra Dağıtılan İndirim (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTEXP` | float |  | Hareket: Satıra Dağıtılan Masraf (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTEXP` | float |  | Hareket: Satıra Dağıtılan Masraf (çıkışlarda) ‡ |
| `STLINE_INPUT_DISTPROM` | float |  | Hareket: Satıra Dağıtılan Promosyon (girişlerde) ‡ |
| `STLINE_OUTPUT_DISTPROM` | float |  | Hareket: Satıra Dağıtılan Promosyon (çıkışlarda) ‡ |
| `STLINE_INPUT_VATAMNT` | float |  | Hareket: Net KDV Tutarı (girişlerde) ‡ |
| `STLINE_OUTPUT_VATAMNT` | float |  | Hareket: Net KDV Tutarı (çıkışlarda) ‡ |
| `STLINE_INPUT_VATMATRAH` | float |  | Hareket: KDV matrahı (girişlerde) ‡ |
| `STLINE_OUTPUT_VATMATRAH` | float |  | Hareket: KDV matrahı (çıkışlarda) ‡ |
| `STLINE_INPUT_OUTCOST` | float |  | Hareket: Çıkış fişi maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_OUTCOST` | float |  | Hareket: Çıkış fişi maliyeti (çıkışlarda) ‡ |
| `STLINE_INPUT_LINENET` | float |  | Hareket: Net Satır Toplamı (girişlerde) ‡ |
| `STLINE_OUTPUT_LINENET` | float |  | Hareket: Net Satır Toplamı (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFPRCOST` | float |  | Hareket: Fiyat Farkı Maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFPRCOST` | float |  | Hareket: Fiyat Farkı Maliyeti (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFREPPRICE` | float |  | Hareket: Toplam fiyat farkı (RD) (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFREPPRICE` | float |  | Hareket: Toplam fiyat farkı (RD) (çıkışlarda) ‡ |
| `STLINE_INPUT_DIFFPRCRCOST` | float |  | Hareket: Fiyat farkıyla oluşan RD maliyeti (girişlerde) ‡ |
| `STLINE_OUTPUT_DIFFPRCRCOST` | float |  | Hareket: Fiyat farkıyla oluşan RD maliyeti (çıkışlarda) ‡ |


## LV_XXX_XX_MULTIADDTAXLN

Fiş satırlarına uygulanan birden çok ek verginin tutarları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FICHEREF` | int |  | Fiş referansı ‡ |
| `LINEREF` | int |  | Kalite Kontrol Satırı referansı ‡ |
| `ADDTAXREF` | int |  | Ek Vergi Referansı ‡ |
| `ADDTAXAMOUNT` | float |  | Ek Vergi Tutarı ‡ |
| `ADDTAXAMOUNTX` | float |  | Ek vergi tutarı (ek döviz) ‡ |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](18-vergi-ve-beyanname.md#lg_xxx_addtax) |  |
