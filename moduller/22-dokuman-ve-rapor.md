# Doküman, Ek Alan ve Rapor Tasarımı Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_PERDOC`](#lg_xxx_xx_perdoc) | Dönem dokümanları (ör. malzeme resmi) * | 6 |
| [`LG_XXX_XX_FOLDER`](#lg_xxx_xx_folder) | Fiş ve kayıtlara bağlı doküman katalogları * | 3 |
| [`LG_XXX_FIRMDOC`](#lg_xxx_firmdoc) | Firma dokümanları * | 6 |
| [`LG_XXX_LOGREP`](#lg_xxx_logrep) | İzleme (log) kayıtları * | 7 |
| [`LG_XXX_DEFNFLDSCARDV`](#lg_xxx_defnfldscardv) | Kartların tanımlı (ek) alan değerleri * | 108 |
| [`LG_XXX_XX_DEFNFLDSTRANV`](#lg_xxx_xx_defnfldstranv) | Fişlerin tanımlı (ek) alan değerleri * | 108 |
| [`L_DEFNFLDSD`](#l_defnfldsd) | Tanımlı (ek) alan tanımları * | 13 |
| [`L_MANDFLDS`](#l_mandflds) | Zorunlu alan tanımları * | 112 |
| [`L_RPFILTS`](#l_rpfilts) | Rapor filtreleri * | 23 |
| [`L_RPLAYS`](#l_rplays) | Rapor tasarımları * | 23 |

## LG_XXX_XX_PERDOC

Dönem dokümanları (ör. malzeme resmi) *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel Adres * |
| `INFOTYP` | smallint |  | İç kullanım * |
| `INFOREF` | int |  | İç kullanım * |
| `DOCTYP` | int |  | İç kullanım * |
| `DOCNR` | int |  | İç kullanım * |
| `LDATA` | image |  | İç kullanım * |

**İndeksler:** `LREF` + `INFOTYP` + `INFOREF` + `DOCTYP` + `DOCNR`; `LREF`


## LG_XXX_XX_FOLDER

Fiş ve kayıtlara bağlı doküman katalogları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LINETYPE` | smallint |  | Satır Tipi * |
| `FPATH` | varchar | 201 | Dosya yolu * |

**İndeksler:** `LINETYPE`


## LG_XXX_FIRMDOC

Firma dokümanları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel adres * |
| `INFOTYP` | smallint |  | İç kullanım * |
| `INFOREF` | int |  | İç kullanım * |
| `DOCTYP` | int |  | İç kullanım * |
| `DOCNR` | int |  | İç kullanım * |
| `LDATA` | image |  | İç kullanım * |

**İndeksler:** `INFOTYP` + `INFOREF` + `DOCTYP` + `DOCNR` + `LREF`; `LREF`


## LG_XXX_LOGREP

İzleme (log) kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LOGTYPE` | smallint |  | İzleme Türü * |
| `LINENR` | int |  | Satır Numarası * |
| `LINETYPE` | smallint |  | Log satır türü (0: Açıklama; 1: Geçerli hareket; 2: Hatalı hareket) * |
| `LINEEXP` | varchar | 121 | Satır Açıklaması * |
| `MSGNUM1` | int |  | Mesaj Numarası 1 * |
| `MSGNUM2` | int |  | Mesaj Numarası 2 * |

**İndeksler:** `LOGTYPE` + `LINENR`


## LG_XXX_DEFNFLDSCARDV

Kartların tanımlı (ek) alan değerleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `MODULENR` | smallint |  | Modül Numarası (4: Fatura; 5: Cari Hesap; 6: Malzeme) * |
| `LEVEL_` | smallint |  | Seviye (0: Ana Kayıt; 1: Satır) * |
| `PARENTREF` | int |  | Modül Numarası referansı * |
| `OWNERREF` | int |  | Malzeme Hareketleri referansı * |
| `TEXTFLDS1` | varchar | 51 | Kullanıcı tanımlı alan 1 (text) * |
| `TEXTFLDS2` | varchar | 51 | Kullanıcı tanımlı alan 2 (text) * |
| `TEXTFLDS3` | varchar | 51 | Kullanıcı tanımlı alan 3 (text) * |
| `TEXTFLDS4` | varchar | 51 | Kullanıcı tanımlı alan 4 (text) * |
| `TEXTFLDS5` | varchar | 51 | Kullanıcı tanımlı alan 5 (text) * |
| `TEXTFLDS6` | varchar | 51 | Kullanıcı tanımlı alan 6 (text) * |
| `TEXTFLDS7` | varchar | 51 | Kullanıcı tanımlı alan 7 (text) * |
| `TEXTFLDS8` | varchar | 51 | Kullanıcı tanımlı alan 8 (text) * |
| `TEXTFLDS9` | varchar | 51 | Kullanıcı tanımlı alan 9 (text) * |
| `TEXTFLDS10` | varchar | 51 | Kullanıcı tanımlı alan 10 (text) * |
| `TEXTFLDS11` | varchar | 51 | Kullanıcı tanımlı alan 11 (text) * |
| `TEXTFLDS12` | varchar | 51 | Kullanıcı tanımlı alan 12 (text) * |
| `TEXTFLDS13` | varchar | 51 | Kullanıcı tanımlı alan 13 (text) * |
| `TEXTFLDS14` | varchar | 51 | Kullanıcı tanımlı alan 14 (text) * |
| `TEXTFLDS15` | varchar | 51 | Kullanıcı tanımlı alan 15 (text) * |
| `TEXTFLDS16` | varchar | 51 | Kullanıcı tanımlı alan 16 (text) * |
| `TEXTFLDS17` | varchar | 51 | Kullanıcı tanımlı alan 17 (text) * |
| `TEXTFLDS18` | varchar | 51 | Kullanıcı tanımlı alan 18 (text) * |
| `TEXTFLDS19` | varchar | 51 | Kullanıcı tanımlı alan 19 (text) * |
| `TEXTFLDS20` | varchar | 51 | Kullanıcı tanımlı alan 20 (text) * |
| `TEXTFLDS21` | varchar | 51 | Kullanıcı tanımlı alan 21 (text) * |
| `TEXTFLDS22` | varchar | 51 | Kullanıcı tanımlı alan 22 (text) * |
| `TEXTFLDS23` | varchar | 51 | Kullanıcı tanımlı alan 23 (text) * |
| `TEXTFLDS24` | varchar | 51 | Kullanıcı tanımlı alan 24 (text) * |
| `TEXTFLDS25` | varchar | 51 | Kullanıcı tanımlı alan 25 (text) * |
| `TEXTFLDS26` | varchar | 51 | Kullanıcı tanımlı alan 26 (text) * |
| `TEXTFLDS27` | varchar | 51 | Kullanıcı tanımlı alan 27 (text) * |
| `TEXTFLDS28` | varchar | 51 | Kullanıcı tanımlı alan 28 (text) * |
| `TEXTFLDS29` | varchar | 51 | Kullanıcı tanımlı alan 29 (text) * |
| `TEXTFLDS30` | varchar | 51 | Kullanıcı tanımlı alan 30 (text) * |
| `TEXTFLDS31` | varchar | 51 | Kullanıcı tanımlı alan 31 (text) * |
| `TEXTFLDS32` | varchar | 51 | Kullanıcı tanımlı alan 32 (text) * |
| `TEXTFLDS33` … `TEXTFLDS43` | varchar | 51 | Kullanıcı tanımlı alan (11 alan) * |
| `TEXTFLDS44` | varchar | 51 | Kullanıcı tanımlı alan 44 (text) * |
| `TEXTFLDS45` | varchar | 51 | Kullanıcı tanımlı alan 45 (text) * |
| `TEXTFLDS46` | varchar | 51 | Kullanıcı tanımlı alan 46 (text) * |
| `TEXTFLDS47` | varchar | 51 | Kullanıcı tanımlı alan 47 (text) * |
| `TEXTFLDS48` | varchar | 51 | Kullanıcı tanımlı alan 48 (text) * |
| `TEXTFLDS49` | varchar | 51 | Kullanıcı tanımlı alan 49 (text) * |
| `TEXTFLDS50` | varchar | 51 | Kullanıcı tanımlı alan 50 (text) * |
| `NUMFLDS1` … `NUMFLDS50` | float |  | Kullanıcı tanımlı alan (numerik) (50 alan) * |

Sistem alanları: `RECSTATUS`, `SITEID`, `ORGLOGICREF`

**İndeksler:** `MODULENR` + `LEVEL_` + `PARENTREF` + `OWNERREF`


## LG_XXX_XX_DEFNFLDSTRANV

Fişlerin tanımlı (ek) alan değerleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `MODULENR` | smallint |  | Modül Numarası (4: Fatura; 5: Cari Hesap; 6: Malzeme) * |
| `LEVEL_` | smallint |  | Seviye * |
| `PARENTREF` | int |  | Modül Numarası referansı * |
| `OWNERREF` | int |  | Malzeme Hareketi referansı * |
| `TEXTFLDS1` … `TEXTFLDS50` | varchar | 51 | Kullanıcı tanımlı alan (text) (50 alan) * |
| `NUMFLDS1` … `NUMFLDS50` | float |  | Kullanıcı tanımlı alan (numerik) (50 alan) * |

Sistem alanları: `RECSTATUS`, `SITEID`, `ORGLOGICREF`

**İndeksler:** `MODULENR` + `LEVEL_` + `PARENTREF` + `OWNERREF`


## L_DEFNFLDSD

Tanımlı (ek) alan tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `MODULENR` | smallint |  | Modül numarası * |
| `LEVEL_` | smallint |  | Seviye * |
| `NR` | smallint |  | Numara * |
| `TYP` | smallint |  | Tür * |
| `CAPTION` | varchar |  | Başlık * |
| `FIRMSTRG1` … `FIRMSTRG5` | varchar |  | Firma listesi * (5 alan) * |
| `FIRMSTRCAP` | varchar |  | Firma listesi başlığı * |
| `LINEINFO` | varchar |  | Satır bilgisi * |

**İndeksler:** `MODULENR` + `LEVEL_` + `NR`


## L_MANDFLDS

Zorunlu alan tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `MODULENR` | smallint |  | Modül numarası * |
| `LEVEL_` | smallint |  | Seviye * |
| `NR` | smallint |  | Numara * |
| `CAPTION` | varchar |  | Başlık * |
| `MANDATORY` | smallint |  | Zorunlu * |
| `DOCTYPE1` … `DOCTYPE25` | smallint |  | Belge türü * (25 alan) * |
| `TRNTYPE1` … `TRNTYPE25` | smallint |  | Hareket türü * (25 alan) * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `FRMSTRG1` … `FRMSTRG5` | varchar |  | Firma listesi * (5 alan) * |
| `FRMSTRCAP` | varchar |  | Firma listesi başlığı * |
| `LINEINFO` | varchar |  | Satır bilgisi * |
| `MANDMINLEN` | smallint |  | Asgari uzunluk * |
| `MANDMAXLEN` | smallint |  | Azami uzunluk * |
| `MANDVALUETYPE` | smallint |  | Değer türü * |
| `EINVOICETYPE1` … `EINVOICETYPE10` | smallint |  | e-Fatura türü * (10 alan) * |
| `EDESPATCHTYPE1` … `EDESPATCHTYPE10` | smallint |  | e-İrsaliye türü * (10 alan) * |
| `ITEMTYPE1` … `ITEMTYPE25` | smallint |  | Malzeme türü * (25 alan) * |

**İndeksler:** `MODULENR`; `MODULENR` + `LEVEL_` + `NR`


## L_RPFILTS

Rapor filtreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DATATYPE` | smallint |  | Veri türü * |
| `OWNERID` | int |  | Sahibi * |
| `INSTANCE` | int |  | Örnek * |
| `DEFAULTFLG` | smallint |  | Öndeğer * |
| `TEMPNAME` | varchar |  | Tasarım/filtre adı * |
| `EXPLANATION` | varchar |  | Açıklama * |
| `DATASIZE` | int |  | Veri boyutu * |
| `UPDATEINFO_CREATEDBY` | smallint |  | Oluşturan kullanıcı * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Oluşturulma tarihi * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Oluşturulma saati * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Oluşturulma dakikası * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Oluşturulma saniyesi * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Değiştiren kullanıcı * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Değiştirilme tarihi * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Değiştirilme saati * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Değiştirilme dakikası * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi * |
| `USERDEFAULT` | smallint |  | Kullanıcı öndeğeri * |
| `USERNR` | int |  | Kullanıcı numarası * |
| `AUTHCODE` | varchar |  | Yetki kodu * |
| `WEBDEFFLG` | smallint |  | Web öndeğeri * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`


## L_RPLAYS

Rapor tasarımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DATATYPE` | smallint |  | Veri türü * |
| `OWNERID` | int |  | Sahibi * |
| `INSTANCE` | int |  | Örnek * |
| `DEFAULTFLG` | smallint |  | Öndeğer * |
| `TEMPNAME` | varchar |  | Tasarım/filtre adı * |
| `EXPLANATION` | varchar |  | Açıklama * |
| `DATASIZE` | int |  | Veri boyutu * |
| `UPDATEINFO_CREATEDBY` | smallint |  | Oluşturan kullanıcı * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Oluşturulma tarihi * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Oluşturulma saati * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Oluşturulma dakikası * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Oluşturulma saniyesi * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Değiştiren kullanıcı * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Değiştirilme tarihi * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Değiştirilme saati * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Değiştirilme dakikası * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi * |
| `USERDEFAULT` | smallint |  | Kullanıcı öndeğeri * |
| `USERNR` | int |  | Kullanıcı numarası * |
| `AUTHCODE` | varchar |  | Yetki kodu * |
| `WEBDEFFLG` | smallint |  | Web öndeğeri * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`
