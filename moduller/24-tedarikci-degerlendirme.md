# Tedarikçi ve Değerlendirme Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_SUPPASGN`](#lg_xxx_suppasgn) | Malzemenin tedarikçi/müşteri bağlantıları ‡ | 23 |
| [`LG_XXX_SUPPEVALCR`](#lg_xxx_suppevalcr) | Tedarikçi değerlendirme kriterleri * | 23 |
| [`LG_XXX_SUPPEVALCRLN`](#lg_xxx_suppevalcrln) | Değerlendirme kriteri satırları * | 11 |
| [`LG_XXX_SPEVALLNSCORE`](#lg_xxx_spevallnscore) | Kriter puan aralıkları * | 12 |
| [`LG_XXX_SUPPCRSET`](#lg_xxx_suppcrset) | Değerlendirme kriter setleri * | 32 |
| [`LG_XXX_SUPPCRSETLN`](#lg_xxx_suppcrsetln) | Kriter seti satırları * | 9 |
| [`LG_XXX_SUPPCRSETSUB`](#lg_xxx_suppcrsetsub) | Kriter seti alt satırları * | 11 |
| [`LG_XXX_SUPPEVALFICHE`](#lg_xxx_suppevalfiche) | Tedarikçi değerlendirme fişleri * | 24 |
| [`LG_XXX_SUPPEVALTRANS`](#lg_xxx_suppevaltrans) | Tedarikçi değerlendirme sonuçları * | 18 |
| [`LG_XXX_SUPPEVALTRSET`](#lg_xxx_suppevaltrset) | Kriter bazında değerlendirme sonuçları * | 11 |
| [`LG_XXX_SUPPEVALTRSUB`](#lg_xxx_suppevaltrsub) | Alt kriter bazında değerlendirme sonuçları * | 14 |

## LG_XXX_SUPPASGN

Malzemenin tedarikçi/müşteri bağlantıları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `SUPPLYTYPE` | smallint |  | Türü (1: Müşteri, 2: Tedarikçi) * |
| `PRIORITY` | smallint |  | Öncelik * |
| `LINENR` | smallint |  | Satır Numarası * |
| `CLIENTREF` | int |  | Cari Hesap referansı * |
| `CLCARDTYPE` | smallint |  | Cari Hesap Türü (0: Alıcı, 1: Satıcı, 2: Alıcı+Satıcı) * |
| `KKKCHECK` | smallint |  | K.K. işlemi Yapılmadığında (0: İşleme Devam Edilecek, 1: Kullanıcı Uyarılacak, 2: İşlem Durdurulacak) * |
| `LEADTIME` | smallint |  | Teslim/Temin Zamanı * |
| `MAXQUANTITY` | float |  | Azami Miktar * |
| `MINQUANTITY` | float |  | Asgari Miktar * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `SPECIALIZED` | smallint |  | Özelleştirilmiş (0: Hayır, 1: Evet) * |
| `ICUSTSUPCODE` | varchar | 25 | Müşteri / Tedarikçi Kodu * |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu * |
| `ICUSTSUPNAME` | varchar | 51 | Müşteri / Tedarikçi Açıklaması * |
| `QTYDEPLEADTIME` | float |  | Miktar bağımlı teslim/temin süresi * |
| `PACKETREF` | int |  | Malzemeler referansı * |
| `PACKAGINGAMNT` | float |  | Paketleme tutarı * |
| `PACKAGINGUOMREF` | int |  | Birim seti log. referansı * |
| `PACKETUSETYPE` | smallint |  | Paket kullanım türü * |
| `ORDPERC` | float |  | Cari Hesap Sipariş Oranı (%) * |
| `ORDFREQ` | smallint |  | Cari Hesap Sipariş Periyodu (Gün) * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

**İndeksler:** `ITEMREF` + `LINENR` + `LOGICALREF`; `ITEMREF` + `CLIENTREF` + `CLCARDTYPE` + `LOGICALREF`; `CLIENTREF` + `SUPPLYTYPE` + `ITEMREF` + `LOGICALREF`


## LG_XXX_SUPPEVALCR

Tedarikçi değerlendirme kriterleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var * |
| `DEFAULT_` | smallint |  | Öndeğer * |
| `CRTYPE` | smallint |  | Tür * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`; `NAME`


## LG_XXX_SUPPEVALCRLN

Değerlendirme kriteri satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SPEVALCRREF` | int |  | Değerlendirme kriteri referansı * |
| `LINENO_` | smallint |  | Satır numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `CRTYPE` | smallint |  | Tür * |
| `FORMULA` | varchar |  | Formül * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `SPEVALCRREF` + `CODE`; `SPEVALCRREF` + `LINENO_`


## LG_XXX_SPEVALLNSCORE

Kriter puan aralıkları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SPEVALCRREF` | int |  | Değerlendirme kriteri referansı * |
| `SPEVALCRLNREF` | int |  | Değerlendirme kriteri satırı referansı * |
| `VALUETYPE` | smallint |  | Değer türü * |
| `VALUE_` | float |  | Değer * |
| `SCORE` | float |  | Puan * |
| `VALUEDESC` | varchar |  | Değer açıklaması * |
| `LINENO_` | smallint |  | Satır numarası * |
| `WFSTATUS` | int |  | İş akışı durumu * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `SPEVALCRREF` + `SPEVALCRLNREF` + `LINENO_`


## LG_XXX_SUPPCRSET

Değerlendirme kriter setleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `CLIENTCODE` | varchar |  | Cari Hesap Kodu * |
| `CLSPECODE` | varchar |  | Cari Hesap Özel Kodu * |
| `CLSPECODE1` | varchar |  | Cari hesap özel kodu 1 * |
| `CLSPECODE2` | varchar |  | Cari hesap özel kodu 2 * |
| `CLSPECODE3` | varchar |  | Cari hesap özel kodu 3 * |
| `CLSPECODE4` | varchar |  | Cari hesap özel kodu 4 * |
| `TRADINGGRP` | varchar |  | Ticari İşlem Grubu * |
| `CITYCODE` | varchar |  | Şehir kodu * |
| `TOWNCODE` | varchar |  | İlçe kodu * |
| `DISTRICTCODE` | varchar |  | Semt Kodu * |
| `COUNTRYCODE` | varchar |  | Ülke Kodu * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`; `NAME`


## LG_XXX_SUPPCRSETLN

Kriter seti satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SPEVALCRSETREF` | int |  | Değerlendirme kriter seti referansı * |
| `SPEVALCRREF` | int |  | Değerlendirme kriteri referansı * |
| `LINENO_` | smallint |  | Satır numarası * |
| `WEIGHT` | float |  | Ağırlık * |
| `WFSTATUS` | int |  | İş akışı durumu * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `SPEVALCRSETREF` + `SPEVALCRREF`; `SPEVALCRSETREF` + `LINENO_`


## LG_XXX_SUPPCRSETSUB

Kriter seti alt satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SPEVALCRSETREF` | int |  | Değerlendirme kriter seti referansı * |
| `SPEVALCRSETLNREF` | int |  | Kriter seti satırı referansı * |
| `SPEVALCRREF` | int |  | Değerlendirme kriteri referansı * |
| `SPEVALCRLNREF` | int |  | Değerlendirme kriteri satırı referansı * |
| `LINENO_` | smallint |  | Satır numarası * |
| `WEIGHT` | float |  | Ağırlık * |
| `WFSTATUS` | int |  | İş akışı durumu * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `SPEVALCRSETLNREF` + `SPEVALCRLNREF`; `SPEVALCRSETLNREF` + `LINENO_`


## LG_XXX_SUPPEVALFICHE

Tedarikçi değerlendirme fişleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHENO` | varchar |  | Fiş Numarası * |
| `DATE_` | datetime |  | Tarih * |
| `TIME_` | int |  | Zaman * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `ITEMDEPEND` | smallint |  | Malzemeye bağlı * |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var * |
| `EXPLANATION` | varchar |  | Açıklama * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `FICHENO`


## LG_XXX_SUPPEVALTRANS

Tedarikçi değerlendirme sonuçları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SPEVALFICHEREF` | int |  | Değerlendirme fişi referansı * |
| `FICHENO` | varchar |  | Fiş Numarası * |
| `DATE_` | datetime |  | Tarih * |
| `TIME_` | int |  | Zaman * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `CLIENTREF` | int |  | Cari hesap referansı * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `SPEVALCRSETREF` | int |  | Değerlendirme kriter seti referansı * |
| `SCORE` | float |  | Puan * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `FICHENO`


## LG_XXX_SUPPEVALTRSET

Kriter bazında değerlendirme sonuçları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SPEVALFICHEREF` | int |  | Değerlendirme fişi referansı * |
| `SPEVALTRANSREF` | int |  | Değerlendirme hareketi referansı * |
| `SPEVALCRSETREF` | int |  | Değerlendirme kriter seti referansı * |
| `SPEVALCRREF` | int |  | Değerlendirme kriteri referansı * |
| `CLIENTREF` | int |  | Cari hesap referansı * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `LINENO_` | smallint |  | Satır numarası * |
| `WEIGHT` | float |  | Ağırlık * |
| `SCORE` | float |  | Puan * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |


## LG_XXX_SUPPEVALTRSUB

Alt kriter bazında değerlendirme sonuçları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SPEVALFICHEREF` | int |  | Değerlendirme fişi referansı * |
| `SPEVALTRANSREF` | int |  | Değerlendirme hareketi referansı * |
| `SPEVALTRSETREF` | int |  | Değerlendirme seti hareketi referansı * |
| `SPEVALCRSETREF` | int |  | Değerlendirme kriter seti referansı * |
| `SPEVALCRSETLNREF` | int |  | Kriter seti satırı referansı * |
| `SPEVALCRREF` | int |  | Değerlendirme kriteri referansı * |
| `SPEVALCRLNREF` | int |  | Değerlendirme kriteri satırı referansı * |
| `CLIENTREF` | int |  | Cari hesap referansı * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `LINENO_` | smallint |  | Satır numarası * |
| `WEIGHT` | float |  | Ağırlık * |
| `SCORE` | float |  | Puan * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
