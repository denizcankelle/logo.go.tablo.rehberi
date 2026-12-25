# Teminat Modülü

[← Ana sayfa](../README.md) · 4 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_COLLATRLCARD`](#lg_xxx_xx_collatrlcard) | Teminat kartları * | 82 |
| [`LG_XXX_XX_COLLATRLROLL`](#lg_xxx_xx_collatrlroll) | Teminat bordroları * | 53 |
| [`LG_XXX_XX_COLLATRLTRAN`](#lg_xxx_xx_collatrltran) | Teminat hareketleri * | 21 |
| [`LG_XXX_XX_COLLCOMMPAYTR`](#lg_xxx_xx_collcommpaytr) | Teminat komisyon ödemeleri * | 37 |

## LG_XXX_XX_COLLATRLCARD

Teminat kartları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DOC` | smallint |  | Çek / Senet Türü * |
| `CURRSTAT` | smallint |  | Mevcut Durum * |
| `PORTFOYNO` | varchar |  | Portföy numarası * |
| `PERIODIC` | smallint |  | Süreli * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `DOCODE` | varchar |  | Belge Numarası * |
| `COLLATRLTYPE` | smallint |  | Teminat türü * |
| `COLLUSETYPE` | smallint |  | Teminat kullanım türü * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `BANKREF` | int |  | Banka Referansı * |
| `BANKPROCTYPE` | smallint |  | Banka Hareket Türü * |
| `CLCARDREF` | int |  | Cari hesap referansı * |
| `CLBANKNAME` | varchar |  | Cari hesap banka adı * |
| `CLBANKBRANCH` | varchar |  | Cari hesap banka şubesi * |
| `CLBANKACCNO` | varchar |  | Cari hesap banka hesap no * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var * |
| `AMOUNT` | float |  | Miktar/tutar * |
| `TRCURR` | smallint |  | İD Türü * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı * |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `COMMTYPE` | smallint |  | Komisyon türü * |
| `COMMRATE` | float |  | Komisyon oranı * |
| `COMMAMOUNT` | float |  | Komisyon tutarı * |
| `BSMV` | float |  | BSMV * |
| `STAMPTAX` | float |  | Damga vergisi * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `RISKFACTOR` | float |  | Risk katsayısı * |
| `DEFINITION_` | varchar |  | Açıklama * |
| `OWING` | varchar |  | Borçlu - Çek/Senet * |
| `SERINO` | varchar |  | Seri numarası * |
| `MUHABIR` | varchar |  | Muhabir * |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `CITY` | varchar |  | Şehir * |
| `KEFIL` | varchar |  | Kefil * |
| `STAMPAMOUNT` | float |  | Damga vergisi tutarı * |
| `COMPAYOWNER` | smallint |  | Komisyonu ödeyen taraf * |
| `COMPAYBANKREF` | int |  | Komisyon ödeme bankası referansı * |
| `MORTGTYPE` | varchar |  | İpotek türü * |
| `MORTGRANK` | varchar |  | İpotek derecesi * |
| `MORTGYEVMINO` | varchar |  | İpotek yevmiye numarası * |
| `MORTGCILTNO` | varchar |  | Cilt numarası * |
| `MORTGPAGENO` | varchar |  | Sayfa numarası * |
| `MORTGLINENO` | varchar |  | Sıra numarası * |
| `MORTGDATE` | datetime |  | İpotek tarihi * |
| `MORTGPAFTANO` | varchar |  | Pafta numarası * |
| `MORTGADANO` | varchar |  | Ada numarası * |
| `MORTGPARSELNO` | varchar |  | Parsel numarası * |
| `MORTGAREA` | varchar |  | Yüzölçümü * |
| `MORTGBUILDAMNT` | varchar |  | İpotekli bina sayısı * |
| `MORTGBLOCKNO` | varchar |  | Blok numarası * |
| `MORTGLAYERNO` | varchar |  | Kat numarası * |
| `MORTGINDPARTNO` | varchar |  | Bağımsız bölüm numarası * |
| `MORTGADDR1` | varchar |  | İpotek adresi 1 * |
| `MORTGADDR2` | varchar |  | İpotek adresi 2 * |
| `REPAYPLANREF` | int |  | Geri Ödeme Planları Referansı * |
| `DEVIR` | smallint |  | Devir * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `PRINTCNT` | smallint |  | Yazdırma sayısı * |
| `PRINTDATE` | datetime |  | Yazdırma tarihi * |
| `EXCSTAMPTAX` | smallint |  | Damga vergisinden muaf * |
| `BSMVTAX` | smallint |  | BSMV uygulanır * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `BANKREF` | [`LG_XXX_BNCARD`](10-banka.md#lg_xxx_bncard) | * |
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `REPAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |

**İndeksler:** `DOC` + `PORTFOYNO`; `DOC` + `ENDDATE`; `DOC` + `SERINO`; `BEGDATE`


## LG_XXX_XX_COLLATRLROLL

Teminat bordroları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CLCARDREF` | int |  | Cari hesap referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `ROLLNO` | varchar |  | Fiş numarası * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `DATE_` | datetime |  | Tarih * |
| `TRCODE` | smallint |  | Hareket türü * |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `PROCTYPE` | smallint |  | İşlem türü * |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi * |
| `DOCCNT` | smallint |  | Fişlere Ait Çek/Senet Sayısı * |
| `PRINTCNT` | smallint |  | Yazdırma sayısı * |
| `TOTAL` | float |  | Toplam * |
| `TRCURR` | smallint |  | İD Türü * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı * |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `GENEXP1` | varchar |  | Genel açıklama 1 * |
| `GENEXP2` | varchar |  | Genel açıklama 2 * |
| `GENEXP3` | varchar |  | Genel açıklama 3 * |
| `GENEXP4` | varchar |  | Genel açıklama 4 * |
| `GENEXP5` | varchar |  | Genel açıklama 5 * |
| `GENEXP6` | varchar |  | Genel açıklama 6 * |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı * |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `CANCELLEDACC` | smallint |  | Muhasebeleştirme İşlemi İptal Edilmiş * |
| `TRADINGGRP` | varchar |  | Ticari İşlem Grubu * |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `PRINTDATE` | datetime |  | Yazdırma tarihi * |
| `APPROVE` | smallint |  | Kilit/onay bilgisi * |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |

**İndeksler:** `TRCODE` + `ROLLNO`; `DATE_` + `TRCODE` + `ROLLNO`; `ACCFICHEREF`


## LG_XXX_XX_COLLATRLTRAN

Teminat hareketleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DATE_` | datetime |  | Tarih * |
| `COLLCARDREF` | int |  | Teminat kartı referansı * |
| `COLLROLLREF` | int |  | Teminat bordrosu referansı * |
| `TRCODE` | smallint |  | Hareket türü * |
| `PROCTYPE` | smallint |  | İşlem türü * |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi * |
| `STATUS` | smallint |  | Durum * |
| `CLCARDREF` | int |  | Cari hesap referansı * |
| `BANKREF` | int |  | Banka Referansı * |
| `STATNO` | smallint |  | Durum numarası * |
| `LINENO_` | smallint |  | Satır numarası * |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `COSTREF` | int |  | Masraf merkezi referansı * |
| `CRSACCREF` | int |  | Kapanmış Hesabın Genel Muhasebe Hesabı referansı * |
| `CRSCOSTREF` | int |  | Kapanmış Hesap Masraf Merkezi referansı * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `BANKREF` | [`LG_XXX_BNCARD`](10-banka.md#lg_xxx_bncard) | * |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

**İndeksler:** `COLLCARDREF` + `STATNO`; `COLLROLLREF` + `LINENO_`; `DATE_`


## LG_XXX_XX_COLLCOMMPAYTR

Teminat komisyon ödemeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `COLLATCARDREF` | int |  | Teminat kartı referansı * |
| `COLLATROLLREF` | int |  | Teminat bordrosu referansı * |
| `COLLATTRNREF` | int |  | Teminat hareketi referansı * |
| `PERNR` | smallint |  | Dönem numarası * |
| `TRANSTYPE` | smallint |  | Hareket türü * |
| `PARENTREF` | int |  | Üst kayıt referansı * |
| `DUEDATE` | datetime |  | Vade * |
| `OPRDATE` | datetime |  | İşlem tarihi * |
| `LINENR` | smallint |  | Satır numarası * |
| `COMMISSIONTOTAL` | float |  | Komisyon toplamı * |
| `BSMVTOTAL` | float |  | BSMV tutarı * |
| `STAMPTAXTOTAL` | float |  | Damga vergisi toplamı * |
| `BNFCHREF` | int |  | Banka Fişleri Referansı * |
| `MODIFIED` | smallint |  | Değiştirilmiş * |
| `BNACCREF` | int |  | Banka hesabı referansı * |
| `TRRATECR` | float |  | Kredi kuru * |
| `TRRATEACC` | float |  | Muhasebe kuru * |
| `EARLYINTRATE` | float |  | Erken ödeme faizi * |
| `EARLYINTTOT` | float |  | Erken ödeme faiz tutarı * |
| `LATEINTRATE` | float |  | Geç ödeme faiz oranı * |
| `LATEINTTOT` | float |  | Geç ödeme faiz tutarı * |
| `ORGLOGICALREF` | int |  | Orijinal Kayıt referansı * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `DEVIR` | smallint |  | Devir * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `COLLATCARDREF` | [`LG_XXX_XX_COLLATRLCARD`](#lg_xxx_xx_collatrlcard) | * |
| `COLLATROLLREF` | [`LG_XXX_XX_COLLATRLROLL`](#lg_xxx_xx_collatrlroll) | * |
| `COLLATTRNREF` | [`LG_XXX_XX_COLLATRLTRAN`](#lg_xxx_xx_collatrltran) | * |
| `BNFCHREF` | [`LG_XXX_XX_BNFICHE`](10-banka.md#lg_xxx_xx_bnfiche) | * |
| `BNACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |

**İndeksler:** `COLLATCARDREF`
