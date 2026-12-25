# Birim, Barkod ve Varyant Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) | Birim setleri | 21 |
| [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) | Birim setindeki birimler | 21 |
| [`LG_XXX_UNITSETC`](#lg_xxx_unitsetc) | Birim setleri arasındaki çevrim katsayıları ‡ | 5 |
| [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) | Malzemeye atanan birimler, ölçüler ve kullanım yerleri | 33 |
| [`LG_XXX_UNITBARCODE`](#lg_xxx_unitbarcode) | Malzeme birimlerinin barkodları | 23 |
| [`LG_XXX_BARCODETMP`](#lg_xxx_barcodetmp) | Barkod şablonları * | 19 |
| [`LG_XXX_VARIANT`](#lg_xxx_variant) | Malzeme varyantları ‡ | 40 |
| [`LG_XXX_VRNTCHARASGN`](#lg_xxx_vrntcharasgn) | Varyanta atanan özellik değerleri * | 10 |
| [`LG_XXX_XX_GNTOTVRNT`](#lg_xxx_xx_gntotvrnt) | Varyantların ambar bazında genel toplamları * | 42 |
| [`LG_XXX_XX_VRNTINVENS`](#lg_xxx_xx_vrntinvens) | Varyantların aylık alış/satış toplamları (yeni sürümlerde yerini LV_XXX_XX_VRNTINVENS görünümü aldı, bu tabloya artık yazılmıyor) | 20 |
| [`LG_XXX_XX_VRNTINVTOT`](#lg_xxx_xx_vrntinvtot) | Varyantların günlük ambar toplamları (yeni sürümlerde yerini LV_XXX_XX_VRNTINVTOT görünümü aldı, bu tabloya artık yazılmıyor) | 45 |
| [`LG_XXX_VRNTGENERICINF`](#lg_xxx_vrntgenericinf) | Varyant ek bilgileri * | 8 |
| [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) | Dağıtım şablonları ‡ | 19 |
| [`LG_XXX_DISTLINE`](#lg_xxx_distline) | Dağıtım şablonu satırları ‡ | 5 |

## LG_XXX_UNITSETF

Birim setleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Birim seti kodu |
| `NAME` | varchar | 51 | Birim seti açıklaması |
| `CARDTYPE` | smallint |  | Kayıt türü (1: Uzunluk ölçüleri, 2: Alan ölçüleri, 3: Hacim ölçüleri, 4: Ağırlık ölçüleri, 5: Kullanıcı tanımlı ölçüler) * |
| `SPECITEM` | smallint |  | Malzeme/hizmet kartına özel (0: Hayır, 1: Evet) * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `WFSTATUS` | int |  | Kullanımda Değil * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`; `CARDTYPE` + `CODE`; `CARDTYPE` + `NAME`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_UNITSETL

Birim setindeki birimler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 11 | Birim kodu |
| `NAME` | varchar | 51 | Birim açıklaması |
| `UNITSETREF` | int |  | Birim Seti Referansı |
| `LINENR` | smallint |  | Satır Numarası * |
| `MAINUNIT` | smallint |  | Ana birim (0: Hayır, 1: Evet) |
| `CONVFACT1` | float |  | Çevrim Katsayısı |
| `CONVFACT2` | float |  | Çevrim Katsayısı |
| `WIDTH` | float |  | Genişlik * |
| `LENGTH` | float |  | Uzunluk * |
| `HEIGHT` | float |  | Yükseklik * |
| `AREA` | float |  | Alan * |
| `VOLUME_` | float |  | Hacim * |
| `WEIGHT` | float |  | Ağırlık * |
| `WIDTHREF` | int |  | Genişlik birim referansı * |
| `LENGTHREF` | int |  | Uzunluk Birim referansı * |
| `HEIGHTREF` | int |  | Yükseklik Birimi referansı * |
| `AREAREF` | int |  | Alan Birim Referansı * |
| `VOLUMEREF` | int |  | Birim hacim referansı * |
| `WEIGHTREF` | int |  | Ağırlık birim referansı * |
| `DIVUNIT` | smallint |  | Bölünebilir (0: Hayır, 1: Evet) * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `UNITSETREF` | [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) |  |
| `WIDTHREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `LENGTHREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `HEIGHTREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `AREAREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `VOLUMEREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `WEIGHTREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |

**İndeksler:** `LOGICALREF` + `CODE`; `NAME` + `LOGICALREF`; `UNITSETREF` + `LINENR` + `LOGICALREF`


## LG_XXX_UNITSETC

Birim setleri arasındaki çevrim katsayıları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PARENTUSREF` | int |  | Ana Birim referansı * |
| `CHILDUSREF` | int |  | Alt Birim referansı * |
| `CONVFACT1` | float |  | Çevrim Katsayısı * |
| `CONVFACT2` | float |  | Çevrim Katsayısı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PARENTUSREF` | [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) |  |
| `CHILDUSREF` | [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) |  |

**İndeksler:** `PARENTUSREF` + `CHILDUSREF`


## LG_XXX_ITMUNITA

Malzemeye atanan birimler, ölçüler ve kullanım yerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı (ITEMS) |
| `LINENR` | smallint |  | Satır Numarası |
| `UNITLINEREF` | int |  | Birim referansı(UNITSETL) |
| `BARCODE` | varchar | 25 | Barkod * |
| `MTRLCLAS` | smallint |  | Malzeme Yönetimi Kullanım Yeri * |
| `PURCHCLAS` | smallint |  | Satınalma Kullanım Yeri * |
| `SALESCLAS` | smallint |  | Satış ve Dağıtım Kullanım Yeri * |
| `MTRLPRIORITY` | smallint |  | Malzeme Yönetimi Önceliği * |
| `PURCHPRIORTY` | smallint |  | Alış önceliği * |
| `SALESPRIORITY` | smallint |  | Satış dağıtım önceliği * |
| `WIDTH` | float |  | Genişlik * |
| `LENGTH` | float |  | Uzunluk * |
| `HEIGHT` | float |  | Yükseklik * |
| `AREA` | float |  | Alan * |
| `VOLUME_` | float |  | Hacim * |
| `WEIGHT` | float |  | Ağırlık * |
| `WIDTHREF` | int |  | Genişlik birim referansı * |
| `LENGTHREF` | int |  | Uzunluk Birim referansı * |
| `HEIGHTREF` | int |  | Yükseklik Birimi referansı * |
| `AREAREF` | int |  | Alan Birim Referansı * |
| `VOLUMEREF` | int |  | Birim hacim referansı * |
| `WEIGHTREF` | int |  | Ağırlık birim referansı * |
| `GROSSVOLUME` | float |  | Brüt Hacim * |
| `GROSSWEIGHT` | float |  | Brüt Ağırlık |
| `GROSSVOLREF` | int |  | Brüt Hacim Birim referansı * |
| `GROSSWGHTREF` | int |  | Brüt Ağırlık Birim referansı * |
| `CONVFACT1` | float |  | Çevrim Katsayısı |
| `CONVFACT2` | float |  | Çevrim Katsayısı |
| `EXTACCESSFLAGS` | int |  | 1. E-iş ortamında geçerli 2. Satış noktalarında geçerli * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UNITLINEREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `LENGTHREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `WIDTHREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `HEIGHTREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `AREAREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `VOLUMEREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `WEIGHTREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `GROSSVOLREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `GROSSWGHTREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |

**İndeksler:** `ITEMREF` + `LINENR` + `LOGICALREF`; `BARCODE` + `LOGICALREF`; `UNITLINEREF` + `ITEMREF`; `UNITLINEREF` + `LOGICALREF`


## LG_XXX_UNITBARCODE

Malzeme birimlerinin barkodları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ITMUNITAREF` | int |  | Malzeme birimi referansı † |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `VARIANTREF` | int |  | Varyant referansı * |
| `UNITLINEREF` | int |  | Birim referansı(UNITSETL) |
| `LINENR` | smallint |  | Satır numarası |
| `BARCODE` | varchar |  | Barkod |
| `TYP` | smallint |  | Tür * |
| `WBARCODESHIFT` | smallint |  | Terazi barkodu kaydırma * |
| `GLOBALID` | varchar |  | Global kimlik * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |

**İndeksler:** `ITMUNITAREF` + `TYP` + `LINENR`; `ITEMREF` + `VARIANTREF` + `UNITLINEREF` + `TYP` + `LINENR`; `BARCODE`; `GLOBALID`


## LG_XXX_BARCODETMP

Barkod şablonları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `DEFINITION_` | varchar |  | Açıklama * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `BARCODETYPE` | smallint |  | Barkod türü * |
| `CONTROLDIGIT` | smallint |  | Kontrol basamağı * |
| `TMPREF` | int |  | Şablon referansı * |
| `UNITSETLNNR` | int |  | Birim seti satır numarası * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`


## LG_XXX_VARIANT

Malzeme varyantları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası ‡ |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `CARDTYPE` | smallint |  | Kart Türü * |
| `CODE` | varchar |  | Kod ‡ |
| `NAME` | varchar |  | Ad/açıklama ‡ |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `UNITSETREF` | int |  | Birim Seti Referansı * |
| `QCCSETREF` | int |  | Kalite Kontrol Kriter Seti Referansı * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var * |
| `USEDINPERIODS` | smallint |  | Diğer dönemlerde kullanıldı * |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı * |
| `CREATEDIN` | smallint |  | Oluşturulduğu yer * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `NAME2` | varchar |  | Açıklama 2 * |
| `SPECODE2` | varchar |  | Özel kod 2 * |
| `SPECODE3` | varchar |  | Özel kod 3 * |
| `SPECODE4` | varchar |  | Özel kod 4 * |
| `SPECODE5` | varchar |  | Özel kod 5 * |
| `STGRPCODE` | varchar |  | Malzeme Grup Kodu * |
| `PRODUCERCODE` | varchar |  | Üretici Kodu * |
| `IMAGEINC` | smallint |  | Resim var * |
| `GTIPCODE` | varchar |  | GTIP Kodu * |
| `PORDAMNTTOLERANCE` | float |  | Satınalma siparişi miktar toleransı * |
| `SORDAMNTTOLERANCE` | float |  | Satış siparişi miktar toleransı * |
| `IMAGE2INC` | smallint |  | İkinci resim var * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `UNITSETREF` | [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) | * |

**İndeksler:** `ITEMREF` + `CODE`; `ITEMREF` + `NAME`; `ITEMREF` + `ACTIVE` + `CODE`; `ITEMREF` + `ACTIVE` + `NAME`; `ACTIVE` + `ITEMREF` + `CODE` + `NAME`; `ITEMREF`


## LG_XXX_VRNTCHARASGN

Varyanta atanan özellik değerleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `CHARCODEREF` | int |  | Özellik Kodu Referansı * |
| `CHARVALREF` | int |  | Özellik değeri referansı * |
| `LINENR` | smallint |  | Satır numarası * |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |
| `CHARCODEREF` | [`LG_XXX_CHARCODE`](01-malzeme.md#lg_xxx_charcode) | * |

**İndeksler:** `VARIANTREF` + `CHARCODEREF` + `CHARVALREF`; `VARIANTREF` + `LINENR`; `ITEMREF` + `VARIANTREF` + `CHARCODEREF` + `CHARVALREF`; `ITEMREF` + `VARIANTREF` + `LINENR`; `CHARVALREF` + `CHARCODEREF` + `VARIANTREF`; `VARIANTREF`


## LG_XXX_XX_GNTOTVRNT

Varyantların ambar bazında genel toplamları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `INVENNO` | smallint |  | Ambar Numarası * |
| `PLNPRODIN` | float |  | Planlama (üretimden girişler) * |
| `PLNPRODOUT` | float |  | Planlama Sarflar/Fireler * |
| `PLNOTHERIN` | float |  | Planlama (diğer girişler) * |
| `PLNOTHEROUT` | float |  | Planlama (diğer çıkışlar) * |
| `PLNWHOUSEIN` | float |  | Planlama (ambardan girişler) * |
| `PLNWHOUSEOUT` | float |  | Planlama (ambardan çıkışlar) * |
| `TEMPIN` | float |  | Konsinye Girişler * |
| `TEMPOUT` | float |  | Konsinye Çıkışlar * |
| `RESERVED` | float |  | Rezerve miktarı * |
| `ACTPORDER` | float |  | Verilen siparişler * |
| `RECEIVED` | float |  | Sevkedilen Alış Siparişleri * |
| `ACTPRODIN` | float |  | Gerçekleşen Üretimden Girişler * |
| `ACTOTHERIN` | float |  | Gerçekleşen Diğer Girişler * |
| `ACTSORDER` | float |  | Alınan Siparişler * |
| `SHIPPED` | float |  | Alınan siparişlerden sevk edilen * |
| `ACTWASTE` | float |  | Gerçekleşen Sarf / Fire * |
| `ACTOTHEROUT` | float |  | Gerçekleşen Diğer Çıkışlar * |
| `TRANSFERRED` | float |  | Açılış tutarı * |
| `AVGVALUE` | float |  | Ortalama Değer * |
| `AVGCURRVAL` | float |  | Ortalama Değer (Raporlama Dövizi) * |
| `PURAMNT` | float |  | Alımlar Miktarı * |
| `PURCASH` | float |  | Alımlar Tutarı * |
| `PURCURR` | float |  | Alımlar Tutarı (RD) * |
| `SALAMNT` | float |  | Satış Miktarı * |
| `SALCASH` | float |  | Satış Tutarı * |
| `SALCURR` | float |  | Satış Tutarı (RD) * |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi * |
| `ONHAND` | float |  | Eldekiler * |
| `ACTWHOUSEIN` | float |  | Gerçekleşen Ambar Girişleri * |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen Ambar Çıkışları * |
| `COUNTADD` | float |  | Sayım Fazlası * |
| `COUNTDEC` | float |  | Sayım Eksiği * |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı * |
| `ONVEHICLE` | float |  | Dağıtımda * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `PLNRSRVPRODIN` | float |  | Planlanan rezerve (üretimden giriş) * |
| `PLNRSRVPRODOUT` | float |  | Planlanan rezerve (üretime çıkış) * |
| `PLNRSRVWHOUSEIN` | float |  | Planlanan rezerve (ambar girişi) * |
| `PLNRSRVWHOUSEOUT` | float |  | Planlanan rezerve (ambar çıkışı) * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |

**İndeksler:** `VARIANTREF` + `INVENNO`; `STOCKREF` + `VARIANTREF` + `INVENNO`; `INVENNO` + `STOCKREF` + `VARIANTREF`


## LG_XXX_XX_VRNTINVENS

Varyantların aylık alış/satış toplamları (yeni sürümlerde yerini LV_XXX_XX_VRNTINVENS görünümü aldı, bu tabloya artık yazılmıyor)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `INVENNO` | smallint |  | Ambar Numarası * |
| `MONTH_` | smallint |  | Ay * |
| `SALES_AMOUNT` | float |  | Satış Miktarı * |
| `SALES_CASHAMNT` | float |  | Satış Tutarı * |
| `SALES_CURRAMNT` | float |  | Satış Tutarı (RD) * |
| `SALES_VATAMNT` | float |  | Satış KDV tutarı * |
| `SALES_DISCAMNT` | float |  | Satış indirim tutarı * |
| `SALES_RETAMNT` | float |  | Satış iade miktarı * |
| `PURCHASES_AMOUNT` | float |  | Alımlar Miktarı * |
| `PURCHASES_CASHAMNT` | float |  | Alımlar Tutarı * |
| `PURCHASES_CURRAMNT` | float |  | Alış tutarı (RD) * |
| `PURCHASES_VATAMNT` | float |  | Alış KDV tutarı * |
| `PURCHASES_DISCAMNT` | float |  | Alış indirim tutarı * |
| `PURCHASES_RETAMNT` | float |  | Alış iade miktarı * |
| `YEAR_` | smallint |  | Yıl * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `MTRLINC` | smallint |  | Malzemeyi içerir * |
| `VIRTUALINVEN` | smallint |  | Sanal ambar * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |

**İndeksler:** `PURCHASES_CASHAMNT` + `INVENNO` + `MONTH_` + `PURCHASES_AMOUNT`; `STOCKREF` + `PURCHASES_CASHAMNT` + `INVENNO` + `MONTH_` + `PURCHASES_AMOUNT`


## LG_XXX_XX_VRNTINVTOT

Varyantların günlük ambar toplamları (yeni sürümlerde yerini LV_XXX_XX_VRNTINVTOT görünümü aldı, bu tabloya artık yazılmıyor)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `INVENNO` | smallint |  | Ambar Numarası |
| `DATE_` | datetime |  | Tarih * |
| `PLNPRODIN` | float |  | Planlama (üretimden girişler) * |
| `PLNPRODOUT` | float |  | Planlama Sarflar/Fireler * |
| `PLNOTHERIN` | float |  | Planlama (diğer girişler) * |
| `PLNOTHEROUT` | float |  | Planlama (diğer çıkışlar) * |
| `PLNWHOUSEIN` | float |  | Planlama (ambardan girişler) * |
| `PLNWHOUSEOUT` | float |  | Planlama (ambardan çıkışlar) * |
| `TEMPIN` | float |  | Konsinye Girişler * |
| `TEMPOUT` | float |  | Konsinye Çıkışlar * |
| `RESERVED` | float |  | Rezerve miktarı * |
| `ACTPORDER` | float |  | Verilen siparişler * |
| `RECEIVED` | float |  | Sevkedilen Alış Siparişleri * |
| `ACTPRODIN` | float |  | Gerçekleşen Üretimden Girişler * |
| `ACTOTHERIN` | float |  | Gerçekleşen Diğer Girişler * |
| `ACTSORDER` | float |  | Alınan Siparişler * |
| `SHIPPED` | float |  | Alınan siparişlerden sevk edilen * |
| `ACTWASTE` | float |  | Gerçekleşen Sarf / Fire * |
| `ACTOTHEROUT` | float |  | Gerçekleşen Diğer Çıkışlar * |
| `TRANSFERRED` | float |  | Açılış tutarı * |
| `AVGVALUE` | float |  | Ortalama Değer * |
| `AVGCURRVAL` | float |  | Ortalama Değer (Raporlama Dövizi) * |
| `PURAMNT` | float |  | Alımlar Miktarı * |
| `PURCASH` | float |  | Alımlar Tutarı * |
| `PURCURR` | float |  | Alımlar Tutarı (RD) * |
| `SALAMNT` | float |  | Satış Miktarı * |
| `SALCASH` | float |  | Satış Tutarı * |
| `SALCURR` | float |  | Satış Tutarı (RD) * |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi * |
| `ONHAND` | float |  | Eldekiler |
| `ACTWHOUSEIN` | float |  | Gerçekleşen Ambar Girişleri * |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen Ambar Çıkışları * |
| `COUNTADD` | float |  | Sayım Fazlası * |
| `COUNTDEC` | float |  | Sayım Eksiği * |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı * |
| `ONVEHICLE` | float |  | Dağıtımda * |
| `VARIANTREF` | int |  | Varyant referansı |
| `INVENCOSTGRP` | smallint |  | Ambar maliyet grubu * |
| `MEETPLANIN` | float |  | Planlanan girişle karşıla * |
| `PLNRSRVPRODIN` | float |  | Planlanan rezerve (üretimden giriş) * |
| `PLNRSRVPRODOUT` | float |  | Planlanan rezerve (üretime çıkış) * |
| `PLNRSRVWHOUSEIN` | float |  | Planlanan rezerve (ambar girişi) * |
| `PLNRSRVWHOUSEOUT` | float |  | Planlanan rezerve (ambar çıkışı) * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |

**İndeksler:** `VARIANTREF` + `INVENNO` + `DATE_`; `STOCKREF` + `VARIANTREF` + `INVENNO` + `DATE_`; `INVENNO` + `STOCKREF` + `VARIANTREF` + `DATE_`


## LG_XXX_VRNTGENERICINF

Varyant ek bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TYP` | smallint |  | Tür * |
| `CARDREF` | int |  | Kart Referansı * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `LDATA` | image |  | İkili veri içeriği * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |

**İndeksler:** `TYP` + `CARDREF`; `TYP` + `ITEMREF`


## LG_XXX_DISTTEMP

Dağıtım şablonları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 25 | Dağıtım Şablonu Kodu * |
| `NAME` | varchar | 51 | Dağıtım Şablonu Açıklaması * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `UOMREF` | int |  | Birim referansı * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |

**İndeksler:** `UOMREF` + `ITEMREF` + `CODE`; `UOMREF` + `ITEMREF` + `NAME`; `BEGDATE` + `ENDDATE` + `ITEMREF` + `UOMREF` + `LOGICALREF`; `UOMREF` + `LOGICALREF`


## LG_XXX_DISTLINE

Dağıtım şablonu satırları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DISTTEMPREF` | int |  | Dağıtım Şablonu referansı * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `DISTFACT` | float |  | Dağıtım Katsayısı * |
| `LINENO_` | smallint |  | Satır Numarası * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

**İndeksler:** `DISTTEMPREF` + `LINENO_`; `ITEMREF` + `LOGICALREF`
