# Fiyat, Satış Tanımları ve Kampanya Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_PRCLIST`](#lg_xxx_prclist) | Alış ve satış fiyatları | 48 |
| [`LG_XXX_PRCLSTDIV`](#lg_xxx_prclstdiv) | Fiyatların geçerli olduğu işyerleri * | 3 |
| [`LG_XXX_PRCARDS`](#lg_xxx_prcards) | Alış/satış promosyon kartları ‡ | 167 |
| [`LG_XXX_DECARDS`](#lg_xxx_decards) | İndirim ve masraf kartları | 28 |
| [`LG_XXX_ASCOND`](#lg_xxx_ascond) | Alış/satış koşulları ‡ | 16 |
| [`LG_XXX_CAMPAIGN`](#lg_xxx_campaign) | Kampanya kartları ‡ | 66 |
| [`LG_XXX_CMPGNLINE`](#lg_xxx_cmpgnline) | Kampanya satırları * | 17 |
| [`LG_XXX_SLSMAN`](#lg_xxx_slsman) | Satış elemanları (firma bazında) ‡ | 26 |
| [`LG_SLSMAN`](#lg_slsman) | Satış elemanları (firmalar için ortak) | 28 |
| [`LG_XXX_SLSCLREL`](#lg_xxx_slsclrel) | Satış elemanı ve cari hesap bağlantıları | 10 |
| [`LG_SLSCLREL`](#lg_slsclrel) | Satış elemanı ve müşteri/tedarikçi bağlantıları * | 6 |
| [`LG_XXX_TARGETS`](#lg_xxx_targets) | Satış elemanı hedefleri ‡ | 27 |
| [`LG_XXX_MARKETPLACE`](#lg_xxx_marketplace) | Pazaryeri tanımları * | 3 |
| [`L_TRADGRP`](#l_tradgrp) | Ticari işlem grupları ‡ | 3 |
| [`LG_XXX_TRADGRPAYPLANCON`](#lg_xxx_tradgrpayplancon) | Ticari işlem grubu ve ödeme planı bağlantıları * | 4 |

## LG_XXX_PRCLIST

Alış ve satış fiyatları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Kart Referansı |
| `CLIENTCODE` | varchar | 17 | Cari Hesap Kodu |
| `CLSPECODE` | varchar |  | Cari Hesap Özel Kodu |
| `PAYPLANREF` | int |  | Ödeme Planı Referansı |
| `PRICE` | float |  | Birim fiyat |
| `UOMREF` | int |  | Birim referansı |
| `INCVAT` | smallint |  | KDV (0: Hariç, 1: Dahil) * |
| `CURRENCY` | smallint |  | Döviz Türü |
| `PRIORITY` | smallint |  | Öncelik |
| `PTYPE` | smallint |  | Fiyat türü (1: Satınalma fiyatı; 2: Satış fiyatı) |
| `MTRLTYPE` | smallint |  | Malzeme Türü * |
| `LEADTIME` | int |  | Temin süresi * |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `CONDITION` | varchar | 81 | Koşul * |
| `SHIPTYP` | varchar | 5 | Teslimat Şekli * |
| `SPECIALIZED` | smallint |  | Kullanımda Değil * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `UNITCONVERT` | smallint |  | Birim çevrimi yapılacak |
| `EXTACCESSFLAGS` | int |  | 1. E-iş ortamında erişilebilir 2. Satış noktalarında erişilebilir * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi * |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu * |
| `BEGTIME` | int |  | Başlangıç Zamanı * |
| `ENDTIME` | int |  | Bitiş Zamanı * |
| `DEFINITION_` | varchar | 51 | Açıklama * |
| `CODE` | varchar | 25 | Kod |
| `GRPCODE` | varchar | 17 | Grup Kodu |
| `ORDERNR` | smallint |  | Sıralama * |
| `GENIUSPAYTYPE` | varchar | 3 | POS ödeme türü * |
| `PRCALTERLMT1` | - |  | Fiyat değiştirme sınırı 1 (bir GO sorgusunda en yüksek indirim oranı olarak okunuyor) † |
| `CLSPECODE2` | varchar |  | Cari hesap özel kodu 2 |
| `BRANCH` | smallint |  | İşyeri numarası |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | `MTRLTYPE = 2, 3` |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `CARDREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | `MTRLTYPE = 1` |
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |

**İndeksler:** `PTYPE` + `LOGICALREF` + `CLIENTCODE`; `PTYPE` + `CARDREF` + `LOGICALREF` + `MTRLTYPE`; `PTYPE` + `CARDREF` + `BEGDATE` + `ENDDATE` + `LOGICALREF`; `UOMREF` + `LOGICALREF`; `CARDREF` + `MTRLTYPE` + `PTYPE` + `LOGICALREF` + `SPECIALIZED`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_PRCLSTDIV

Fiyatların geçerli olduğu işyerleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PARENTPRCREF` | int |  | Fiyat kartı referansı * |
| `DIVCODES` | varchar |  | İşyeri kodları * |

**İndeksler:** `PARENTPRCREF`


## LG_XXX_PRCARDS

Alış/satış promosyon kartları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 17 | Promosyon kartı kodu * |
| `DEFINITION_` | varchar | 51 | Promosyon kartı açıklaması * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `CARDTYPE` | smallint |  | Kart Türü (1: Alış Promosyonu; 2: Satış Promosyonu) * |
| `STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `MTRLTYPE` | smallint |  | Malzeme Türü * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `COUNTER` | int |  | Sayaç * |
| `PRICE` | float |  | Fiyat * |
| `PROMLINES1_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES1_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES1_PRICE` | float |  | Fiyat * |
| `PROMLINES1_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES1_UOMREF` | int |  | Birim referansı * |
| `PROMLINES1_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES1_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES2_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES2_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES2_PRICE` | float |  | Fiyat * |
| `PROMLINES2_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES2_UOMREF` | int |  | Birim referansı * |
| `PROMLINES2_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES2_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES3_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES3_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES3_PRICE` | float |  | Fiyat * |
| `PROMLINES3_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES3_UOMREF` | int |  | Birim referansı * |
| `PROMLINES3_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES3_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES4_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES4_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES4_PRICE` | float |  | Fiyat * |
| `PROMLINES4_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES4_UOMREF` | int |  | Birim referansı * |
| `PROMLINES4_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES4_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES5_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES5_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES5_PRICE` | float |  | Fiyat * |
| `PROMLINES5_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES5_UOMREF` | int |  | Birim referansı * |
| `PROMLINES5_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES5_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES6_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES6_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES6_PRICE` | float |  | Fiyat * |
| `PROMLINES6_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES6_UOMREF` | int |  | Birim referansı * |
| `PROMLINES6_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES6_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES7_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES7_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES7_PRICE` | float |  | Fiyat * |
| `PROMLINES7_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES7_UOMREF` | int |  | Birim referansı * |
| `PROMLINES7_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES7_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES8_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES8_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES8_PRICE` | float |  | Fiyat * |
| `PROMLINES8_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES8_UOMREF` | int |  | Birim referansı * |
| `PROMLINES8_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES8_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES9_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES9_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES9_PRICE` | float |  | Fiyat * |
| `PROMLINES9_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES9_UOMREF` | int |  | Birim referansı * |
| `PROMLINES9_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES9_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES10_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES10_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES10_PRICE` | float |  | Fiyat * |
| `PROMLINES10_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES10_UOMREF` | int |  | Birim referansı * |
| `PROMLINES10_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES10_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES11_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES11_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES11_PRICE` | float |  | Fiyat * |
| `PROMLINES11_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES11_UOMREF` | int |  | Birim referansı * |
| `PROMLINES11_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES11_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES12_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES12_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES12_PRICE` | float |  | Fiyat * |
| `PROMLINES12_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES12_UOMREF` | int |  | Birim referansı * |
| `PROMLINES12_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES12_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES13_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES13_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES13_PRICE` | float |  | Fiyat * |
| `PROMLINES13_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES13_UOMREF` | int |  | Birim referansı * |
| `PROMLINES13_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES13_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES14_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES14_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES14_PRICE` | float |  | Fiyat * |
| `PROMLINES14_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES14_UOMREF` | int |  | Birim referansı * |
| `PROMLINES14_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES14_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `PROMLINES15_STOCKREF` | int |  | Malzeme Kartı Referansı * |
| `PROMLINES15_FORMULA` | varchar | 81 | Formül * |
| `PROMLINES15_PRICE` | float |  | Fiyat * |
| `PROMLINES15_RNDVAL` | float |  | Yuvarlama tabanı * |
| `PROMLINES15_UOMREF` | int |  | Birim referansı * |
| `PROMLINES15_SITEID` | int |  | Veri Merkezi * |
| `PROMLINES15_ORGLOGICREF` | int |  | Orijinal Kayıt referansı * |
| `FICHEMODUL` | smallint |  | Fiş modül numarası * |
| `FICHETYPES1` | smallint |  | Malzeme Fiş Türü * |
| `FICHETYPES2` | smallint |  | Satınalma fişleri * |
| `FICHETYPES3` | smallint |  | Satış Dağıtım Fişleri * |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı * |
| `PROMLINES1_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES1_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES2_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES2_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES3_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES3_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES4_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES4_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES5_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES5_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES6_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES6_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES7_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES7_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES8_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES8_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES9_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES9_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES10_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES10_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES11_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES11_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES12_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES12_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES13_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES13_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES14_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES14_WFSTATUS` | int |  | Kullanımda Değil * |
| `PROMLINES15_RECSTATUS` | smallint |  | Kayıt Durumu * |
| `PROMLINES15_WFSTATUS` | int |  | Kullanımda Değil * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `ORDFCMODUL` | smallint |  | Siparişte kullanım yeri (1: Alınan sipariş; 2: Verilen sipariş) * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES1_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES1_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES2_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES2_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES3_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES3_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES4_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES4_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES5_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES5_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES6_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES6_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES7_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES7_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES8_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES8_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES9_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES9_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES10_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES10_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES11_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES11_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES12_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES12_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES13_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES13_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES14_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES14_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES15_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES15_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `CARDTYPE` + `CODE`; `LOGICALREF` + `CARDTYPE` + `DEFINITION_`; `STOCKREF` + `LOGICALREF` + `BEGDATE`; `CARDTYPE` + `CODE` + `ACTIVE`; `CARDTYPE` + `ACTIVE` + `LOGICALREF` + `DEFINITION_`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_DECARDS

İndirim ve masraf kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDTYPE` | smallint |  | İndirim / Masraf Kart Türü (1: Alış indirim; 2: Satış indirim; 3: Alış masraf; 4: Satış masraf) |
| `CODE` | varchar | 17 | İndirim / Masraf Kart Kodu |
| `DEFINITION_` | varchar | 51 | Açıklama |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `FORMULA` | varchar | 251 | Formül * |
| `RNDVAL` | float |  | Yuvarlama tabanı * |
| `VAT` | float |  | KDV * |
| `COUNTER` | int |  | Sayaç * |
| `UNITSTR` | varchar | 5 | Birim * |
| `LPRODSTAT` | smallint |  | Üretim durumu * |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `GLOBALCODE` | varchar |  | Uluslararası (global) kod † |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İndeksler:** `CARDTYPE` + `CODE`; `CARDTYPE` + `LOGICALREF` + `DEFINITION_`; `ACTIVE` + `CODE` + `CARDTYPE`; `CARDTYPE` + `ACTIVE` + `DEFINITION_` + `LOGICALREF`; `SITEID` + `LOGICALREF` + `ORGLOGICREF`


## LG_XXX_ASCOND

Alış/satış koşulları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `USETYPE` | smallint |  | Satınalma / Satış (1: Satınalma için (fiş satırı); 2: Satınalma için (fiş geneli); 3: Satış için (fiş satırı); 4: Satış için (fiş geneli)) * |
| `LINENO_` | smallint |  | Satır Numarası * |
| `CARDREF` | int |  | Kart Referansı * |
| `LINETYPE` | smallint |  | Satır Tipi (1: İndirim; 2: Masraf; 3: Promosyon) * |
| `ACTIVE` | smallint |  | Durum (0: Kullanımda, 1: Kullanım dışı) * |
| `PRIORITY` | smallint |  | Öncelik * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `CICODES` | varchar | 101 | Cari Hesap Kodu * |
| `PAYCODES` | varchar | 101 | Ödeme kodu * |
| `STCODES` | varchar | 101 | Malzeme Kodu * |
| `ITEMTYPE` | smallint |  | Malzeme Kartı Türü * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_DECARDS`](#lg_xxx_decards) | `LINETYPE = 1` |
| `CARDREF` | [`LG_XXX_DECARDS`](#lg_xxx_decards) | `LINETYPE = 2` |
| `LOGICALREF` | [`LG_XXX_PRCARDS`](#lg_xxx_prcards) | `LINETYPE = 3` |
| `STCODES` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CICODES` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `PAYCODES` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |

**İndeksler:** `LINENO_` + `USETYPE` + `LOGICALREF`


## LG_XXX_CAMPAIGN

Kampanya kartları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ACTIVE` | smallint |  | Kullanım durumu * |
| `CARDTYPE` | smallint |  | Kart Türü (1: Satınalma; 2: Satış) * |
| `CODE` | varchar | 25 | Kod * |
| `NAME` | varchar | 51 | Açıklama * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `BEGDATE` | datetime |  | Kampanya başlangıç tarihi * |
| `ENDDATE` | datetime |  | Kampanya Bitiş Tarihi * |
| `PRIORITYGRP` | varchar | 11 | Öncelik grubu * |
| `PRIORITY` | smallint |  | Öncelik * |
| `DONTFIXLINES` | smallint |  | Kampanya Koşullarını Sağlayan Malzeme Satırları Dağıtılabilir * |
| `CLIENTCODE` | varchar | 17 | Cari Hesap Kodu * |
| `CLSPECODE` | varchar | 11 | Cari Hesap Özel Kodu * |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu * |
| `PAYPLANCODE` | varchar | 17 | Ödeme planı kodu * |
| `PPGROUPCODE` | varchar | 11 | Ödeme planı grup kodu * |
| `TOWNCODE` | varchar | 13 | İlçe kodu * |
| `DISTRICTCODE` | varchar | 13 | Semt Kodu * |
| `CITYCODE` | varchar | 13 | Şehir Kodu * |
| `COUNTRYCODE` | varchar | 13 | Ülke Kodu * |
| `VARIABLEDEFS1` … `VARIABLEDEFS5` | varchar | 251 | Değişken tanımı (5 alan) * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı * |
| `DOCDOCODE` | varchar |  | Belgenin belge numarası * |
| `DOCSPECODE` | varchar |  | Belge özel kodu * |
| `DOCCYPHCODE` | varchar |  | Belge yetki kodu * |
| `CLSPECODE2` | varchar |  | Cari hesap özel kodu 2 * |
| `CLSPECODE3` | varchar |  | Cari hesap özel kodu 3 * |
| `CLSPECODE4` | varchar |  | Cari hesap özel kodu 4 * |
| `CLSPECODE5` | varchar |  | Cari hesap özel kodu 5 * |
| `CLCYPHCODE` | varchar |  | Cari hesap yetki kodu * |
| `VARIABLEDEFS21` | varchar |  | Değişken tanımı 21 * |
| `VARIABLEDEFS22` | varchar |  | Değişken tanımı 22 * |
| `VARIABLEDEFS23` | varchar |  | Değişken tanımı 23 * |
| `VARIABLEDEFS24` | varchar |  | Değişken tanımı 24 * |
| `VARIABLEDEFS25` | varchar |  | Değişken tanımı 25 * |
| `CLAPPLYCOUNT` | smallint |  | Cari hesaba uygulama sayısı * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `VARIABLEDEFS31` | varchar |  | Değişken tanımı 31 * |
| `VARIABLEDEFS32` | varchar |  | Değişken tanımı 32 * |
| `VARIABLEDEFS33` | varchar |  | Değişken tanımı 33 * |
| `VARIABLEDEFS34` | varchar |  | Değişken tanımı 34 * |
| `VARIABLEDEFS35` | varchar |  | Değişken tanımı 35 * |
| `VARIABLEDEFS36` | varchar |  | Değişken tanımı 36 * |
| `VARIABLEDEFS37` | varchar |  | Değişken tanımı 37 * |
| `VARIABLEDEFS38` | varchar |  | Değişken tanımı 38 * |
| `VARIABLEDEFS39` | varchar |  | Değişken tanımı 39 * |
| `VARIABLEDEFS310` | varchar |  | Değişken tanımı 310 * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CARDTYPE` + `CODE`; `CARDTYPE` + `NAME`; `CARDTYPE` + `ACTIVE` + `CODE`; `CARDTYPE` + `ACTIVE` + `NAME`


## LG_XXX_CMPGNLINE

Kampanya satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CAMPCARDREF` | int |  | Kampanya Kartı Referansı * |
| `LINENR` | smallint |  | Satır Numarası * |
| `LINETYPE` | smallint |  | Satır Tipi (1: İndirim; 2: Masraf; 3: Promosyon; 4: Puan) * |
| `APPLYTYPE` | smallint |  | Uygulama Türü (0: Satıra; 1: Genele) * |
| `CONDITEMCODE` | varchar | 25 | Koşul Malzeme Kodu * |
| `CONDITION` | varchar | 251 | Koşul * |
| `FORMULA` | varchar | 251 | Formül * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `USREF` | int |  | Birim Seti Referansı * |
| `UOMREF` | int |  | Birim referansı * |
| `PROMISCLASS` | smallint |  | Malzeme Sınıfı * |
| `LINEEXP` | varchar | 31 | Satır Açıklaması * |
| `ACCOUNTREF` | int |  | Muhasebe hesabı referansı * |
| `CENTERREF` | int |  | Masraf merkezi referansı * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CAMPCARDREF` | [`LG_XXX_CAMPAIGN`](#lg_xxx_campaign) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |

**İndeksler:** `CAMPCARDREF` + `LINENR`


## LG_XXX_SLSMAN

Satış elemanları (firma bazında) ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 25 | Satış Temsilcisi Kodu * |
| `DEFINITION_` | varchar | 51 | Satış Temsilcisi Açıklaması * |
| `CARDTYPE` | smallint |  | Kart Türü * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `POSITION_` | varchar | 11 | Satış Temsilcisi Pozisyon Kodu * |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı * |
| `USERID` | smallint |  | Kullanıcı ID * |
| `DEPTID` | smallint |  | Bölüm ID * |
| `DIVISID` | smallint |  | İşyeri ID * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `TYP` | smallint |  | Satıcı türü * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İndeksler:** `CODE`; `DEFINITION_` + `LOGICALREF`; `ACTIVE` + `CODE`; `DEFINITION_` + `ACTIVE` + `LOGICALREF`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_SLSMAN

Satış elemanları (firmalar için ortak)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Satış Temsilcisi Kodu |
| `DEFINITION_` | varchar | 51 | Satış Temsilcisi Açıklaması |
| `CARDTYPE` | smallint |  | Kart Türü * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `POSITION_` | varchar | 11 | Satış Temsilcisi Pozisyon Kodu * |
| `ACTIVE` | smallint |  | Kullanım durumu * |
| `USERID` | smallint |  | Kullanıcı ID * |
| `DEPTID` | smallint |  | Bölüm ID * |
| `DIVISID` | smallint |  | İşyeri ID * |
| `FIRMNR` | smallint |  | Firma Numarası |
| `TYP` | smallint |  | Satıcı türü * |
| `TELNUMBER` | varchar |  | Telefon numarası * |
| `EMAILADDR` | varchar |  | E-Posta Adresi * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İndeksler:** `FIRMNR` + `CODE`; `DEFINITION_`; `FIRMNR` + `ACTIVE` + `CODE`; `ACTIVE` + `DEFINITION_`; `SITEID` + `ORGLOGICREF`


## LG_XXX_SLSCLREL

Satış elemanı ve cari hesap bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `LINENO_` | smallint |  | Satır Numarası * |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `BEGDATE` | datetime |  | Ziyaret başlangıç tarihi * |
| `VISITDAY` | smallint |  | Ziyaret günü * |
| `VISITPERIOD` | varchar | 51 | Ziyaret periyodu * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `LOGICALREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) |  |
| `LOGICALREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `SALESMANREF` + `CLIENTREF` + `LOGICALREF`; `SALESMANREF` + `CLIENTREF` + `LOGICALREF`; `SALESMANREF` + `LINENO_` + `LOGICALREF`


## LG_SLSCLREL

Satış elemanı ve müşteri/tedarikçi bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CSTVNDREF` | int |  | Müşteri / Tedarikçi referansı * |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `LOGICALREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) |  |
| `LOGICALREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) | * |

**İndeksler:** `SALESMANREF` + `CSTVNDREF`


## LG_XXX_TARGETS

Satış elemanı hedefleri ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 17 | Hedef kodu * |
| `DEFINITION_` | varchar | 51 | Hedef açıklama * |
| `TYP` | smallint |  | Hedef Türü * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı * |
| `STCODE` | varchar | 25 | Malzeme Kodu * |
| `STGROUPCODE` | varchar | 17 | Malzeme Grup Kodu * |
| `TARGETSALEAMOUNT` | float |  | Hedef satış miktarı * |
| `SALEAMOUNTLIMIT` | float |  | Satış Miktarı Limiti * |
| `NETSALEAMOUNT` | float |  | Net Satış Mik. * |
| `SALEDISCOUNTLIMIT` | float |  | Satış indirimi limiti * |
| `SALEEXPENSELIMIT` | float |  | Satış masraf limiti * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SALESMANREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) |  |
| `STCODE` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `STGROUPCODE` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

**İndeksler:** `SALESMANREF` + `CODE`; `SALESMANREF` + `DEFINITION_` + `LOGICALREF`


## LG_XXX_MARKETPLACE

Pazaryeri tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PAYERTYPE` | smallint |  | Ödeyici kurum türü * |
| `PROVIDER` | varchar |  | Sağlayıcı * |


## L_TRADGRP

Ticari işlem grupları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GCODE` | varchar |  | Ticari işlem grubu kodu * |
| `GDEF` | varchar |  | Ticari işlem grubu açıklaması * |

**İndeksler:** `GCODE`


## LG_XXX_TRADGRPAYPLANCON

Ticari işlem grubu ve ödeme planı bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LINENR` | smallint |  | Satır numarası * |
| `TRDGRPREF` | int |  | Ticari işlem grubu referansı * |
| `PAYPLANREF` | int |  | Ödeme Planı Referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |
