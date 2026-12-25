# Çek ve Senet Modülü

[← Ana sayfa](../README.md) · 4 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_CSCARD`](#lg_xxx_xx_cscard) | Çek ve senet kartları | 67 |
| [`LG_XXX_XX_CSROLL`](#lg_xxx_xx_csroll) | Çek/senet bordroları | 57 |
| [`LG_XXX_XX_CSTRANS`](#lg_xxx_xx_cstrans) | Çek/senet hareketleri | 20 |
| [`LG_XXX_XX_CSPAYMENT`](#lg_xxx_xx_cspayment) | Çek/senet kısmi tahsilat ve ödemeleri * | 17 |

## LG_XXX_XX_CSCARD

Çek ve senet kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOC` | smallint |  | Çek/senet türü (1: müşteri çeki 2: müşteri senedi 3: kendi çekimiz 4: borç senedimiz) |
| `CURRSTAT` | smallint |  | Mevcut durum (1: Portföyde, 2: Ciro edildi, 3: Teminata verildi, 4: Tahsile verildi, 5: Protestolu tahsile verildi, 6: İade edildi, 7: Protesto edildi, 8: Tahsil edildi, 9: Kendi çekimiz, 10: Borç senedimiz, 11: Karşılığı yok, 12: Tahsil edilemiyor) |
| `OURBANKREF` | int |  | Banka Çeki * |
| `PORTFOYNO` | varchar | 9 | Portföy numarası |
| `SERINO` | varchar | 25 | Çek Numarası |
| `BANKNAME` | varchar | 21 | Banka Adı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CITY` | varchar | 15 | Şehir (Ödeme Yeri) |
| `OWING` | varchar | 31 | Borçlu - Çek/Senet |
| `KEFIL` | varchar | 31 | Kefil * |
| `MUHABIR` | varchar | 11 | Muhabir * |
| `BRANCH` | smallint |  | Şube * |
| `DUEDATE` | datetime |  | Vade |
| `SETDATE` | datetime |  | Tanzim Tarihi |
| `STAMP` | float |  | Pul * |
| `AMOUNT` | float |  | Tutar |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `RISKUPDATE` | smallint |  | Riskten düşülecek * |
| `DEVIR` | smallint |  | Devir |
| `INUSE` | smallint |  | Kullanımda * |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı * |
| `COLLREPRATE` | float |  | Tahsilatta RD Kuru * |
| `COLLTRRATE` | float |  | Tahsilatta işlem dövizi kuru * |
| `CANCELLED` | smallint |  | İptal edilmiş (0: Hayır 1: Evet) * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `BNBRANCHNO` | varchar | 17 | Banka Şubesi Numarası * |
| `BNACCOUNTNO` | varchar | 17 | Banka Hesabı Numarası * |
| `DEPTADDR1` | varchar | 51 | Borçlu Adresi 1 * |
| `DEPTADDR2` | varchar | 51 | Borçlu Adresi 2 * |
| `DEPTCITY` | varchar | 21 | Borçlu - Şehir Açıklaması * |
| `DEPTCITYCODE` | varchar | 13 | Borçlu - Şehir Kodu * |
| `DEPTCOUNTRY` | varchar | 21 | Borçlu - Ülke Açıklaması * |
| `DEPTCOUNTRYCODE` | varchar | 13 | Borçlu - Ülke Kodu * |
| `DEPTPOSTCODE` | varchar | 11 | Borçlu - Posta Kodu * |
| `DEPTTELNRS1` | varchar | 16 | Borçlu - Telefon Numarası 1 * |
| `DEPTTELNRS2` | varchar | 16 | Borçlu - Telefon Numarası 2 * |
| `DEPTFAXNR` | varchar | 16 | Borçlu - Faks Numarası * |
| `DEPTTOWN` | varchar | 51 | Borçlu - İlçe Açıklaması * |
| `DEPTTOWNCODE` | varchar | 13 | Borçlu - İlçe Kodu * |
| `DEPTDISTRICT` | varchar | 51 | Borçlu - Semt Açıklaması * |
| `DEPTDISTRICTCODE` | varchar | 13 | Borçlu - Semt Kodu * |
| `OPSTAT` | smallint |  | Hareket durumu * |
| `PRINTCNT` | smallint |  | Basılmış Olanların Sayısı * |
| `NEWSERINO` | varchar | 31 | Yeni seri num. * |
| `PROJECTREF` | int |  | Proje Referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDDATE`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `OURBANKREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

**İndeksler:** `DOC` + `PORTFOYNO`; `DOC` + `DUEDATE`; `DOC` + `SERINO`; `DUEDATE`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_CSROLL

Çek/senet bordroları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Banka Hesabı Referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `ROLLNO` | varchar | 9 | Fiş numarası * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `DATE_` | datetime |  | Tarih * |
| `TRCODE` | smallint |  | İşlem türü (1: Çek girişi, 2: Senet girişi, 3: Çek çıkış (cari hesaba), 4: Senet çıkış (cari hesaba), 5: Çek çıkış (banka tahsil), 6: Senet çıkış (Banka tahsil), 7: Çek çıkış (banka teminat), 8: Senet çıkış (banka teminat), 9: İşlem Bordrosu (müşteri çeki), 10: İşlem bordrosu (müşteri senedi), 11: İşlem bordrosu (kendi çekimiz), 12: İşlem bordrosu (borç senedimiz)) |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `DESTBRANCH` | smallint |  | Hedef işyeri * |
| `DESTDEPARTMENT` | smallint |  | Hedef bölüm * |
| `CARDMD` | smallint |  | Kart Modül Numarası (1: 4 Cari Hesap (5); 5: 8 Banka Hesabı (7)) * |
| `PROCTYPE` | smallint |  | İşlem Bordrosu Türü * |
| `ONEPAYLINE` | smallint |  | (Ortalama) Tek Satırdaki Ödeme * |
| `FROMCASH` | smallint |  | Kasadan * |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi * |
| `AVERAGEAGE` | int |  | Ortalama Yaş * |
| `DOCCNT` | smallint |  | Fişlere Ait Çek/Senet Sayısı * |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap * |
| `TOTAL` | float |  | Tutar * |
| `TRCURR` | smallint |  | İD Türü * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | Hareket tutarı * |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `GENEXP1` | varchar | 51 | Açıklama * |
| `GENEXP2` | varchar | 51 | Açıklama * |
| `GENEXP3` | varchar | 51 | Açıklama * |
| `GENEXP4` | varchar | 51 | Açıklama * |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı * |
| `CASHTRANSREF` | int |  | Kasa hareketi referansı * |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `CANCELLEDACC` | smallint |  | Muhasebeleştirme iptal (0: Hayır 1: Evet) * |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu * |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `OPSTAT` | smallint |  | Hareket durumu * |
| `INFIDX` | float |  | Enflasyon Endeksi * |
| `PROJECTREF` | int |  | Proje Referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDDATE`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | `TRCODE=01, 02, 03, 04, 09, 10, 11, 12` |
| `CARDREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | `TRCODE=05, 06, 07, 08,` |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `CASHTRANSREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) |  |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

