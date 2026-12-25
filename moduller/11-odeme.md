# Ödeme ve Tahsilat Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_PAYTRANS`](#lg_xxx_xx_paytrans) | Ödeme/tahsilat hareketleri ve borç kapama bilgileri | 60 |
| [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) | Ödeme planları | 28 |
| [`LG_XXX_PAYLINES`](#lg_xxx_paylines) | Ödeme planı satırları | 17 |
| [`LG_XXX_REPAYPLANS`](#lg_xxx_repayplans) | Banka geri ödeme planları * | 27 |
| [`LG_XXX_REPAYPLANSLN`](#lg_xxx_repayplansln) | Banka geri ödeme planı satırları * | 19 |
| [`LG_XXX_XX_EXCDIFFTRANS`](#lg_xxx_xx_excdifftrans) | Kur farkı hareketleri * | 13 |
| [`LG_XXX_DISCPAYLINES`](#lg_xxx_discpaylines) | Ödeme planı iskonto satırları * | 9 |
| [`LG_XXX_XX_DISCPAYTRANS`](#lg_xxx_xx_discpaytrans) | İskontolu ödeme hareketleri * | 14 |

## LG_XXX_XX_PAYTRANS

Ödeme/tahsilat hareketleri ve borç kapama bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Cari Hesap Kartı referansı |
| `DATE_` | datetime |  | Tarih |
| `MODULENR` | smallint |  | Kart modül numarası (4: fatura 5: cari hesap 6: çek/senet 7: banka 10: kasa hareketi 61-62: çek/senet - cari hesap hareketi) |
| `SIGN` | smallint |  | Borç/Alacak İşareti |
| `FICHEREF` | int |  | Fiş referansı |
| `FICHELINEREF` | int |  | Fiş satırı referansı |
| `TRCODE` | smallint |  | Tanımlanmış fiş türü |
| `TOTAL` | float |  | Toplam |
| `PAID` | float |  | Ödenen tutar |
| `EARLYINTRATE` | float |  | Erken ödeme faizi * |
| `LATELYINTRATE` | float |  | Geç ödeme faizi * |
| `CROSSREF` | int |  | Kapanmış İşlem referansı |
| `PAIDINCASH` | smallint |  | Ödenmiş |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `PROCDATE` | datetime |  | Hareket tarihi |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `REPORTRATE` | float |  | RD Kuru * |
| `MODIFIED` | smallint |  | Değiştirilmiş (Evet / Hayır) * |
| `REMINDLEV` | smallint |  | İhtar seviyesi * |
| `REMINDSENT` | smallint |  | İhtar gönderme (evet/hayır) * |
| `CROSSCURR` | smallint |  | Kapanmış İşlem Döviz Türü * |
| `CROSSTOTAL` | float |  | Kapanmış İşlem Toplamı * |
| `DISCFLAG` | smallint |  | İndirim Satırı (Evet / Hayır) * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `CLOSINGRATE` | float |  | Borç takip döviz kuru * |
| `DISCDUEDATE` | datetime |  | Kullanımda Değil * |
| `OPSTAT` | smallint |  | Hareket durumu * |
| `INFIDX` | float |  | Enflasyon Endeksi * |
| `PAYNO` | smallint |  | Ödeme num. * |
| `DELAYTOTAL` | float |  | Gecikme Tutarı * |
| `LASTSENDREMLEV` | int |  | Gönderim seviyesi * |
| `POINTTRANS` | smallint |  | Puan hareketi * |
| `BANKPAYDATE` | datetime |  | Geri Ödeme Tarihi (Banka) * |
| `POSCOMSN` | float |  | POS hizmet komisyonu * |
| `POINTCOMSN` | float |  | Puan komisyonu * |
| `BANKACCREF` | int |  | Banka Hesabı referansı |
| `PAYMENTTYPE` | smallint |  | Ödeme türü (0. İşlem yapılmayacak; 1. Nakit; 2. Çek; 3. Senet; 4. Kredi kartı; 5. Mağaza kartı) * |
| `CASHACCREF` | int |  | Kasa referansı * |
| `TRNET` | float |  | İşlem dövizi net tutarı * |
| `REPAYPLANREF` | int |  | Geri Ödeme Planları Referansı * |
| `DUEDIFFCOMSN` | float |  | Vade Farkı * |
| `CALCTYPE` | smallint |  | Tutar Hesabı * |
| `NETTOTAL` | float |  | Net Toplam * |
| `REPYPLNAPPLIED` | smallint |  | Geri Ödeme Planı Uygulansın? * |
| `PAYTRCURR` | smallint |  | Karşı Hareket Ödemesi Döviz Bilgisi * |
| `PAYTRRATE` | float |  | Karşı Hareket Ödemesi Döviz Kuru * |
| `PAYTRNET` | float |  | Karşı Hareket Ödeme Tutarı * |
| `BNTRCREATED` | smallint |  | Kredi kartı açık tutarı için kk sihirbazı tarafından işlem gördü mü? * |
| `BNFCHREF` | int |  | Banka Fişleri Referansı * |
| `BNFLNREF` | int |  | Banka Hareket Referansı * |
| `INSTALTYPE` | smallint |  | Taksit Türü (1: Taksit Ödemesi; 2: Tahsilat) * |
| `INSTALREF` | int |  | Taksit referansı * |
| `MAININSTALREF` | int |  | Taksit referansı * |
| `APPROVENUM` | - |  | POS onay numarası † |
| `DEVIRPROCDATE` | datetime |  | Devir işlemine ait tarih † |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `FICHEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) |  |
| `FICHEREF` | [`LG_XXX_XX_CLFLINE`](03-cari.md#lg_xxx_xx_clfline) | `MODULENR=4 and TRCODE=INVOICE.TRCODE` |
| `FICHEREF` | [`LG_XXX_XX_CSROLL`](08-cek-ve-senet.md#lg_xxx_xx_csroll) | `MODULENR=5 AND TRCODE=CLFLINE.TRCODE` |
| `FICHEREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | `MODULENR=6 AND TRCODE=CSROLL.TRCODE` |
| `FICHEREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | `MODULENR=7` |
| `FICHELINEREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | `MODULENR=10` |
| `CROSSREF` | [`LG_XXX_XX_PAYTRANS`](#lg_xxx_xx_paytrans) | `MODULENR=6` |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) |  |
| `CASHACCREF` | [`LG_XXX_KSCARD`](09-kasa.md#lg_xxx_kscard) |  |
| `REPAYPLANREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |
| `BNFCHREF` | [`LG_XXX_XX_BNFICHE`](10-banka.md#lg_xxx_xx_bnfiche) |  |
| `BNFLNREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) |  |
| `INSTALREF` | [`LG_XXX_XX_INSTALCARD`](04-fatura.md#lg_xxx_xx_instalcard) |  |
| `MAININSTALREF` | [`LG_XXX_XX_INSTALCARD`](04-fatura.md#lg_xxx_xx_instalcard) |  |

**İndeksler:** `CARDREF` + `TRCURR` + `DATE_` + `SIGN` + `MODULENR` + `FICHEREF`; `MODULENR` + `FICHEREF` + `SIGN`; `DATE_`


## LG_XXX_PAYPLANS

Ödeme planları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 17 | Ödeme planı kodu |
| `DEFINITION_` | varchar | 51 | Ödeme planı açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `EARLYINTEREST` | float |  | Erken ödeme faizi * |
| `LATEINTEREST` | float |  | Geç Ödeme * |
| `COUNTER` | int |  | Basılmış Toplam Hesap * |
| `WRKDAYS` | smallint |  | Çalışma günleri * |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `PPGROUPCODE` | varchar | 11 | Ödeme planı grup kodu * |
| `PPGROUPREF` | int |  | Ödeme planı grup referansı * |
| `BANKACCREF` | int |  | Banka Hesabı referansı * |
| `DEFINITION2` | varchar | 51 | Açıklama 2 * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PPGROUPREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) |  |

**İndeksler:** `CODE`; `ACTIVE` + `CODE`; `LOGICALREF` + `SITEID` + `ORGLOGICREF`


## LG_XXX_PAYLINES

Ödeme planı satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PAYPLANREF` | int |  | Ödeme Planı Referansı |
| `LINENO_` | smallint |  | Satır Numarası |
| `AFTERDAYS` | smallint |  | Tarihe eklenecek değer * |
| `FORMULA` | varchar | 31 | Formül * |
| `CONDITION` | varchar | 51 | Koşul * |
| `DAY_` | varchar | 8 | Gün |
| `MOUNTH` | varchar | 6 | Ay |
| `YEAR_` | varchar | 6 | Yıl |
| `RNDVALUE` | int |  | Yuvarlama tabanı * |
| `ABSDATE` | datetime |  | Tarih * |
| `DATETYPE` | smallint |  | Tarih Türü * |
| `DISCRATE` | float |  | İndirim Oranı * |
| `PAYMENTTYPE` | smallint |  | Ödeme türü * |
| `BANKACCREF` | int |  | Banka Hesabı Referansı * |
| `REPAYDEFREF` | int |  | Geri Ödeme Planları Referansı * |
| `TRCURR` | smallint |  | İD Türü * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) |  |
| `REPAYDEFREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |

**İndeksler:** `PAYPLANREF` + `LINENO_`


## LG_XXX_REPAYPLANS

Banka geri ödeme planları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 17 | Geri Ödeme Plan Kodu * |
| `DEFINITION_` | varchar | 51 | Geri Ödeme Plan Tanımı * |
| `BANKACCREF` | int |  | Banka Hesapları Referansı * |
| `BEGDATE` | datetime |  | Geri Ödeme Plan Tanımı Başlangıç Tarihi * |
| `ENDDATE` | datetime |  | Geri Ödeme Plan Tanımı Bitiş Tarihi * |
| `SPECODE` | varchar | 11 | Geri Ödeme Plan Tanımı Özel Kodu * |
| `CYPHCODE` | varchar | 11 | Geri Ödeme Plan Tanımı Yetki Kodu * |
| `WRKDAYS` | smallint |  | Çalışma günleri * |
| `ACTIVE` | smallint |  | Kullanım durumu * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `EARLYINTEREST` | float |  | Erken ödeme faizi * |
| `LATEINTEREST` | float |  | Geç ödeme faizi * |
| `DEFAULTFLG` | smallint |  | Öndeğer * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `ACTIVE` + `CODE`; `WFSTATUS`


## LG_XXX_REPAYPLANSLN

Banka geri ödeme planı satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `REPAYPLANREF` | int |  | Geri Ödeme Planları Referansı * |
| `LINENO_` | smallint |  | Geri Ödeme Planı Satır Numarası * |
| `FORMULA` | varchar | 31 | Geri Ödeme Planı Formülü * |
| `CONDITION` | varchar | 51 | Geri Ödeme Plan Koşulu * |
| `DAY` | varchar | 8 | Geri Ödeme Plan Günü * |
| `MONTH` | varchar | 6 | Geri Ödeme Planı Ayı * |
| `YEAR` | varchar | 6 | Geri Ödeme Planı Yılı * |
| `RNDVALUE` | float |  | Geri Ödeme Planı Yuvarlama Tabanı * |
| `DISCRATE` | float |  | Geri Ödeme Planı İndirim Oranı * |
| `POSCOMSN` | float |  | Geri Ödeme Planı Hizmet Komisyonu * |
| `POINTCOMSN` | float |  | Geri Ödeme Planı Puan Komisyonu * |
| `DUEDIFFCOMSN` | float |  | Geri Ödeme Planı Vade Farkı * |
| `CALCTYPE` | smallint |  | Tutar Hesabı * |
| `REPAYDAY` | varchar | 8 | Geri Ödeme Günü * |
| `REPAYMONTH` | varchar | 6 | Geri Ödeme Ayı * |
| `FORMULA1` | varchar |  | Formül 1 * |
| `FORMULA2` | varchar |  | Formül 2 * |
| `FORMULA3` | varchar |  | Formül 3 * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `REPAYPLANREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) | * |

**İndeksler:** `REPAYPLANREF` + `LINENO_`


## LG_XXX_XX_EXCDIFFTRANS

Kur farkı hareketleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHEREF` | int |  | Fiş referansı * |
| `MODNR` | smallint |  | Modül numarası * |
| `TRCODE` | smallint |  | Hareket türü * |
| `CLOSEDMODNR` | smallint |  | Kapanan modül numarası * |
| `CLOSEDTRCODE` | smallint |  | Kapanan hareket türü * |
| `CLOSEDSOURCEFREF` | int |  | Kapanan kaynak fiş referansı * |
| `CLOSINGMODNR` | smallint |  | Kapatan modül numarası * |
| `CLOSINGTRCODE` | smallint |  | Kapatan hareket türü * |
| `CLOSINGSOURCEFREF` | int |  | Kapatan kaynak fiş referansı * |
| `DEBIT` | float |  | Borç * |
| `CREDIT` | float |  | Alacak * |
| `CCURRENCY` | smallint |  | Döviz * |

## LG_XXX_DISCPAYLINES

Ödeme planı iskonto satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PAYPLANREF` | int |  | Ödeme planı log. referansı |
| `PAYLINEREF` | int |  | Ödeme satırları log. referansı |
| `DAY_` | varchar | 8 | Gün |
| `DISCRATE` | float |  | İndirim Oranı |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |
| `PAYLINEREF` | [`LG_XXX_PAYLINES`](#lg_xxx_paylines) |  |

**İndeksler:** `PAYLINEREF` + `DAY_`

## LG_XXX_XX_DISCPAYTRANS

İskontolu ödeme hareketleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PAYTRANREF` | int |  | KSLINES LOGICALREF |
| `CARDREF` | int |  | KSCARD LOGICALREF |
| `TRCODE` | smallint |  | Hareket türü (11,12 :Cari hesap,; 21: 22: Banka; 31: 39: Fatura,; 61: 64 : Çek/Senet,; 71: 74 Kasa) |
| `MODULENR` | smallint |  | Kart Modül Numarası (10: Kasa) |
| `TSIGN` | smallint |  | Borç/Alacak İşareti |
| `FICHEREF` | int |  | Fiş referansı |
| `FICHELINEREF` | int |  | Fiş satırı referansı |
| `DISCRATE` | float |  | İndirim Oranı |
| `DISCDUEDATE` | datetime |  | Geçerlilik tarihi |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PAYTRANREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) |  |
| `CARDREF` | [`LG_XXX_KSCARD`](09-kasa.md#lg_xxx_kscard) |  |
| `FICHEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | `MODULENR=4 and TRCODE=INVOICE.TRCODE` |
| `FICHEREF` | [`LG_XXX_XX_CLFLINE`](03-cari.md#lg_xxx_xx_clfline) | `MODULENR=5 AND TRCODE=CLFLINE.TRCODE` |
| `FICHEREF` | [`LG_XXX_XX_CSROLL`](08-cek-ve-senet.md#lg_xxx_xx_csroll) | `MODULENR=6 AND TRCODE=CSROLL.TRCODE` |
| `FICHEREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | `MODULENR=7` |
| `FICHEREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | `MODULENR=10` |
| `FICHELINEREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | `MODULENR=6` |
