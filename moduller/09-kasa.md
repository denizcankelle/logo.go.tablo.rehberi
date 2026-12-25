# Kasa Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_KSCARD`](#lg_xxx_kscard) | Kasa kartları ‡ | 23 |
| [`LG_XXX_XX_KSLINES`](#lg_xxx_xx_kslines) | Kasa işlemleri | 75 |
| [`LG_XXX_XX_CSHTOTS`](#lg_xxx_xx_cshtots) | Kasaların günlük toplamları ‡ | 7 |
| [`LG_XXX_XX_GNTOTCSH`](#lg_xxx_xx_gntotcsh) | Kasa genel toplamları * | 5 |
| [`LG_XXX_XX_KSDISTDETLINES`](#lg_xxx_xx_ksdistdetlines) | Kasa işlemlerinin muhasebe dağıtım detayları * | 26 |

## LG_XXX_KSCARD

Kasa kartları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 17 | Hesap Kodu * |
| `NAME` | varchar | 51 | Hesap Adı * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `EXPLAIN` | varchar | 51 | Açıklama * |
| `ADDR1` | varchar | 51 | Adres Satırı * |
| `ADDR2` | varchar | 51 | Adres Satırı * |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı * |
| `WFSTATUS` | int |  | Kullanımda Değil * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`; `ACTIVE` + `CODE`; `LOGICALREF` + `ACTIVE` + `NAME`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_XX_KSLINES

Kasa işlemleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Kasa kart referansı * |
| `VCARDREF` | int |  | Virman yapılan kasa referansı * |
| `TRANSREF` | int |  | Tanımlanmış modül hareketleri referansı |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `CSACCREF` | int |  | Karşı Kasanın Genel Muhasebe Hesabı referansı * |
| `CSCENTERREF` | int |  | Karşı Kasa Masraf Merkezi referansı * |
| `DATE_` | datetime |  | Tarih * |
| `HOUR_` | smallint |  | Saat * |
| `MINUTE_` | smallint |  | Dakika * |
| `TRCODE` | smallint |  | Hareket türü (11,12 :Cari hesap,; 21: 22: Banka; 31: 39: Fatura,; 61: 64 : Çek/Senet,; 71: 74 Kasa) |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `DESTBRANCH` | smallint |  | Hedef işyeri * |
| `DESTDEPARTMENT` | smallint |  | Hedef bölüm * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `FICHENO` | varchar | 9 | Fiş Numarası |
| `CUSTTITLE` | varchar | 51 | Kasa açıklaması * |
| `LINEEXP` | varchar | 51 | Satır Açıklaması |
| `AMOUNT` | float |  | Tutar * |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı * |
| `TRCURR` | smallint |  | İD Türü * |
| `SIGN` | smallint |  | Borç/Alacak İşareti * |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı * |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap * |
| `CANCELLEDACC` | smallint |  | Muhasebeleştirme iptal(0: Hayır 1: Evet) * |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu * |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `GPOPTYPE` | smallint |  | Gider Pusulası Hizmet Türü (0: Malzeme, 1: Hizmet) * |
| `GPINCOMETACRAT` | float |  | Gider Pusulası Stopaj Oranı * |
| `GPFUNDSHARERAT` | float |  | Gider Pusulası Fon Payı Oranı * |
| `GPPLATE` | varchar | 17 | Gider Pusulası * |
| `GPTAXACC` | int |  | Gider Pusulası Stopaj Genel Muhasebe Hesabı referansı * |
| `GPFUNDACC` | int |  | Gider Pusulası Fon Payı Genel Muhasebe Hesabı referansı * |
| `GPADDR` | varchar | 51 | Gider Pusulası Adresi * |
| `SMMVATRATE` | float |  | Serbest meslek makbuzu KDV oranı * |
| `SMMVATACREF` | int |  | Serbest meslek makbuzu KDV muhasebe hesabı referansı * |
| `SMMVATCENTREF` | int |  | Serbest meslek makbuzu KDV masraf merkezi referansı * |
| `SMMDOCODE` | varchar | 9 | Serbest meslek makbuzu belge numarası * |
| `INFIDX` | float |  | Enflasyon Endeksi * |
| `TRANGRPNO` | varchar | 9 | İşlem grup num. * |
| `TRANGRPLINENO` | smallint |  | İşlem grubu satır num. * |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi * |
| `VATINC` | smallint |  | KDV dahil / hariç * |
| `VATRAT` | float |  | KDV oranı * |
| `VATACCREF` | int |  | KDV muhasebe hesabı referansı * |
| `VATTOT` | float |  | KDV tutarı * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `DOCODE` | varchar |  | Belge numarası |
| `EMFLINEREF` | int |  | Muhasebe satırı referansı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) † |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDDATE`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_KSCARD`](#lg_xxx_kscard) |  |
| `VCARDREF` | [`LG_XXX_KSCARD`](#lg_xxx_kscard) |  |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CSCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `GPTAXACC` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `GPFUNDACC` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `TRANSREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | `TRCODE=61 - 64` |
| `TRANSREF` | [`LG_XXX_XX_CLFLINE`](03-cari.md#lg_xxx_xx_clfline) | `TRCODE=11 - 12` |
| `TRANSREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | `TRCODE=31 - 39` |
| `TRANSREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | `TRCODE=21 - 22` |
| `SMMVATACREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |

**İndeksler:** `CARDREF` + `DATE_` + `HOUR_` + `MINUTE_` + `FICHENO`; `CARDREF` + `FICHENO`; `TRANSREF`; `SIGN`; `ACCFICHEREF`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_CSHTOTS

Kasaların günlük toplamları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CARDREF` | int |  | KSCARD LOGICALREF * |
| `TOTTYPE` | smallint |  | Nakit Toplam Türü * |
| `DAY_` | smallint |  | Gün * |
| `DEBIT` | float |  | Borç * |
| `CREDIT` | float |  | Alacak * |
| `DATE_` | datetime |  | Tarih * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_KSCARD`](#lg_xxx_kscard) |  |

**İndeksler:** `CARDREF` + `TOTTYPE` + `DAY_`


## LG_XXX_XX_GNTOTCSH

Kasa genel toplamları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CARDREF` | int |  | KSCARD LOGICALREF * |
| `TOTTYPE` | smallint |  | Nakit Toplam Türü * |
| `DEBIT` | float |  | Borç * |
| `CREDIT` | float |  | Alacak * |

**İndeksler:** `CARDREF` + `TOTTYPE`


## LG_XXX_XX_KSDISTDETLINES

Kasa işlemlerinin muhasebe dağıtım detayları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CARDREF` | int |  | KSCARD LOGICALREF * |
| `CASHTRANSREF` | int |  | KSLINES LOGICALREF * |
| `LINENR` | smallint |  | Satır Numarası * |
| `CSDISTTEMPLINE` | smallint |  | Kasa hesabı (0: Karşı hesap; 1: Kasa) * |
| `ACCREF` | int |  | Muhasebe hesabı referansı * |
| `CENTERREF` | int |  | Masraf merkezi referansı * |
| `PROJECTREF` | int |  | Proje referansı * |
| `DISTRATE` | float |  | Dağıtım Oranı * |
| `DATE_` | datetime |  | Tarih * |
| `TRCODE` | smallint |  | Hareket türü (11,12 :Cari hesap,; 21: 22: Banka; 31: 39: Fatura,; 61: 64 : Çek/Senet,; 71: 74 Kasa) * |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `AMOUNT` | float |  | Tutar * |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı * |
| `TRCURR` | smallint |  | İD Türü * |
| `SIGN` | smallint |  | Borç/Alacak İşareti * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `DISTTEMPLNTYP` | smallint |  | Kasa muhasebe dağıtım satır tipi (1: Kasa; 2: Hareket; 3: KDV) * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_KSCARD`](#lg_xxx_kscard) |  |
| `CASHTRANSREF` | [`LG_XXX_XX_KSLINES`](#lg_xxx_xx_kslines) |  |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

**İndeksler:** `CASHTRANSREF`; `CENTERREF` + `DATE_` + `SIGN`; `PROJECTREF` + `DATE_` + `SIGN`