**İndeksler:** `TRCODE` + `ROLLNO`; `DATE_` + `TRCODE` + `ROLLNO`; `ACCFICHEREF`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_CSTRANS

Çek/senet hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `CSREF` | int |  | Çek / Senet Kartı referansı |
| `ROLLREF` | int |  | Fiş referansı * |
| `TRCODE` | smallint |  | Hareket türü * |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi * |
| `DEVIR` | smallint |  | Devir * |
| `STATUS` | smallint |  | Statü (1: Portföyde, 2: Ciro edildi, 3: Teminata verildi, 4: Tahsile verildi, 5: Protestolu tahsile verildi, 6: İade edildi, 7: Protesto edildi, 8: Tahsil edildi, 9: Kendi çekimiz, 10: Borç senedimiz, 11: Karşılığı yok, 12: Tahsil edilemiyor) |
| `CARDMD` | smallint |  | Kart Modül Numarası (1: 4 Cari Hesap (5); 5: 8 Banka Hesabı (7)) * |
| `CARDREF` | int |  | Kart Referansı |
| `STATNO` | smallint |  | Statü numarası * |
| `LINENO_` | smallint |  | Fişin hangi satır numarası * |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `COSTREF` | int |  | Masraf Merkezi referansı * |
| `CRSACCREF` | int |  | Kapanmış Hesabın Genel Muhasebe Hesabı referansı * |
| `CRSCOSTREF` | int |  | Kapanmış Hesap Masraf Merkezi referansı * |
| `FROMCASH` | smallint |  | Kasadan * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `OPSTAT` | smallint |  | Hareket durumu * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CSREF` | [`LG_XXX_XX_CSCARD`](#lg_xxx_xx_cscard) |  |
| `ROLLREF` | [`LG_XXX_XX_CSROLL`](#lg_xxx_xx_csroll) |  |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `COSTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CRSCOSTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | `TRCODE=01, 02, 03, 04, 09, 10, 11, 12` |
| `CARDREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | `TRCODE=05, 06, 07, 08,` |

**İndeksler:** `CSREF` + `STATNO`; `ROLLREF` + `LINENO_`; `DATE_`


## LG_XXX_XX_CSPAYMENT

Çek/senet kısmi tahsilat ve ödemeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PAYTYPE` | smallint |  | Ödeme türü * |
| `BNACCREF` | int |  | Banka hesabı referansı * |
| `CSHACCREF` | int |  | Kasa referansı * |
| `CASHTRNSREF` | int |  | Kasa hareketi referansı * |
| `BNFCREF` | int |  | Banka fişi referansı * |
| `CLFCREF` | int |  | Cari hesap fişi referansı * |
| `CSREF` | int |  | Çek / Senet Kartı referansı * |
| `DATE_` | datetime |  | Tarih * |
| `AMOUNT` | float |  | Miktar/tutar * |
| `DUEDIFFAMNT` | float |  | Vade farkı tutarı * |
| `TRCURR` | smallint |  | İD Türü * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı * |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `DEVIR` | smallint |  | Devir * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BNACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
