# Maliyet Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_PRDCOST`](#lg_xxx_xx_prdcost) | Maliyet dönemi kapama kayıtları ‡ | 20 |
| [`LG_XXX_XX_COSTDISTFC`](#lg_xxx_xx_costdistfc) | Maliyet dağıtım fişleri * | 32 |
| [`LG_XXX_XX_COSTDISTLN`](#lg_xxx_xx_costdistln) | Maliyet dağıtım satırları * | 19 |
| [`LG_XXX_XX_COSTDISTPEG`](#lg_xxx_xx_costdistpeg) | Dağıtılan maliyetlerin hareket bağlantıları * | 35 |
| [`LG_XXX_XX_STLNINFCOEF`](#lg_xxx_xx_stlninfcoef) | Malzeme hareketlerinin enflasyon düzeltme katsayıları * | 19 |

## LG_XXX_XX_PRDCOST

Maliyet dönemi kapama kayıtları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PRDENDDATE` | datetime |  | Periyot kapanış tarihi * |
| `PRDENDTIME` | int |  | Periyot kapanış tarihi * |
| `PRDCOSTTYPE` | smallint |  | Maliyet Türü * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `LINENR` | smallint |  | Satır Numarası * |
| `INVENCOSTTYPE` | smallint |  | Kaynak Tipi * |
| `INVENCOSTGRPNR` | smallint |  | Ambar maliyet grubu * |
| `INVENCOSTWSREF` | int |  | İş İstasyonu referansı * |
| `STTRANSREF` | int |  | Malzeme Hareketi referansı * |
| `TOTAMNT` | float |  | Toplam miktar * |
| `TOTVAL` | float |  | Toplam değer * |
| `TOTCURR` | float |  | RD değeri * |
| `TOTDIFFVAL` | float |  | Fiyat farkı miktarı * |
| `TOTDIFFCURR` | float |  | RD fiyat farkı tutarı * |
| `MAINUNITREF` | int |  | Ana Birim referansı * |
| `TOTATAXVAL` | float |  | Ek Vergi Toplamı * |
| `TOTATAXCURR` | float |  | Ek Vergi Toplamı (Raporlama Dövizi) * |
| `TOTINF` | float |  | Toplam enflasyon değeri * |
| `TOTDIFFINF` | float |  | Toplam fiyat farkı endeks değeri * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) |  |
| `MAINUNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |


## LG_XXX_XX_COSTDISTFC

Maliyet dağıtım fişleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHENO` | varchar |  | Fiş Numarası * |
| `DATE_` | datetime |  | Tarih * |
| `FTIME` | int |  | Saat * |
| `DOCODE` | varchar |  | Belge Numarası * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi * |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı * |
| `ACCOUNTEDCNT` | smallint |  | Muhasebeleştirme sayısı * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `APPROVE` | smallint |  | Kilit/onay bilgisi * |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi * |
| `TRCODE` | smallint |  | Hareket türü * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `PARENTFCTYPE` | smallint |  | Üst fiş türü * |
| `PARENTFCREF` | int |  | Üst fiş referansı * |
| `PROJECTREF` | int |  | Proje Referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |

**İndeksler:** `FICHENO` + `TRCODE`; `DATE_` + `FTIME` + `FICHENO` + `TRCODE`; `ACCOUNTED` + `ACCFICHEREF`


## LG_XXX_XX_COSTDISTLN

Maliyet dağıtım satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `SRVREF` | int |  | Hizmet Kartları referansı * |
| `DATE_` | datetime |  | Tarih * |
| `FTIME` | int |  | Saat * |
| `COSTDISTFCREF` | int |  | Maliyet dağıtım fişi referansı * |
| `SRVFICHEREF` | int |  | Hizmet fişi referansı * |
| `SRVTRANSREF` | int |  | Malzeme Hareketleri referansı * |
| `LINENR` | smallint |  | Satır numarası * |
| `SRVDISTTYPE` | smallint |  | Dağıtım türü (1: malzeme değeri, 2: malzeme miktarı, 3: ağırlık) * |
| `DISTTOTAL` | float |  | Dağılacak Toplam * |
| `SRVACCREF` | int |  | Genel Muhasebe Hesapları Referansı * |
| `SRVCENTERREF` | int |  | Masraf Merkezi Referansı * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `TRCODE` | smallint |  | Hareket türü * |
| `DISTTOTALUFRS` | float |  | Dağıtılan toplam (UFRS) * |
| `FICHETYPE` | smallint |  | Fiş Türü * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SRVCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `SRVREF`; `SRVREF` + `DATE_` + `FTIME`; `COSTDISTFCREF` + `LINENR`


## LG_XXX_XX_COSTDISTPEG

Dağıtılan maliyetlerin hareket bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `COSTDISTFCREF` | int |  | Maliyet dağıtım fişi referansı * |
| `COSTDISTLNREF` | int |  | Maliyet dağıtım satırı referansı * |
| `SRVFICHEREF` | int |  | Hizmet fişi referansı * |
| `SRVTRANSREF` | int |  | Malzeme Hareketleri referansı * |
| `INVOICEREF` | int |  | Fatura Referansı * |
| `STFICHEREF` | int |  | Malzeme fişi referansı * |
| `STTRANSREF` | int |  | Malzeme Hareketi referansı * |
| `PARENTSTTRREF` | int |  | Üst malzeme hareketi referansı * |
| `EXIMWHFCREF` | int |  | İthalat / İhracat Ambar Fişi Referansı * |
| `EXIMWHLNREF` | int |  | İthalat / İhracat Ambar Hareketi Referansı * |
| `LINENR` | smallint |  | Satır numarası * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `TOTALAMNT` | float |  | Miktar * |
| `UNITPRICE` | float |  | Birim fiyat * |
| `UNITRPPRICE` | float |  | Birim fiyat (RD) * |
| `ADDEXPENSE` | float |  | Dağıtılan Masraf * |
| `ADDRPEXPENSE` | float |  | Dağıtılan Masraf (RD) * |
| `ISDISTRIBUTED` | smallint |  | 0: Maliyetler Dağıtılmayacak 1: Maliyetler Dağıtılacak * |
| `DISTRATE` | float |  | Dağıtım Oranı * |
| `DISTTOTAL` | float |  | Dağılacak Toplam * |
| `STACCREF` | int |  | Genel Muhasebe Hesapları Referansı * |
| `STCENTERREF` | int |  | Masraf Merkezi Referansı * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `RECVSTTRANSREF` | int |  | Dağıtımı alan malzeme hareketi referansı * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `TRCODE` | smallint |  | Hareket türü * |
| `ADDEXPENSEUFRS` | float |  | Dağıtılan masraf (UFRS) * |
| `ADDRPEXPENSEUFRS` | float |  | Dağıtılan masraf (UFRS, RD) * |
| `DISTTOTALUFRS` | float |  | Dağıtılan toplam (UFRS) * |
| `PRDCOSTTRREF` | int |  | Üretim maliyeti hareketi referansı * |
| `TRANTYPE` | smallint |  | Tür * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `STCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `COSTDISTFCREF` + `COSTDISTLNREF`; `COSTDISTLNREF` + `LINENR`; `COSTDISTFCREF`; `STTRANSREF`


## LG_XXX_XX_STLNINFCOEF

Malzeme hareketlerinin enflasyon düzeltme katsayıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHEREF` | int |  | Kullanımda Değil * |
| `INVREF` | int |  | Kullanımda Değil * |
| `LINEREF` | int |  | Kullanımda Değil * |
| `FICHEDATE` | datetime |  | Kullanımda Değil * |
| `COEFARR0` … `COEFARR13` | float |  | Kullanımda Değil (14 alan) * |

**İndeksler:** `FICHEREF` + `LINEREF`
