# Vergi ve Beyanname Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_ADDTAX`](#lg_xxx_addtax) | Ek vergi kartları * | 25 |
| [`LG_XXX_ADDTAXLINE`](#lg_xxx_addtaxline) | Ek vergi oran/tutar satırları * | 20 |
| [`LG_XXX_MULTIADDTAX`](#lg_xxx_multiaddtax) | Karta bağlı birden fazla ek vergi * | 4 |
| [`LG_XXX_XX_MULTIADDTAXLN`](#lg_xxx_xx_multiaddtaxln) | Fiş satırlarının ek vergi detayları * | 27 |
| [`LG_XXX_DEDUCTLIMITS`](#lg_xxx_deductlimits) | Tevkifat limitleri * | 9 |
| [`LG_XXX_TAXDECLHDR`](#lg_xxx_taxdeclhdr) | Beyanname başlıkları * | 104 |
| [`LG_XXX_TAXDECLLINE`](#lg_xxx_taxdeclline) | Beyanname satırları * | 176 |
| [`LG_XXX_TAXDECLLINEACC`](#lg_xxx_taxdecllineacc) | Beyanname satırlarına bağlı hesaplar * | 6 |
| [`L_TAXOFFICE`](#l_taxoffice) | Vergi daireleri ‡ | 9 |
| [`LG_XXX_RETTAXPEGG`](#lg_xxx_rettaxpegg) | KDV iadesi alış/satış eşleşmeleri * | 34 |

## LG_XXX_ADDTAX

Ek vergi kartları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TAXGROUPID` | varchar | 31 | Ek Vergi Grubu ID * |
| `TAXCODE` | varchar | 31 | Ek Vergi Kodu * |
| `TAXDEF` | varchar | 61 | Ek Vergi Açıklaması * |
| `ADDTOCOST` | smallint |  | Ek Vergi Maliyeti * |
| `EFFECTKDV` | smallint |  | KDV matrahını etkiler * |
| `INLINENET` | smallint |  | Satır netine dahil * |
| `GLOBALCODE` | varchar |  | Global kod * |
| `CANTEFFECTCOST` | smallint |  | Maliyeti etkilemez * |
| `MULTIPLEADDTAX` | smallint |  | Birden fazla ek vergi * |
| `MULTIPLEORDERNO` | smallint |  | Çoklu ek vergi sıra numarası * |
| `EFFECTTAXVAL` | smallint |  | Vergi değerini etkiler * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `TAXCODE`; `TAXDEF`


## LG_XXX_ADDTAXLINE

Ek vergi oran/tutar satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ADDTAXREF` | int |  | Ek Vergi Referansı * |
| `BEGDATE` | datetime |  | Başlangıç Tarihi * |
| `TAXTYPE` | smallint |  | Vergi türü (0: Oran; 1: Tutar) * |
| `RATE` | float |  | Oran * |
| `AMOUNT` | float |  | Tutar * |
| `UNITTYPE` | smallint |  | Birim türü * |
| `UNITSETREF` | int |  | Birim Seti Referansı * |
| `UNITREF` | int |  | Birim referansı * |
| `DISCAMOUNT` | float |  | İndirim Tutarı * |
| `EXCEPTRATE` | float |  | İstisna oranı * |
| `EXCEPTAMOUNT` | float |  | İstisna tutarı * |
| `COLLECTRATE` | float |  | Tahsil oranı * |
| `COLLECTAMOUNT` | float |  | Tahsil tutarı * |
| `FCSPECODE` | varchar |  | Fiş özel kodu * |
| `TRSPECODE` | varchar |  | Satır özel kodu * |
| `TRSPECODE2` | varchar |  | Satır özel kodu 2 * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](#lg_xxx_addtax) |  |
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `ADDTAXREF`


## LG_XXX_MULTIADDTAX

Karta bağlı birden fazla ek vergi *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CARDTYPE` | smallint |  | Kart Türü * |
| `CARDREF` | int |  | Kart Referansı * |
| `ADDTAXREF` | int |  | Ek Vergi Referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](#lg_xxx_addtax) | * |


## LG_XXX_XX_MULTIADDTAXLN

Fiş satırlarının ek vergi detayları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHETYPE` | smallint |  | Fiş Türü * |
| `FICHEREF` | int |  | Fiş referansı * |
| `LINEREF` | int |  | Kalite Kontrol Satırı referansı * |
| `ADDTAXREF` | int |  | Ek Vergi Referansı * |
| `ADDTAXAMOUNT` | float |  | Ek Vergi Tutarı * |
| `ADDTAXVATMATRAH` | float |  | Ek vergi matrahı * |
| `ADDTAXAMNTISUPD` | smallint |  | Güncel Ek Vergi Tutarı * |
| `VATMATRAH` | float |  | KDV matrahı * |
| `ADDTAXRATE` | float |  | Ek Vergi Oranı * |
| `ADDTAXCONVFACT` | float |  | Ek Vergi Çevrim Katsayısı * |
| `ADDTAXDISCAMOUNT` | float |  | Ek Vergi İndirim Tutarı * |
| `EXADDTAXAMNT` | float |  | İstisna ek vergi tutarı * |
| `EXADDTAXRATE` | float |  | İstisna ek vergi oranı * |
| `EXADDTAXCONVF` | float |  | İstisna ek vergi çevrim katsayısı * |
| `ADDTAXACCREF` | int |  | Ek Vergi Genel Muhasebe Hesabı Referansı * |
| `ADDTAXCENTERREF` | int |  | Ek Vergi Masraf Merkezi Referansı * |
| `EXADDTAXAREF` | int |  | İstisna ek vergi muhasebe hesabı referansı * |
| `EXADDTAXCREF` | int |  | İstisna ek vergi masraf merkezi referansı * |
| `OTHRADDTAXAREF` | int |  | Diğer ek vergi muhasebe hesabı referansı * |
| `OTHRADDTAXCREF` | int |  | Diğer ek vergi masraf merkezi referansı * |
| `ADDTAXAMOUNTX` | float |  | Ek vergi tutarı (ek döviz) * |
| `ADDTAXVATMATRAHX` | float |  | Ek vergi KDV matrahı (ek döviz) * |
| `ADDTAXCONVFACTX` | float |  | Ek vergi çevrim katsayısı (ek döviz) * |
| `ADDTAXDISCAMOUNTX` | float |  | Ek vergi indirim tutarı (ek döviz) * |
| `EXADDTAXAMNTX` | float |  | İstisna ek vergi tutarı (ek döviz) * |
| `EXADDTAXCONVFX` | float |  | İstisna ek vergi çevrim katsayısı (ek döviz) * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](#lg_xxx_addtax) | * |
| `ADDTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXADDTAXAREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `EXADDTAXCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `OTHRADDTAXAREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `OTHRADDTAXCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |


## LG_XXX_DEDUCTLIMITS

Tevkifat limitleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `DEDUCTLIMIT` | float |  | Tevkifat limiti * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`


## LG_XXX_TAXDECLHDR

Beyanname başlıkları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TYP` | smallint |  | Tür * |
| `TAXDECLNO` | varchar |  | Beyanname numarası * |
| `TAXOFFCODE` | varchar |  | Vergi dairesi kodu * |
| `PERIODTYP` | smallint |  | Dönem türü * |
| `PERIOD` | smallint |  | Periyot * |
| `MONTH_` | smallint |  | Ay * |
| `YEAR_` | smallint |  | Yıl * |
| `BEGDT` | datetime |  | Başlangıç tarihi * |
| `ENDDT` | datetime |  | Bitiş tarihi * |
| `PAYERINF_TAXIDNR` | varchar |  | Mükellef vergi kimlik numarası * |
| `PAYERINF_NAME` | varchar |  | Mükellef adı * |
| `PAYERINF_SURNAME` | varchar |  | Mükellef soyadı * |
| `PAYERINF_EMAILADD` | varchar |  | Mükellef e-posta adresi * |
| `PAYERINF_CITYTELCD` | varchar |  | Mükellef telefon alan kodu * |
| `PAYERINF_TELNR` | varchar |  | Mükellef telefon numarası * |
| `PAYERINF_IDENNR` | varchar |  | Mükellef T.C. kimlik numarası * |
| `PAYERINF_TRDREGISNR` | varchar |  | Mükellef ticaret sicil numarası * |
| `PAYERINF_BAGKURNR` | varchar |  | Mükellef Bağ-Kur numarası * |
| `AGENTINF_TAXIDNR` | varchar |  | Kanuni temsilci vergi kimlik numarası * |
| `AGENTINF_NAME` | varchar |  | Kanuni temsilci adı * |
| `AGENTINF_SURNAME` | varchar |  | Kanuni temsilci soyadı * |
| `AGENTINF_EMAILADD` | varchar |  | Kanuni temsilci e-posta adresi * |
| `AGENTINF_CITYTELCD` | varchar |  | Kanuni temsilci telefon alan kodu * |
| `AGENTINF_TELNR` | varchar |  | Kanuni temsilci telefon numarası * |
| `AGENTINF_IDENNR` | varchar |  | Kanuni temsilci T.C. kimlik numarası * |
| `AGENTINF_TRDREGISNR` | varchar |  | Kanuni temsilci ticaret sicil numarası * |
| `AGENTINF_BAGKURNR` | varchar |  | Kanuni temsilci Bağ-Kur numarası * |
| `PERINF_TAXIDNR` | varchar |  | İlgili kişi vergi kimlik numarası * |
| `PERINF_NAME` | varchar |  | İlgili kişi adı * |
| `PERINF_SURNAME` | varchar |  | İlgili kişi soyadı * |
| `PERINF_EMAILADD` | varchar |  | İlgili kişi e-posta adresi * |
| `PERINF_CITYTELCD` | varchar |  | İlgili kişi telefon alan kodu * |
| `PERINF_TELNR` | varchar |  | İlgili kişi telefon numarası * |
| `PERINF_IDENNR` | varchar |  | İlgili kişi T.C. kimlik numarası * |
| `PERINF_TRDREGISNR` | varchar |  | İlgili kişi ticaret sicil numarası * |
| `PERINF_BAGKURNR` | varchar |  | İlgili kişi Bağ-Kur numarası * |
| `PREPINF_TAXIDNR` | varchar |  | Düzenleyen vergi kimlik numarası * |
| `PREPINF_NAME` | varchar |  | Düzenleyen adı * |
| `PREPINF_SURNAME` | varchar |  | Düzenleyen soyadı * |
| `PREPINF_EMAILADD` | varchar |  | Düzenleyen e-posta adresi * |
| `PREPINF_CITYTELCD` | varchar |  | Düzenleyen telefon alan kodu * |
| `PREPINF_TELNR` | varchar |  | Düzenleyen telefon numarası * |
| `PREPINF_IDENNR` | varchar |  | Düzenleyen T.C. kimlik numarası * |
| `PREPINF_TRDREGISNR` | varchar |  | Düzenleyen ticaret sicil numarası * |
| `PREPINF_BAGKURNR` | varchar |  | Düzenleyen Bağ-Kur numarası * |
| `SENDINF_TAXIDNR` | varchar |  | Gönderen vergi kimlik numarası * |
| `SENDINF_NAME` | varchar |  | Gönderen adı * |
| `SENDINF_SURNAME` | varchar |  | Gönderen soyadı * |
| `SENDINF_EMAILADD` | varchar |  | Gönderen e-posta adresi * |
| `SENDINF_CITYTELCD` | varchar |  | Gönderen telefon alan kodu * |
| `SENDINF_TELNR` | varchar |  | Gönderen telefon numarası * |
| `SENDINF_IDENNR` | varchar |  | Gönderen T.C. kimlik numarası * |
| `SENDINF_TRDREGISNR` | varchar |  | Gönderen ticaret sicil numarası * |
| `SENDINF_BAGKURNR` | varchar |  | Gönderen Bağ-Kur numarası * |
| `YMMINF_TAXIDNR` | varchar |  | YMM vergi kimlik numarası * |
| `YMMINF_NAME` | varchar |  | YMM adı * |
| `YMMINF_SURNAME` | varchar |  | YMM soyadı * |
| `YMMINF_EMAILADD` | varchar |  | YMM e-posta adresi * |
| `YMMINF_CITYTELCD` | varchar |  | YMM telefon alan kodu * |
| `YMMINF_TELNR` | varchar |  | YMM telefon numarası * |
| `YMMINF_IDENNR` | varchar |  | YMM T.C. kimlik numarası * |
| `YMMINF_TRDREGISNR` | varchar |  | YMM ticaret sicil numarası * |
| `YMMINF_BAGKURNR` | varchar |  | YMM Bağ-Kur numarası * |
| `TAXDECLCHK` | smallint |  | Beyanname işareti * |
| `TAXDECLID` | smallint |  | Beyanname kimliği * |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı * |
| `OTHSERVTOT` | float |  | Diğer hizmet toplamı * |
| `WORKERCNT` | smallint |  | Çalışan sayısı * |
| `ACTIVITYSUB` | varchar |  | Faaliyet konusu * |
| `ACTIVITYSUB2` | varchar |  | Faaliyet konusu 2 * |
| `PCTRIALTYP` | smallint |  | Geçici vergi/mizan türü * |
| `TRANSFERSTATUS` | smallint |  | Aktarım durumu * |
| `BMAILTO` | varchar |  | E-posta alıcısı * |
| `BMAILCC` | varchar |  | E-posta bilgi (CC) * |
| `BMAILBCC` | varchar |  | E-posta gizli bilgi (BCC) * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
| `TCVRGNO` | varchar |  | T.C. kimlik/vergi numarası * |
| `PATSAHDURUM` | smallint |  | Patent sahipliği durumu * |
| `TAXDECLRADIO` | smallint |  | Beyanname seçenek alanı * |
| `TAXDECLSGKCHK` | smallint |  | Beyanname SGK işareti * |
| `TAXDECLAPHBCHK` | smallint |  | Aylık prim ve hizmet belgesi (APHB) işareti * |
| `TAXDECLBRANCHN` | varchar |  | Beyanname şube numarası * |
| `BRANCH` | smallint |  | İşyeri * |
| `TAXDECLM19` | smallint |  | Beyanname 19. madde alanı * |
| `TAXDECLM20` | smallint |  | Beyanname 20. madde alanı * |
| `TAXDECLVERS` | smallint |  | Beyanname sürümü * |
| `BEGMONTH` | smallint |  | Başlangıç ayı * |
| `KISTDT` | int |  | Kıst dönem tarihi * |
| `KISTREASON` | smallint |  | Kıst dönem nedeni * |
| `BYNTYP` | smallint |  | Beyan türü * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `TYP` + `TAXDECLNO`; `TYP` + `BEGDT`


## LG_XXX_TAXDECLLINE

Beyanname satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TAXDECLREF` | int |  | Beyanname referansı * |
| `LISTTYP` | smallint |  | Liste türü * |
| `LINENR` | int |  | Satır numarası * |
| `TXTARR1` … `TXTARR25` | varchar |  | Metin alanı * (25 alan) * |
| `DTARR1` | datetime |  | Tarih alanı 1 * |
| `DTARR2` | datetime |  | Tarih alanı 2 * |
| `DTARR3` | datetime |  | Tarih alanı 3 * |
| `NUMARR1` … `NUMARR15` | float |  | Sayısal alan * (15 alan) * |
| `INTARR1` … `INTARR7` | smallint |  | Tamsayı alan * (7 alan) * |
| `ACCARR1_ITEMLEVEL` | smallint |  | Hesap satırı 1: satır seviyesi * |
| `ACCARR1_ITEMTYPE` | smallint |  | Hesap satırı 1: satır türü * |
| `ACCARR1_ITEMCODE` | varchar |  | Hesap satırı 1: satır kodu * |
| `ACCARR1_ITEMNAME` | varchar |  | Hesap satırı 1: satır adı * |
| `ACCARR1_BEGCODE` | varchar |  | Hesap satırı 1: başlangıç hesap kodu * |
| `ACCARR1_ENDCODE` | varchar |  | Hesap satırı 1: bitiş hesap kodu * |
| `ACCARR1_ACCTYPE` | smallint |  | Hesap satırı 1: hesap türü * |
| `ACCARR1_REMTYPE` | smallint |  | Hesap satırı 1: bakiye türü * |
| `ACCARR1_TOTTYPE` | smallint |  | Hesap satırı 1: toplam türü * |
| `ACCARR1_FORMULA` | varchar |  | Hesap satırı 1: formülü * |
| `ACCARR1_TOTAL` | float |  | Hesap satırı 1: toplamı * |
| `ACCARR2_ITEMLEVEL` | smallint |  | Hesap satırı 2: satır seviyesi * |
| `ACCARR2_ITEMTYPE` | smallint |  | Hesap satırı 2: satır türü * |
| `ACCARR2_ITEMCODE` | varchar |  | Hesap satırı 2: satır kodu * |
| `ACCARR2_ITEMNAME` | varchar |  | Hesap satırı 2: satır adı * |
| `ACCARR2_BEGCODE` | varchar |  | Hesap satırı 2: başlangıç hesap kodu * |
| `ACCARR2_ENDCODE` | varchar |  | Hesap satırı 2: bitiş hesap kodu * |
| `ACCARR2_ACCTYPE` | smallint |  | Hesap satırı 2: hesap türü * |
| `ACCARR2_REMTYPE` | smallint |  | Hesap satırı 2: bakiye türü * |
| `ACCARR2_TOTTYPE` | smallint |  | Hesap satırı 2: toplam türü * |
| `ACCARR2_FORMULA` | varchar |  | Hesap satırı 2: formülü * |
| `ACCARR2_TOTAL` | float |  | Hesap satırı 2: toplamı * |
| `ACCARR3_ITEMLEVEL` | smallint |  | Hesap satırı 3: satır seviyesi * |
| `ACCARR3_ITEMTYPE` | smallint |  | Hesap satırı 3: satır türü * |
| `ACCARR3_ITEMCODE` | varchar |  | Hesap satırı 3: satır kodu * |
| `ACCARR3_ITEMNAME` | varchar |  | Hesap satırı 3: satır adı * |
| `ACCARR3_BEGCODE` | varchar |  | Hesap satırı 3: başlangıç hesap kodu * |
| `ACCARR3_ENDCODE` | varchar |  | Hesap satırı 3: bitiş hesap kodu * |
| `ACCARR3_ACCTYPE` | smallint |  | Hesap satırı 3: hesap türü * |
| `ACCARR3_REMTYPE` | smallint |  | Hesap satırı 3: bakiye türü * |
| `ACCARR3_TOTTYPE` | smallint |  | Hesap satırı 3: toplam türü * |
| `ACCARR3_FORMULA` | varchar |  | Hesap satırı 3: formülü * |
| `ACCARR3_TOTAL` | float |  | Hesap satırı 3: toplamı * |
| `ACCARR4_ITEMLEVEL` | smallint |  | Hesap satırı 4: satır seviyesi * |
| `ACCARR4_ITEMTYPE` | smallint |  | Hesap satırı 4: satır türü * |
| `ACCARR4_ITEMCODE` | varchar |  | Hesap satırı 4: satır kodu * |
| `ACCARR4_ITEMNAME` | varchar |  | Hesap satırı 4: satır adı * |
| `ACCARR4_BEGCODE` | varchar |  | Hesap satırı 4: başlangıç hesap kodu * |
| `ACCARR4_ENDCODE` | varchar |  | Hesap satırı 4: bitiş hesap kodu * |
| `ACCARR4_ACCTYPE` | smallint |  | Hesap satırı 4: hesap türü * |
| `ACCARR4_REMTYPE` | smallint |  | Hesap satırı 4: bakiye türü * |
| `ACCARR4_TOTTYPE` | smallint |  | Hesap satırı 4: toplam türü * |
| `ACCARR4_FORMULA` | varchar |  | Hesap satırı 4: formülü * |
| `ACCARR4_TOTAL` | float |  | Hesap satırı 4: toplamı * |
| `ACCARR5_ITEMLEVEL` | smallint |  | Hesap satırı 5: satır seviyesi * |
| `ACCARR5_ITEMTYPE` | smallint |  | Hesap satırı 5: satır türü * |
| `ACCARR5_ITEMCODE` | varchar |  | Hesap satırı 5: satır kodu * |
| `ACCARR5_ITEMNAME` | varchar |  | Hesap satırı 5: satır adı * |
| `ACCARR5_BEGCODE` | varchar |  | Hesap satırı 5: başlangıç hesap kodu * |
| `ACCARR5_ENDCODE` | varchar |  | Hesap satırı 5: bitiş hesap kodu * |
| `ACCARR5_ACCTYPE` | smallint |  | Hesap satırı 5: hesap türü * |
| `ACCARR5_REMTYPE` | smallint |  | Hesap satırı 5: bakiye türü * |
| `ACCARR5_TOTTYPE` | smallint |  | Hesap satırı 5: toplam türü * |
| `ACCARR5_FORMULA` | varchar |  | Hesap satırı 5: formülü * |
| `ACCARR5_TOTAL` | float |  | Hesap satırı 5: toplamı * |
| `ACCARR6_ITEMLEVEL` | smallint |  | Hesap satırı 6: satır seviyesi * |
| `ACCARR6_ITEMTYPE` | smallint |  | Hesap satırı 6: satır türü * |
| `ACCARR6_ITEMCODE` | varchar |  | Hesap satırı 6: satır kodu * |
| `ACCARR6_ITEMNAME` | varchar |  | Hesap satırı 6: satır adı * |
| `ACCARR6_BEGCODE` | varchar |  | Hesap satırı 6: başlangıç hesap kodu * |
| `ACCARR6_ENDCODE` | varchar |  | Hesap satırı 6: bitiş hesap kodu * |
| `ACCARR6_ACCTYPE` | smallint |  | Hesap satırı 6: hesap türü * |
| `ACCARR6_REMTYPE` | smallint |  | Hesap satırı 6: bakiye türü * |
| `ACCARR6_TOTTYPE` | smallint |  | Hesap satırı 6: toplam türü * |
| `ACCARR6_FORMULA` | varchar |  | Hesap satırı 6: formülü * |
| `ACCARR6_TOTAL` | float |  | Hesap satırı 6: toplamı * |
| `ACCARR7_ITEMLEVEL` | smallint |  | Hesap satırı 7: satır seviyesi * |
| `ACCARR7_ITEMTYPE` | smallint |  | Hesap satırı 7: satır türü * |
| `ACCARR7_ITEMCODE` | varchar |  | Hesap satırı 7: satır kodu * |
| `ACCARR7_ITEMNAME` | varchar |  | Hesap satırı 7: satır adı * |
| `ACCARR7_BEGCODE` | varchar |  | Hesap satırı 7: başlangıç hesap kodu * |
| `ACCARR7_ENDCODE` | varchar |  | Hesap satırı 7: bitiş hesap kodu * |
| `ACCARR7_ACCTYPE` | smallint |  | Hesap satırı 7: hesap türü * |
| `ACCARR7_REMTYPE` | smallint |  | Hesap satırı 7: bakiye türü * |
| `ACCARR7_TOTTYPE` | smallint |  | Hesap satırı 7: toplam türü * |
| `ACCARR7_FORMULA` | varchar |  | Hesap satırı 7: formülü * |
| `ACCARR7_TOTAL` | float |  | Hesap satırı 7: toplamı * |
| `ACCARR8_ITEMLEVEL` | smallint |  | Hesap satırı 8: satır seviyesi * |
| `ACCARR8_ITEMTYPE` | smallint |  | Hesap satırı 8: satır türü * |
| `ACCARR8_ITEMCODE` | varchar |  | Hesap satırı 8: satır kodu * |
| `ACCARR8_ITEMNAME` | varchar |  | Hesap satırı 8: satır adı * |
| `ACCARR8_BEGCODE` | varchar |  | Hesap satırı 8: başlangıç hesap kodu * |
| `ACCARR8_ENDCODE` | varchar |  | Hesap satırı 8: bitiş hesap kodu * |
| `ACCARR8_ACCTYPE` | smallint |  | Hesap satırı 8: hesap türü * |
| `ACCARR8_REMTYPE` | smallint |  | Hesap satırı 8: bakiye türü * |
| `ACCARR8_TOTTYPE` | smallint |  | Hesap satırı 8: toplam türü * |
| `ACCARR8_FORMULA` | varchar |  | Hesap satırı 8: formülü * |
| `ACCARR8_TOTAL` | float |  | Hesap satırı 8: toplamı * |
| `ACCARR9_ITEMLEVEL` | smallint |  | Hesap satırı 9: satır seviyesi * |
| `ACCARR9_ITEMTYPE` | smallint |  | Hesap satırı 9: satır türü * |
| `ACCARR9_ITEMCODE` | varchar |  | Hesap satırı 9: satır kodu * |
| `ACCARR9_ITEMNAME` | varchar |  | Hesap satırı 9: satır adı * |
| `ACCARR9_BEGCODE` | varchar |  | Hesap satırı 9: başlangıç hesap kodu * |
| `ACCARR9_ENDCODE` | varchar |  | Hesap satırı 9: bitiş hesap kodu * |
| `ACCARR9_ACCTYPE` | smallint |  | Hesap satırı 9: hesap türü * |
| `ACCARR9_REMTYPE` | smallint |  | Hesap satırı 9: bakiye türü * |
| `ACCARR9_TOTTYPE` | smallint |  | Hesap satırı 9: toplam türü * |
| `ACCARR9_FORMULA` | varchar |  | Hesap satırı 9: formülü * |
| `ACCARR9_TOTAL` | float |  | Hesap satırı 9: toplamı * |
| `ACCARR10_ITEMLEVEL` | smallint |  | Hesap satırı 10: satır seviyesi * |
| `ACCARR10_ITEMTYPE` | smallint |  | Hesap satırı 10: satır türü * |
| `ACCARR10_ITEMCODE` | varchar |  | Hesap satırı 10: satır kodu * |
| `ACCARR10_ITEMNAME` | varchar |  | Hesap satırı 10: satır adı * |
| `ACCARR10_BEGCODE` | varchar |  | Hesap satırı 10: başlangıç hesap kodu * |
| `ACCARR10_ENDCODE` | varchar |  | Hesap satırı 10: bitiş hesap kodu * |
| `ACCARR10_ACCTYPE` | smallint |  | Hesap satırı 10: hesap türü * |
| `ACCARR10_REMTYPE` | smallint |  | Hesap satırı 10: bakiye türü * |
| `ACCARR10_TOTTYPE` | smallint |  | Hesap satırı 10: toplam türü * |
| `ACCARR10_FORMULA` | varchar |  | Hesap satırı 10: formülü * |
| `ACCARR10_TOTAL` | float |  | Hesap satırı 10: toplamı * |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı * |
| `TAXDECCHCK1` | smallint |  | Beyanname satır işareti 1 * |
| `TAXDECCHCK2` | smallint |  | Beyanname satır işareti 2 * |
| `TAXDECCHCK3` | smallint |  | Beyanname satır işareti 3 * |
| `TAXDECCHCK4` | smallint |  | Beyanname satır işareti 4 * |
| `COUNTRYCODE` | varchar |  | Ülke Kodu * |
| `ITEMDEFS` | varchar |  | Malzeme açıklamaları * |
| `ITEMAMOUNTS` | varchar |  | Malzeme miktarları * |
| `TAXASSESSMENTTYPE` | smallint |  | Tarh türü * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `TAXDECLREF` + `LISTTYP` + `LINENR`


## LG_XXX_TAXDECLLINEACC

Beyanname satırlarına bağlı hesaplar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TAXDECLHDREF` | int |  | Beyanname başlığı referansı * |
| `TAXDECLLNREF` | int |  | Beyanname satırı referansı * |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `FIELDNR` | smallint |  | Alan numarası * |
| `ISSUBACC` | smallint |  | Alt hesap mı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |


## L_TAXOFFICE

Vergi daireleri ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `ADDR1` | varchar |  | Adres İlk Satır * |
| `ADDR2` | varchar |  | Adres İkinci Satır * |
| `CNTRNR` | int |  | Ülke numarası * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CNTRNR` + `CODE`; `NAME`


## LG_XXX_RETTAXPEGG

KDV iadesi alış/satış eşleşmeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TAXDECLREF` | int |  | Beyanname referansı * |
| `LINENR` | smallint |  | Satır numarası * |
| `RETTYPE` | smallint |  | İade türü * |
| `PINVREF` | int |  | Alış faturası referansı * |
| `PLINEREF` | int |  | Alış satırı referansı * |
| `SINVREF` | int |  | Satış faturası referansı * |
| `SLINEREF` | int |  | Satış satırı referansı * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `AMOUNT` | float |  | Miktar/tutar * |
| `TOTAL` | float |  | Toplam * |
| `TOTALVAT` | float |  | Toplam KDV * |
| `PINVDATE` | datetime |  | Alış faturası tarihi * |
| `PINVDOCODE` | varchar |  | Alış faturası belge numarası * |
| `PINVFICHENO` | varchar |  | Alış faturası fiş numarası * |
| `PPERIODNR` | int |  | Alış dönem numarası * |
| `SPERIODNR` | int |  | Satış dönem numarası * |
| `EXPORTVATAMNT` | float |  | İhracat KDV tutarı * |
| `CUSTDOCNO` | varchar |  | GGB Formu Numarası * |
| `RETTRANSCODE` | varchar |  | İade işlem kodu * |
| `UOMREF` | int |  | Birim referansı * |
| `CLIENTREF` | int |  | Cari hesap referansı * |
| `PEXIMFCTYPE` | smallint |  | Alış dış ticaret fişi türü * |
| `SEXIMFCTYPE` | smallint |  | Satış dış ticaret fişi türü * |
| `PLINETYPE` | smallint |  | Alış satırı türü * |
| `UPLOADTYPE` | varchar |  | Yüklenim türü * |
| `DOCDISPER` | int |  | Belge indirim dönemi * |
| `DOCUPLPER` | int |  | Belge yüklenim dönemi * |
| `SMAINAMNT` | float |  | Satış ana birim miktarı * |
| `PAMOUNT` | float |  | Alış miktarı * |
| `VREGNUMBER` | varchar |  | Araç tescil numarası * |
| `VIDENNUMBER` | varchar |  | Araç şasi numarası * |
| `TOTALBASEDSLP` | float |  | Dayanak fiş toplamı * |
| `TOTALVATBASEDSLP` | float |  | Dayanak fiş KDV toplamı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
