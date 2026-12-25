# İhracat Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | İthalat/ihracat operasyon fişleri * | 39 |
| [`LG_XXX_XX_INVEXIMLINES`](#lg_xxx_xx_inveximlines) | İthalat/ihracat fatura satırı bilgileri * | 31 |
| [`LG_XXX_EXIMBUSTYP`](#lg_xxx_eximbustyp) | Dış ticaret iş türleri * | 3 |
| [`L_CUSTOM`](#l_custom) | Gümrükler * | 8 |
| [`L_FREEZONE`](#l_freezone) | Serbest bölgeler * | 8 |
| [`L_FRGTYPES`](#l_frgtypes) | Taşıma türleri * | 4 |
| [`L_GTIP_CODE`](#l_gtip_code) | GTİP kodları * | 10 |
| [`L_GTIP_DEF`](#l_gtip_def) | GTİP kodu açıklamaları * | 4 |

## LG_XXX_XX_INVEXIMINFO

İthalat/ihracat operasyon fişleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `EXIMGRPTYPE` | smallint |  | 1: İthalat 2: İhracat * |
| `EXIMFCTYPE` | smallint |  | 1: İthalat İşlem Fişi 2: İhracat İşlem Fişi 3: Serbest Bölgeye İhracat Fişi * |
| `EXIMFILECODE` | varchar | 25 | Dosya Kodu * |
| `EXIMFILENAME` | varchar | 51 | Dosya Adı * |
| `INVOICEREF` | int |  | Fatura Referansı * |
| `NOTIFYCLREF` | int |  | Cari Hesap * |
| `CONSULTCLREF` | int |  | Cari Hesap * |
| `FREIGHTCLREF` | int |  | Cari Hesap * |
| `COUNTRYTYPE` | smallint |  | Varış/çıkış ülke tipi (1: AB üyesi, 2: AKÇT üyesi, 3: EFTA üyesi, 4: Pan-Avrupa menşe kümülasyonu, 5: Diğer) * |
| `COUNTRYREF` | int |  | Ülke referansı * |
| `FREEZONEREF` | int |  | Serbest bölge referansı * |
| `PAYTYPEREF` | int |  | Ödeme türü referansı * |
| `BRBANKREF` | int |  | Aracı banka referansı * |
| `CUSTOMREF` | int |  | Gümrük referansı * |
| `CUSTDOCNO` | varchar | 25 | GÇB / GGB No * |
| `CUSTDOCDATE` | datetime |  | GGB/GÇB Tarihi * |
| `VEHICLENO` | varchar | 25 | Araç numarası * |
| `RESULTDATE` | datetime |  | İntaç Tarihi * |
| `SHPTYPREF` | int |  | Teslimat şekli referansı * |
| `SHPAGNREF` | int |  | Taşıyıcı firma referansı * |
| `CURRCREREF` | int |  | İhracat Kredisi referansı * |
| `CURRCREPAR` | float |  | Döviz paritesi * |
| `TOTFREIGHT` | float |  | Navlun * |
| `TOTINSURANCE` | float |  | Sigorta * |
| `EXPRACCREF` | int |  | Genel Muhasebe Hesapları * |
| `EXPRCNTRREF` | int |  | Masraf Merkezi Referansı * |
| `REGTYPREF` | int |  | Rejim türü referansı * |
| `BANKREFNR` | varchar | 25 | Banka Referans Numarası * |
| `PCKCODESREF` | int |  | Paket kodu referansı * |
| `CAPEUNIT` | float |  | Kap adedi * |
| `FILELINENR` | smallint |  | Dosya satır numarası * |
| `EXPRAACCREF` | int |  | Masraf yansıtma hesabı referansı * |
| `EXPRACNTRREF` | int |  | Masraf yansıtma masraf merkezi referansı * |
| `RESULTDATE0` | datetime |  | Sonuç tarihi * |
| `CLOSEDDATE` | datetime |  | Kapanış tarihi * |
| `FILEREFNR` | varchar |  | Dosya referans numarası * |
| `TRNSEXPDSTTYPE` | smallint |  | Nakliye masrafı dağıtım türü * |
| `GCBETGB` | smallint |  | GÇB/ETGB belge türü * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `EXPRCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXPRACNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `EXIMFILECODE`; `EXIMFILENAME`; `INVOICEREF`; `EXIMFILECODE` + `EXIMFCTYPE` + `FILELINENR`


## LG_XXX_XX_INVEXIMLINES

İthalat/ihracat fatura satırı bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INVOICEREF` | int |  | Fatura Referansı * |
| `STTRANSREF` | int |  | Malzeme Hareketleri referansı * |
| `DIIBLINEREF` | int |  | DIIB Satırı referansı * |
| `EXIMCREDITREF` | int |  | İhracat Kredisi referansı * |
| `PRODCLREF` | int |  | Cari Hesap referansı * |
| `CUSTOMREF` | int |  | Gümrük referansı * |
| `CUSTDOCNO` | varchar | 25 | GGB Formu Numarası * |
| `CUSTDOCDATE` | datetime |  | GGB Formu Tarihi * |
| `EXIMCREPAR` | float |  | Eximbank Paritesi * |
| `DIIBPAR` | float |  | DİİB Paritesi * |
| `COUNTRYTYPE` | smallint |  | Varış/çıkış ülke tipi (1: AB üyesi, 2: AKÇT üyesi, 3: EFTA üyesi, 4: Pan-Avrupa menşe kümülasyonu, 5: Diğer) * |
| `COUNTRYREF` | int |  | Ülke referansı * |
| `PRESTATDOCNO` | varchar | 25 | Ön Statü Belge No * |
| `FZONEOUTDOCNO` | varchar | 25 | Serbest Bölge Belge Kodu * |
| `ORIGINCNTRREF` | int |  | Menşe ülke referansı * |
| `CIFTOTAL` | float |  | CIF Tutar * |
| `TMPALINEREF` | int |  | DIIB Satırı referansı * |
| `TMPAPAR` | float |  | Geçici kabul paritesi * |
| `TMPAREF` | int |  | Geçici kabul referansı * |
| `LINEFREIGHT` | float |  | Satır navlunu * |
| `LINEINSURANCE` | float |  | Satır sigortası * |
| `TAXRATE1` … `TAXRATE5` | float |  | Vergi oranı * (5 alan) * |
| `TRACKNR` | varchar |  | Paket/Koli No * |
| `PCKCODESREF` | int |  | Paket kodu referansı * |
| `CAPEUNIT` | float |  | Kap adedi * |
| `GTIPCODE` | varchar |  | GTIP Kodu * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |

**İndeksler:** `INVOICEREF` + `STTRANSREF`; `STTRANSREF`


## LG_XXX_EXIMBUSTYP

Dış ticaret iş türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 25 | İthalat/İhracat İş Kodu * |
| `DEFINITION_` | varchar | 51 | İthalat/İhracat İş Açıklaması * |

**İndeksler:** `CODE`


## L_CUSTOM

Gümrükler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CNTRNR` | int |  | Ülke numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `EDICODE` | varchar |  | EDI kodu * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CNTRNR` + `CODE`; `NAME`


## L_FREEZONE

Serbest bölgeler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CNTRNR` | int |  | Ülke numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `EDICODE` | varchar |  | EDI kodu * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CNTRNR` + `CODE`; `NAME`


## L_FRGTYPES

Taşıma türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `NAME2` | varchar |  | Açıklama 2 * |

**İndeksler:** `CODE`


## L_GTIP_CODE

GTİP kodları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `LEVEL_` | smallint |  | Seviye * |
| `CODEEMPTY` | smallint |  | Kod boş * |
| `SELECTABLE` | smallint |  | Seçilebilir * |
| `TAXRATE1` … `TAXRATE5` | float |  | Vergi oranı * (5 alan) * |

**İndeksler:** `CODE`; `LEVEL_`


## L_GTIP_DEF

GTİP kodu açıklamaları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GTIPREF` | int |  | GTİP kodu referansı * |
| `INDEX_` | int |  | Sıra * |
| `DESCRIPTION` | varchar |  | Açıklama * |

**İndeksler:** `GTIPREF`; `GTIPREF` + `INDEX_`
