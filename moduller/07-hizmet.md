# Hizmet Modülü

[← Ana sayfa](../README.md) · 4 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_SRVCARD`](#lg_xxx_srvcard) | Alınan ve verilen hizmet kartları | 33 |
| [`LG_XXX_SRVUNITA`](#lg_xxx_srvunita) | Hizmet kartına atanan birimler | 5 |
| [`LG_XXX_XX_SRVTOT`](#lg_xxx_xx_srvtot) | Hizmet kartlarının aylık alış/satış toplamları (yeni sürümlerde yerini LV_XXX_XX_SRVTOT görünümü aldı, bu tabloya artık yazılmıyor) | 9 |
| [`LG_XXX_XX_SRVNUMS`](#lg_xxx_xx_srvnums) | Hizmet kartlarının toplamları (yeni sürümlerde yerini LV_XXX_XX_SRVNUMS görünümü aldı, bu tabloya artık yazılmıyor) | 7 |

## LG_XXX_SRVCARD

Alınan ve verilen hizmet kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı * |
| `CARDTYPE` | smallint |  | Kart tipi (1: Alınan hizmet kartları, 2: Verilen hizmet kartları) * |
| `CODE` | varchar | 17 | Hizmet Kartı Kodu |
| `DEFINITION_` | varchar | 51 | Hizmet Kartı Açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `VAT` | float |  | KDV * |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı * |
| `PAYMENTREF` | int |  | Ödeme Planı Referansı PAYPLANS * |
| `UNITSETREF` | int |  | Birim Seti Kayıt Referansı UNITSETF * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `RETURNVAT` | float |  | Satışlar KDV Oranı * |
| `IMPORTEXPNS` | smallint |  | İthalat Giderleri * |
| `SPECODE2` | varchar |  | Özel kod 2 |
| `SPECODE3` | varchar |  | Özel kod 3 |
| `SPECODE4` | varchar |  | Özel kod 4 |
| `SPECODE5` | varchar |  | Özel kod 5 |
| `CPACODE` | varchar |  | CPA (ürün sınıflandırma) kodu † |
| `CANDEDUCT` | smallint |  | Tevkifat uygulanabilir (0: hayır, 1: evet) ‡ |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |

**İndeksler:** `CARDTYPE` + `CODE`; `CARDTYPE` + `DEFINITION_` + `LOGICALREF`; `CARDTYPE` + `ACTIVE` + `CODE`; `CARDTYPE` + `ACTIVE` + `DEFINITION_` + `LOGICALREF`; `UNITSETREF` + `LOGICALREF` + `SITEID` + `ORGLOGICREF`


## LG_XXX_SRVUNITA

Hizmet kartına atanan birimler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SRVREF` | int |  | Hizmet Kartı referansı |
| `LINENR` | smallint |  | Satır Numarası * |
| `UNITLINEREF` | int |  | Birim referansı * |
| `PRIORITY` | smallint |  | Öncelik * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SRVREF` | [`LG_XXX_SRVCARD`](#lg_xxx_srvcard) |  |
| `UNITLINEREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `SRVREF` + `LINENR` + `LOGICALREF`; `SRVREF` + `UNITLINEREF`; `UNITLINEREF` + `LOGICALREF`


## LG_XXX_XX_SRVTOT

Hizmet kartlarının aylık alış/satış toplamları (yeni sürümlerde yerini LV_XXX_XX_SRVTOT görünümü aldı, bu tabloya artık yazılmıyor)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CARDREF` | int |  | Hizmet Kartı SRVCARD * |
| `INVENNO` | smallint |  | Ambar Numarası * |
| `MONTH_` | smallint |  | Ay * |
| `TOTALS_AMOUNT` | float |  | Alınan / Verilen Hizmet Miktarı * |
| `TOTALS_CAHAMNT` | float |  | Aylık toplam satış tutarları (tüm aylar için) * |
| `TOTALS_CURRAMNT` | float |  | Toplam (RD) * |
| `TOTALS_CASHAMNT` | float |  | Toplam (TRL) * |
| `YEAR_` | smallint |  | Yıl * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_SRVCARD`](#lg_xxx_srvcard) |  |

**İndeksler:** `CARDREF` + `INVENNO` + `MONTH_`


## LG_XXX_XX_SRVNUMS

Hizmet kartlarının toplamları (yeni sürümlerde yerini LV_XXX_XX_SRVNUMS görünümü aldı, bu tabloya artık yazılmıyor)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CARDREF` | int |  | Hizmet Kartı referansı * |
| `INVENNO` | smallint |  | Ambar Numarası * |
| `DURATION` | smallint |  | Süre * |
| `ORDERED` | float |  | Verilen sipariş miktarı * |
| `SHIPPED` | float |  | Sevkedilen Miktar * |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_SRVCARD`](#lg_xxx_srvcard) |  |

**İndeksler:** `CARDREF` + `INVENNO`
