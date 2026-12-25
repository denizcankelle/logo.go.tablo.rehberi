# Sabit Kıymet Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | Sabit kıymet kayıtları ‡ | 85 |
| [`LG_XXX_FAYEAR`](#lg_xxx_fayear) | Sabit kıymetlerin yıllık amortisman ve değerleme bilgileri ‡ | 50 |
| [`LG_XXX_FAYEARSTOP`](#lg_xxx_fayearstop) | Amortismanın durdurulduğu dönemler * | 8 |
| [`LG_XXX_FATRANS`](#lg_xxx_fatrans) | Sabit kıymet zimmet hareketleri * | 41 |
| [`LG_XXX_FAEXPENSE`](#lg_xxx_faexpense) | Sabit kıymete bağlanan giderler * | 12 |
| [`LG_XXX_FAREGNEWVALUE`](#lg_xxx_faregnewvalue) | Sabit kıymet yeni değer kayıtları * | 11 |
| [`L_FAREGEXPC`](#l_faregexpc) | Sabit kıymet gider kodları * | 3 |
| [`L_FAREGTYPES`](#l_faregtypes) | Sabit kıymet türleri * | 3 |

## LG_XXX_FAREGIST

Sabit kıymet kayıtları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `REGCODE` | varchar | 17 | Kayıt kodu * |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `TRANSFER` | smallint |  | Devir / Yeni Kayıt (1: Aktarım İçin; 0: Satınalma için) * |
| `CRDREF` | int |  | Kart Referansı * |
| `FICHEREF` | int |  | Hareket referansı (Malzeme fişi / İrsaliye) * |
| `DATEIN` | datetime |  | Alım Tarihi * |
| `DATEOFDEPR` | datetime |  | Amortisman Başlangıcı * |
| `QUANTITY` | float |  | Miktar * |
| `TOTOUT` | float |  | İndirilen Miktar * |
| `INVALUE` | float |  | Giriş Maliyeti * |
| `VATAMOUNT` | float |  | İndirilecek KDV * |
| `VATDUR` | smallint |  | KDV süresi * |
| `DEPRRATE` | float |  | Amortisman Oranı * |
| `DEPRDUR` | smallint |  | Amortisman Periyodu * |
| `DEPRTYPE` | smallint |  | Amortisman Türü * |
| `REVFLAG` | smallint |  | Değerleme İşareti * |
| `REVDEPFLAG` | smallint |  | Değerleme Amortisman İşareti * |
| `PARTDEP` | smallint |  | Parçalı Amortisman * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `REPORTRATE` | float |  | RD Kuru * |
| `INVALUEX` | float |  | Giriş Maliyeti (RD) * |
| `EXPTOTAL` | float |  | Toplam masraf * |
| `ACCUMDEPR` | float |  | Toplam amortisman * |
| `ACCUMREVAL` | float |  | Toplam yeniden değerleme * |
| `EXPTOTALX` | float |  | Toplam masraf (RD) * |
| `ACCUMDEPRX` | float |  | Birikmiş Amortisman (Raporlama Dövizi) * |
| `ACCUMREVALX` | float |  | Yeniden Değerleme (RD) * |
| `DEPRTYPE2` | smallint |  | Alternatif Amortisman Türü * |
| `DEPRRATE2` | float |  | Alternatif Amortisman Oranı * |
| `DEPRDUR2` | smallint |  | Alternatif Amortisman Periyodu * |
| `REVALFLAG2` | smallint |  | Alternatif Yeniden Değerleme İşareti * |
| `REVDEPRFLAG2` | smallint |  | Alternatif Amortisman Değerleme İşareti * |
| `BEGREVAL` | float |  | Kayıtlı sabit kıymet değerleme * |
| `BEGDEPR` | float |  | Kayıtlı sabit kıymet amortismanı * |
| `BEGREVDEPR` | float |  | Kayıtlı sabit kıymet değerleme amortismanı * |
| `BEGREVALX` | float |  | Kayıtlı sabit kıymet değerleme (RD) * |
| `BEGDEPRX` | float |  | Kayıtlı sabit kıymet amortismanı (RD) * |
| `BEGREVDEPRX` | float |  | Kayıtlı sabit kıymet değerleme amortismanı (RD) * |
| `OPVALS_BEGREVAL` | float |  | Kayıtlı sabit kıymet değerleme (açılışta) * |
| `OPVALS_BEGDEPR` | float |  | Kayıtlı sabit kıymet amortismanı (açılışta) * |
| `OPVALS_BEGREVDEPR` | float |  | Kayıtlı sabit kıymet değerleme amortismanı (açılışta) * |
| `OPVALSX_BEGREVAL` | float |  | Kayıtlı sabit kıymet değerleme (açılışta, RD) * |
| `OPVALSX_BEGDEPR` | float |  | Kayıtlı sabit kıymet amortismanı (açılışta, RD) * |
| `OPVALSX_BEGREVDEPR` | float |  | Kayıtlı sabit kıymet değerleme amortismanı (açılışta, RD) * |
| `DATEOFDEPR2` | int |  | Amortisman Başlangıcı 2 * |
| `PARTDEP2` | smallint |  | Parçalı Amortisman 2 * |
| `DEPRTYPE3` | smallint |  | Enflasyon Muhasebesi Amortisman Türü * |
| `DEPRRATE3` | float |  | Enflasyon Muhasebesi Amortisman Oranı * |
| `DEPRDUR3` | smallint |  | Enflasyon Muhasebesi Amortisman Periyodu * |
| `PARTDEP3` | smallint |  | Enflasyon Muhasebesi Parçalı Amortisman * |
| `DATEOFDEPR3` | int |  | Enflasyon Muhasebesi Amortisman Tarihi * |
| `OPVALSINF_BEGREVAL` | float |  | Enflasyon Muhasebesi Amortisman Artırımı * |
| `OPVALSINF_BEGDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Amortismanı (Devir) * |
| `OPVALSINF_BEGREVDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme Amortismanı (Devir) * |
| `OPVALSINFX_BEGREVAL` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme (Devir, RD) * |
| `OPVALSINFX_BEGDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Amortismanı (Devir, RD) * |
| `OPVALSINFX_BEGREVDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme Amortismanı (Devir, RD) * |
| `DIFFPRICE` | float |  | Fiyat farkı * |
| `DIFFREPPRICE` | float |  | Fiyat farkı (RD) * |
| `INFIDX` | float |  | Enflasyon Endeksi * |
| `INVDISCINCL` | smallint |  | Yatırım İndirim Oranı * |
| `INVDISCRATE` | float |  | Yatırım İndirim Oranı * |
| `ANNUALDISTVAL` | smallint |  | Yıllara Yaygın Maliyet Kullanılacak * |
| `INFLBASEDVALUE` | float |  | Enf. Düz. Esas Tutar * |
| `REGDEFINITION` | varchar | 51 | Sabit Kıymet Kaydı Açıklaması * |
| `DEPRTYPE4` | smallint |  | Enflasyon Muhasebesi Amortisman Türü * |
| `DEPRRATE4` | float |  | Enflasyon Muhasebesi Amortisman Oranı * |
| `DEPRDUR4` | smallint |  | Enflasyon Muhasebesi Amortisman Periyodu * |
| `PARTDEP4` | smallint |  | Enflasyon Muhasebesi Parçalı Amortisman * |
| `DATEOFDEPR4` | int |  | Enflasyon Muhasebesi Amortisman Tarihi * |
| `OPVALSINF2_BEGREVAL` | float |  | Enflasyon Muhasebesi Amortisman Artırımı * |
| `OPVALSINF2_BEGDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Amortismanı (Devir) * |
| `OPVALSINF2_BEGREVDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme Amortismanı (Devir) * |
| `OPVALSINFX2_BEGREVAL` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme (Devir, RD) * |
| `OPVALSINFX2_BEGDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Amortismanı (Devir, RD) * |
| `OPVALSINFX2_BEGREVDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme Amortismanı (Devir, RD) * |
| `INFIDX2` | float |  | Enflasyon Endeksi2 * |
| `ANNUALDISTVAL2` | smallint |  | Yıllara Yaygın Maliyet Kullanılacak * |
| `INFLBASEDVALUE2` | float |  | Enf. Düz. Esas Tutar * |
| `DATEACTIVE` | int |  | Aktif Tarihi * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CRDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `FICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) |  |

**İndeksler:** `CRDREF` + `DATEIN`; `REGCODE`


## LG_XXX_FAYEAR

Sabit kıymetlerin yıllık amortisman ve değerleme bilgileri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Sabit Kıymet Yıllık Kaydı referansı * |
| `TABLETY` | smallint |  | Tablo türü (0: Yerel, 1: Dövizli) * |
| `FREGREF` | int |  | Sabit Kıymet Kaydı referansı * |
| `YEAR_` | smallint |  | Yıl * |
| `DRATE` | float |  | Amortisman Oranı * |
| `REVRATE` | float |  | Yeniden değerleme oranı * |
| `DTYPE` | smallint |  | Amortisman türü (1: Normal, 2: Azalan Bakiyeler) * |
| `QUANOUT` | float |  | İndirilen Miktar * |
| `LOCFIGS_COSTOP` | float |  | Yerel para birimi başlangıç num. * |
| `LOCFIGS_EXPUSUAL` | float |  | Değerlemeye Tabi Giderler (Yerel Para Birimi için) * |
| `LOCFIGS_EXPOUTREV` | float |  | Değerleme Harici Giderler (Yerel Para Birimi için) * |
| `LOCFIGS_CUMEXPOR` | float |  | Değerleme Harici Giderler (Yerel Para Birimi için) * |
| `LOCFIGS_AMOUNTOUT` | float |  | İndirilen Değer (Yerel Para Birimi İçin) * |
| `LOCFIGS_AMOUNTOUTR` | float |  | Değerleme Harici İndirilen Tutar (Yerel Para Birimi İçin) * |
| `LOCFIGS_BOOKVALOP` | float |  | Değerleme Öncesi Sabit Kıymet Değeri (Yerel Para Birimi için) * |
| `LOCFIGS_ACCDEPROP` | float |  | Değerleme Öncesi Birikmiş Amortisman (Yerel Para Birimi için) * |
| `LOCFIGS_ACCDPOUT` | float |  | Birikmiş Amortismandan Düşülecek Tutar (Yerel Para Birimi için) * |
| `LOCFIGS_BOOKVALRV` | float |  | Değerleme Sonrası Sabit Kıymet Değeri (Yerel Para Birimi için) * |
| `LOCFIGS_ACCDEPRRV` | float |  | Değerleme Sonrası Birikmiş Amortisman (Yerel Para Birimi için) * |
| `LOCFIGS_DEPRANN` | float |  | Yıllık Amortisman Tutarı (Yerel Para Birimi) * |
| `LOCFIGS_ACCDEPREOY` | float |  | Yıl Sonu Birikmiş Amortisman (Yerel Para Birimi için) * |
| `LOCFIGS_ACCDEPRCST` | float |  | Maliyetlendirme İçin Birikmiş Amortisman (Yerel Para Birimi için) * |
| `CURFIGS_COSTOP` | float |  | Raporlama dövizi başlangıç num. * |
| `CURFIGS_EXPUSUAL` | float |  | Değerlemeye Tabi Giderler (RD için) * |
| `CURFIGS_EXPOUTREV` | float |  | Değerleme Harici Giderler (RD için) * |
| `CURFIGS_CUMEXPOR` | float |  | Değerleme Harici Giderler (Raporlama Dövizi için) * |
| `CURFIGS_AMOUNTOUT` | float |  | İndirilen Değer (RD İçin) * |
| `CURFIGS_AMOUNTOUTR` | float |  | Değerleme Harici İndirilen Tutar (RD İçin) * |
| `CURFIGS_BOOKVALOP` | float |  | Değerleme Öncesi Sabit Kıymet Değeri (RD için) * |
| `CURFIGS_ACCDEPROP` | float |  | Değerleme Öncesi Birikmiş Amortisman (Raporlama Dövizi için) * |
| `CURFIGS_ACCDPOUT` | float |  | Birikmiş Amortismandan Düşülecek Tutar (Raporlama Dövizi için) * |
| `CURFIGS_BOOKVALRV` | float |  | Değerleme Sonrası Sabit Kıymet Değeri (RD için) * |
| `CURFIGS_ACCDEPRRV` | float |  | Değerleme Sonrası Birikmiş Amortisman (Raporlama Dövizi için) * |
| `CURFIGS_DEPRANN` | float |  | Yıllık Amortisman Tutarı (RD) * |
| `CURFIGS_ACCDEPREOY` | float |  | Yıl Sonu Birikmiş Amortisman (RD için) * |
| `CURFIGS_ACCDEPRCST` | float |  | Maliyetlendirme İçin Birikmiş Amortisman (Raporlama Dövizi için) * |
| `VATPOSTED` | float |  | Muhasebeleşmiş KDV * |
| `DACCFLAG` | smallint |  | Amortisman Muhasebe İşareti * |
| `RACCFLAG` | smallint |  | Değerleme Muhasebeleştirme İşareti * |
| `VACCFLAG` | smallint |  | KDV muhasebeleştirme işareti * |
| `CALCMON` | smallint |  | Hesaplanan Dönem Sonu * |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişleri Referansı * |
| `LOCFIGS2_PERDREVAL` | float |  | Periyodik aktif değerleme * |
| `LOCFIGS2_PERDACCDEPRRV` | float |  | Periyodik birikmiş amortisman değerlemesi * |
| `LOCFIGS2_PERDDEPR` | float |  | Periyodik amortisman * |
| `CURFIGS2_PERDREVAL` | float |  | Periyodik aktif değerleme (RD) * |
| `CURFIGS2_PERDACCDEPRRV` | float |  | Periyodik birikmiş amortisman değerlemesi (RD) * |
| `CURFIGS2_PERDDEPR` | float |  | Periyodik amortisman (RD) * |
| `INFIDX` | float |  | Enflasyon Endeksi * |
| `CLOSED` | smallint |  | Amortisman Tablosu Kapama * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |

**İndeksler:** `TABLETY` + `FREGREF` + `YEAR_`


## LG_XXX_FAYEARSTOP

Amortismanın durdurulduğu dönemler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı * |
| `STARTDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `EXPLANATION` | varchar |  | Açıklama * |
| `STOPFORACC` | smallint |  | Muhasebe için durdur * |
| `STOPFORTAX` | smallint |  | Vergi için durdur * |
| `LINENO_` | smallint |  | Satır numarası * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |


## LG_XXX_FATRANS

Sabit kıymet zimmet hareketleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PERREF` | int |  | Çalışan referansı * |
| `EMPGRPREF` | int |  | Çalışan Grup referansı * |
| `FAREF` | int |  | Sabit kıymet referansı * |
| `TRCODE` | smallint |  | Hareket türü * |
| `FICHENO` | varchar |  | Fiş Numarası * |
| `DOCODE` | varchar |  | Belge Numarası * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `BRANCH` | smallint |  | İşyeri * |
| `FACTORY` | smallint |  | Fabrika * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `WAREHOUSE` | smallint |  | Ambar * |
| `FADEPARTMENT` | varchar |  | Sabit kıymetin bölümü * |
| `AMOUNT` | float |  | Miktar/tutar * |
| `DATE_` | datetime |  | Tarih * |
| `LASTTRANDATE` | datetime |  | Son hareket tarihi * |
| `HAVEDATE` | datetime |  | Teslim alma tarihi * |
| `PLNDUEDATE` | datetime |  | Planlanan vade tarihi * |
| `DUEDATE` | datetime |  | Vade * |
| `FASTATUS` | smallint |  | Sabit kıymet durumu * |
| `EXP` | varchar |  | Açıklama * |
| `ISEMPGRP` | smallint |  | Çalışan grubu mu * |
| `FATRANSREF` | int |  | Sabit kıymet hareketi referansı * |
| `OLDAMNT` | float |  | Eski miktar * |
| `GROUPNR` | int |  | Grup numarası * |
| `LINENR` | smallint |  | Satır numarası * |
| `PROJECTREF` | int |  | Proje Referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](26-bordro.md#lh_xxx_person) | * |
| `FAREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |

**İndeksler:** `FAREF`; `PERREF`; `FICHENO`; `DATE_`; `FATRANSREF`


## LG_XXX_FAEXPENSE

Sabit kıymete bağlanan giderler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FAREGISTREF` | int |  | Sabit kıymet kaydı referansı * |
| `FAEXPITEMREF` | int |  | Gider kalemi referansı * |
| `FAEXSTFCREF` | int |  | Giderin malzeme fişi referansı * |
| `FAEXSTLINEREF` | int |  | Giderin malzeme hareketi referansı * |
| `FAEXPTYP` | smallint |  | Gider türü * |
| `FAEXPBINDDATE` | datetime |  | Giderin bağlanma tarihi * |
| `FAEXPFAREGREF` | int |  | Giderin bağlandığı sabit kıymet referansı * |
| `DEVIR` | smallint |  | Devir * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`


## LG_XXX_FAREGNEWVALUE

Sabit kıymet yeni değer kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı * |
| `DATE_` | datetime |  | Tarih * |
| `NEWVALUE` | float |  | Yeni değer * |
| `LINENO_` | smallint |  | Satır numarası * |
| `ACCFLG` | smallint |  | Muhasebeleştirildi işareti * |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı * |
| `REPORTRATE` | float |  | RD Kuru * |
| `NEWREPORTNET` | float |  | Yeni değer (RD) * |
| `DEPTABTYP` | smallint |  | Amortisman tablosu türü * |
| `LINEEXP` | varchar |  | Satır Açıklaması * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |


## L_FAREGEXPC

Sabit kıymet gider kodları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `RCODE` | varchar |  | Kod * |
| `RDEF` | varchar |  | Açıklama * |

**İndeksler:** `RCODE`


## L_FAREGTYPES

Sabit kıymet türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `RCODE` | varchar |  | Kod * |
| `RDEF` | varchar |  | Açıklama * |

**İndeksler:** `RCODE`
