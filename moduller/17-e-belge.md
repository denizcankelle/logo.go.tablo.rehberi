# e-Belge Modülü

[← Ana sayfa](../README.md) · 24 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_EINVOICEDET`](#lg_xxx_xx_einvoicedet) | e-Fatura ve e-İrsaliye detayları * | 88 |
| [`LG_XXX_XX_EARCHIVEDET`](#lg_xxx_xx_earchivedet) | e-Arşiv fatura detayları | 73 |
| [`LG_XXX_XX_EPRODUCERRECDET`](#lg_xxx_xx_eproducerrecdet) | e-Müstahsil makbuzu detayları * | 27 |
| [`LG_XXX_XX_ETRADESMANINVDET`](#lg_xxx_xx_etradesmaninvdet) | e-Serbest meslek/esnaf belgesi detayları * | 26 |
| [`LG_XXX_XX_RESPONSEHISTORY`](#lg_xxx_xx_responsehistory) | e-Belge yanıt geçmişi * | 9 |
| [`LG_XXX_EBOOKINFO`](#lg_xxx_ebookinfo) | e-Defter dönem bilgileri * | 67 |
| [`LG_XXX_EBOOKPARAMS`](#lg_xxx_ebookparams) | e-Defter parametreleri * | 51 |
| [`LG_XXX_XX_EBOOKDETAILDOC`](#lg_xxx_xx_ebookdetaildoc) | e-Defter belge detayları | 12 |
| [`LG_XXX_XX_GIBACCFICHE`](#lg_xxx_xx_gibaccfiche) | GİB defter beyan fişleri * | 27 |
| [`LG_XXX_XX_GIBACCFICHELN`](#lg_xxx_xx_gibaccficheln) | GİB defter beyan fişi satırları * | 40 |
| [`LG_XXX_XX_EINVOICELOG`](#lg_xxx_xx_einvoicelog) | e-Fatura eşleştirme kayıtları * | 23 |
| [`LG_XXX_XX_LDXRECDELREQ`](#lg_xxx_xx_ldxrecdelreq) | LDX kayıt silme istekleri * | 14 |
| [`LG_XXX_XX_SPECTEMPLATES`](#lg_xxx_xx_spectemplates) | Özel e-belge tasarım şablonları * | 7 |
| [`L_DRIVERS`](#l_drivers) | Şoförler * | 6 |
| [`L_GIBDOCTYPE`](#l_gibdoctype) | GİB belge türleri * | 8 |
| [`L_GIBLINETYPE`](#l_giblinetype) | GİB satır türleri * | 4 |
| [`L_GIBRECTYPE`](#l_gibrectype) | GİB kayıt türleri * | 6 |
| [`L_GIBSUBRECTYPE`](#l_gibsubrectype) | GİB kayıt alt türleri * | 9 |
| [`L_GIBDOCLINETYPEREL`](#l_gibdoclinetyperel) | GİB belge ve satır türü eşleşmeleri * | 4 |
| [`L_GIBLINERECTYPEREL`](#l_giblinerectyperel) | GİB satır ve kayıt türü eşleşmeleri * | 3 |
| [`L_GIBLNSBRCTYPREL`](#l_giblnsbrctyprel) | GİB satır ve kayıt alt türü eşleşmeleri * | 3 |
| [`L_GIBFAREGTYPE`](#l_gibfaregtype) | GİB sabit kıymet türleri * | 7 |
| [`L_GIBOTHERPARAMS`](#l_gibotherparams) | GİB diğer parametreleri * | 5 |
| [`L_GIBMMPARAM`](#l_gibmmparam) | GİB entegrasyon anahtarları * | 3 |

## LG_XXX_XX_EINVOICEDET

e-Fatura ve e-İrsaliye detayları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INVOICEREF` | int |  | Fatura Referansı * |
| `STFREF` | int |  | Malzeme fişi referansı * |
| `EINVOICETYP` | smallint |  | e-Fatura türü * |
| `PROFILEID` | smallint |  | e-Belge senaryosu (profil) * |
| `ESTATUS` | smallint |  | e-Belge durumu * |
| `ESTARTDATE` | datetime |  | Dönem başlangıç tarihi * |
| `EENDDATE` | datetime |  | Dönem bitiş tarihi * |
| `EDESCRIPTION` | varchar |  | Dönem açıklaması * |
| `EDURATION` | float |  | Dönem süresi * |
| `EDURATIONTYPE` | smallint |  | Dönem süre birimi * |
| `TAXTYPE` | smallint |  | Vergi türü * |
| `TUNAME` | varchar |  | Turist adı * |
| `TUSURNAME` | varchar |  | Turist soyadı * |
| `TUPASSPORTNO` | varchar |  | Turist pasaport numarası * |
| `TUPASSPORTDATE` | datetime |  | Pasaport tarihi * |
| `TUNATIONALITY` | varchar |  | Turist uyruğu * |
| `TUNATIONALITYNAME` | varchar |  | Turist uyruğu adı * |
| `TUBANKNAME` | varchar |  | Turist banka adı * |
| `TUBNACCOUNTNO` | varchar |  | Turist banka hesap numarası * |
| `TUBNBRANCH` | varchar |  | Turist banka şubesi * |
| `TUPAYMENTNOTE` | varchar |  | Turist ödeme notu * |
| `TUBNCURR` | varchar |  | Turist banka hesabı dövizi * |
| `ADDR1` | varchar |  | Adres İlk Satır * |
| `ADDR2` | varchar |  | Adres İkinci Satır * |
| `CITYCODE` | varchar |  | Şehir kodu * |
| `CITY` | varchar |  | Şehir * |
| `COUNTRYCODE` | varchar |  | Ülke Kodu * |
| `COUNTRY` | varchar |  | Ülke * |
| `DISTRICTCODE` | varchar |  | Semt Kodu * |
| `DISTRICT` | varchar |  | Semt Açıklaması * |
| `TOWNCODE` | varchar |  | İlçe kodu * |
| `TOWN` | varchar |  | İlçe açıklaması * |
| `EXITTOWN` | varchar |  | Çıkış ilçesi * |
| `EXITGATECODE` | varchar |  | Çıkış kapısı kodu * |
| `EXITGATE` | varchar |  | Çıkış kapısı * |
| `AGENCYCODE` | varchar |  | Aracı kurum kodu * |
| `AGENCY` | varchar |  | Aracı kurum * |
| `EXITCOUNTRYCODE` | varchar |  | Çıkış ülke kodu * |
| `EXITCOUNTRY` | varchar |  | Çıkış ülkesi * |
| `TRANSPORTTYP` | smallint |  | Taşıma türü * |
| `TRANSPORTTYPCODE` | varchar |  | Taşıma türü kodu * |
| `TRANSPORTTYPNAME` | varchar |  | Taşıma türü adı * |
| `EXITDATE` | datetime |  | Çıkış tarihi * |
| `EXITTIME` | int |  | Çıkış saati * |
| `FLIGHTNUMBER` | varchar |  | Uçuş numarası * |
| `GUIDE` | varchar |  | Rehber * |
| `TURETPRICE` | float |  | Turist iade tutarı * |
| `SENDEINVCUSTOM` | smallint |  | e-Faturayı gümrüğe gönder * |
| `EINVOICETYPSGK` | smallint |  | e-Fatura türü (SGK) * |
| `TAXPAYERCODE` | varchar |  | Mükellef kodu * |
| `TAXPAYERNAME` | varchar |  | Mükellef adı * |
| `DOCUMENTNOSGK` | varchar |  | SGK dosya/belge numarası * |
| `DRIVERNAME1` | varchar |  | Şoför adı 1 * |
| `DRIVERNAME2` | varchar |  | Şoför adı 2 * |
| `DRIVERNAME3` | varchar |  | Şoför adı 3 * |
| `DRIVERSURNAME1` | varchar |  | Şoför soyadı 1 * |
| `DRIVERSURNAME2` | varchar |  | Şoför soyadı 2 * |
| `DRIVERSURNAME3` | varchar |  | Şoför soyadı 3 * |
| `DRIVERTCKNO1` | varchar |  | Şoför T.C. kimlik no 1 * |
| `DRIVERTCKNO2` | varchar |  | Şoför T.C. kimlik no 2 * |
| `DRIVERTCKNO3` | varchar |  | Şoför T.C. kimlik no 3 * |
| `PLATENUM1` | varchar |  | Plaka 1 * |
| `PLATENUM2` | varchar |  | Plaka 2 * |
| `PLATENUM3` | varchar |  | Plaka 3 * |
| `CHASSISNUM1` | varchar |  | Dorse/şasi numarası 1 * |
| `CHASSISNUM2` | varchar |  | Dorse/şasi numarası 2 * |
| `CHASSISNUM3` | varchar |  | Dorse/şasi numarası 3 * |
| `RESPONSECODE` | smallint |  | Yanıt kodu * |
| `RESPONSESTATUS` | smallint |  | Yanıt durumu * |
| `STATUSDESC` | varchar |  | Durum açıklaması * |
| `RESPONSECODEDESP` | smallint |  | e-İrsaliye yanıt kodu * |
| `RESPONSESTATUSDESP` | smallint |  | e-İrsaliye yanıt durumu * |
| `STATUSDESCDESP` | varchar |  | e-İrsaliye durum açıklaması * |
| `ORDFCREF` | int |  | Sipariş fişi referansı * |
| `CHAINDELIVERY` | smallint |  | Zincirleme teslimat * |
| `SELLERCLIENTREF` | int |  | Satıcı cari hesap referansı * |
| `TAXNRTOPAY` | varchar |  | Vergi kimlik numarası * |
| `TELCODE` | varchar |  | Telefon alan kodu * |
| `TELNR` | varchar |  | Telefon numarası * |
| `ENRGPLATENUM` | varchar |  | Enerji/şarj araç plakası * |
| `ENRGCARID` | varchar |  | Enerji/şarj araç kimliği * |
| `CHRGBEGDATE` | datetime |  | Şarj başlangıç tarihi * |
| `CHRGBEGTIME` | int |  | Şarj başlangıç saati * |
| `CHRGENDDATE` | datetime |  | Şarj bitiş tarihi * |
| `CHRGENDTIME` | int |  | Şarj bitiş saati * |
| `ESURAPORID` | varchar |  | ESÜ rapor kimliği * |
| `ESURAPORIDDATE` | datetime |  | ESÜ rapor tarihi * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

**İndeksler:** `INVOICEREF`; `STFREF`; `ORDFCREF`


## LG_XXX_XX_EARCHIVEDET

e-Arşiv fatura detayları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INVOICEREF` | int |  | Fatura Referansı ‡ |
| `INSTALLMENTNUMBER` | varchar |  | Taksit sayısı * |
| `EARCHIVESTATUS` | smallint |  | e-Arşiv durumu ‡ |
| `SENDMOD` | smallint |  | Gönderim şekli * |
| `INTSALESADDR` | varchar |  | İnternet satış adresi * |
| `INTPAYMENTDESC` | varchar |  | İnternet satışı ödeme açıklaması * |
| `INTPAYMENTTYPE` | smallint |  | İnternet satışı ödeme türü * |
| `INTPAYMENTAGENT` | varchar |  | İnternet satışı ödeme aracısı * |
| `INTPAYMENTDATE` | datetime |  | İnternet satışı ödeme tarihi * |
| `OCKSERIALNUMBER` | varchar |  | ÖKC seri numarası * |
| `OCKZNUMBER` | varchar |  | ÖKC Z raporu numarası * |
| `OCKFICHENUMBER` | varchar |  | ÖKC fiş numarası * |
| `OCKFICHEDATE` | datetime |  | ÖKC fiş tarihi * |
| `STFREF` | int |  | Malzeme fişi referansı * |
| `ISCOMP` | smallint |  | Kurum mu * |
| `TAXNR` | varchar |  | Vergi numarası * |
| `TCKNO` | varchar |  | T.C. kimlik numarası * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SURNAME` | varchar |  | Soyadı * |
| `DEFINITION_` | varchar |  | Açıklama * |
| `ADDR1` | varchar |  | Adres İlk Satır * |
| `ADDR2` | varchar |  | Adres İkinci Satır * |
| `CITYCODE` | varchar |  | Şehir kodu * |
| `CITY` | varchar |  | Şehir * |
| `COUNTRYCODE` | varchar |  | Ülke Kodu * |
| `COUNTRY` | varchar |  | Ülke * |
| `POSTCODE` | varchar |  | Posta kodu * |
| `DISTRICTCODE` | varchar |  | Semt Kodu * |
| `DISTRICT` | varchar |  | Semt Açıklaması * |
| `TOWNCODE` | varchar |  | İlçe kodu * |
| `TOWN` | varchar |  | İlçe açıklaması * |
| `EMAILADDR` | varchar |  | E-Posta Adresi * |
| `ISPERCURR` | smallint |  | Şahıs firması * |
| `INSTEADOFDESP` | smallint |  | İrsaliye yerine geçer * |
| `TAXOFFICE` | varchar |  | Vergi dairesi * |
| `TELCODES1` | varchar |  | Telefon alan kodu 1 * |
| `TELCODES2` | varchar |  | Telefon alan kodu 2 * |
| `TELNRS1` | varchar |  | Telefon Numarası 1 * |
| `TELNRS2` | varchar |  | Telefon Numarası 2 * |
| `OLDEARCHIVESTATUS` | smallint |  | Önceki e-Arşiv durumu * |
| `DRIVERNAME1` | varchar |  | Şoför adı 1 * |
| `DRIVERNAME2` | varchar |  | Şoför adı 2 * |
| `DRIVERNAME3` | varchar |  | Şoför adı 3 * |
| `DRIVERSURNAME1` | varchar |  | Şoför soyadı 1 * |
| `DRIVERSURNAME2` | varchar |  | Şoför soyadı 2 * |
| `DRIVERSURNAME3` | varchar |  | Şoför soyadı 3 * |
| `DRIVERTCKNO1` | varchar |  | Şoför T.C. kimlik no 1 * |
| `DRIVERTCKNO2` | varchar |  | Şoför T.C. kimlik no 2 * |
| `DRIVERTCKNO3` | varchar |  | Şoför T.C. kimlik no 3 * |
| `PLATENUM1` | varchar |  | Plaka 1 * |
| `PLATENUM2` | varchar |  | Plaka 2 * |
| `PLATENUM3` | varchar |  | Plaka 3 * |
| `CHASSISNUM1` | varchar |  | Dorse/şasi numarası 1 * |
| `CHASSISNUM2` | varchar |  | Dorse/şasi numarası 2 * |
| `CHASSISNUM3` | varchar |  | Dorse/şasi numarası 3 * |
| `RESPONSECODE` | smallint |  | Yanıt kodu * |
| `RESPONSESTATUS` | smallint |  | Yanıt durumu * |
| `STATUSDESC` | varchar |  | Durum açıklaması * |
| `ORDFCREF` | int |  | Sipariş fişi referansı * |
| `CHAINDELIVERY` | smallint |  | Zincirleme teslimat * |
| `SELLERCLIENTREF` | int |  | Satıcı cari hesap referansı * |
| `RESPONSECODEDESP` | smallint |  | e-İrsaliye yanıt kodu * |
| `RESPONSESTATUSDESP` | smallint |  | e-İrsaliye yanıt durumu * |
| `STATUSDESCDESP` | varchar |  | e-İrsaliye durum açıklaması * |
| `ENRGPLATENUM` | varchar |  | Enerji/şarj araç plakası * |
| `ENRGCARID` | varchar |  | Enerji/şarj araç kimliği * |
| `CHRGBEGDATE` | datetime |  | Şarj başlangıç tarihi * |
| `CHRGBEGTIME` | int |  | Şarj başlangıç saati * |
| `CHRGENDDATE` | datetime |  | Şarj bitiş tarihi * |
| `CHRGENDTIME` | int |  | Şarj bitiş saati * |
| `ESURAPORID` | varchar |  | ESÜ rapor kimliği * |
| `ESURAPORIDDATE` | datetime |  | ESÜ rapor tarihi * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

**İndeksler:** `INVOICEREF`; `STFREF`; `ORDFCREF`


## LG_XXX_XX_EPRODUCERRECDET

e-Müstahsil makbuzu detayları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INVOICEREF` | int |  | Fatura Referansı * |
| `EPRODRSTATUS` | smallint |  | e-Müstahsil makbuzu durumu * |
| `SENDMOD` | smallint |  | Gönderim şekli * |
| `STFREF` | int |  | Malzeme fişi referansı * |
| `TAXNR` | varchar |  | Vergi numarası * |
| `TCKNO` | varchar |  | T.C. kimlik numarası * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SURNAME` | varchar |  | Soyadı * |
| `DEFINITION_` | varchar |  | Açıklama * |
| `ADDR1` | varchar |  | Adres İlk Satır * |
| `ADDR2` | varchar |  | Adres İkinci Satır * |
| `CITYCODE` | varchar |  | Şehir kodu * |
| `CITY` | varchar |  | Şehir * |
| `COUNTRYCODE` | varchar |  | Ülke Kodu * |
| `COUNTRY` | varchar |  | Ülke * |
| `POSTCODE` | varchar |  | Posta kodu * |
| `DISTRICTCODE` | varchar |  | Semt Kodu * |
| `DISTRICT` | varchar |  | Semt Açıklaması * |
| `TOWNCODE` | varchar |  | İlçe kodu * |
| `TOWN` | varchar |  | İlçe açıklaması * |
| `EMAILADDR` | varchar |  | E-Posta Adresi * |
| `ISCOMP` | smallint |  | Kurum mu * |
| `DELIVERYDATE` | datetime |  | Teslim tarihi * |
| `RESPONSECODE` | smallint |  | Yanıt kodu * |
| `RESPONSESTATUS` | smallint |  | Yanıt durumu * |
| `STATUSDESC` | varchar |  | Durum açıklaması * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

**İndeksler:** `INVOICEREF`; `STFREF`


## LG_XXX_XX_ETRADESMANINVDET

e-Serbest meslek/esnaf belgesi detayları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHEREF` | int |  | Fiş referansı * |
| `ETRADSTATUS` | smallint |  | e-Belge durumu * |
| `GRPCODE` | smallint |  | Grup Kodu * |
| `SENDMOD` | smallint |  | Gönderim şekli * |
| `TAXNR` | varchar |  | Vergi numarası * |
| `TCKNO` | varchar |  | T.C. kimlik numarası * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SURNAME` | varchar |  | Soyadı * |
| `DEFINITION_` | varchar |  | Açıklama * |
| `ADDR1` | varchar |  | Adres İlk Satır * |
| `ADDR2` | varchar |  | Adres İkinci Satır * |
| `CITYCODE` | varchar |  | Şehir kodu * |
| `CITY` | varchar |  | Şehir * |
| `COUNTRYCODE` | varchar |  | Ülke Kodu * |
| `COUNTRY` | varchar |  | Ülke * |
| `POSTCODE` | varchar |  | Posta kodu * |
| `DISTRICTCODE` | varchar |  | Semt Kodu * |
| `DISTRICT` | varchar |  | Semt Açıklaması * |
| `TOWNCODE` | varchar |  | İlçe kodu * |
| `TOWN` | varchar |  | İlçe açıklaması * |
| `EMAILADDR` | varchar |  | E-Posta Adresi * |
| `ISCOMP` | smallint |  | Kurum mu * |
| `RESPONSECODE` | smallint |  | Yanıt kodu * |
| `RESPONSESTATUS` | smallint |  | Yanıt durumu * |
| `STATUSDESC` | varchar |  | Durum açıklaması * |

**İndeksler:** `FICHEREF`


## LG_XXX_XX_RESPONSEHISTORY

e-Belge yanıt geçmişi *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DOCTYPE` | smallint |  | Belge türü * |
| `DOCREF` | int |  | Belge referansı * |
| `DATE_` | datetime |  | Tarih * |
| `TIME_` | int |  | Zaman * |
| `ESTATUS` | smallint |  | e-Belge durumu * |
| `RESPONSECODE` | smallint |  | Yanıt kodu * |
| `RESPONSESTATUS` | smallint |  | Yanıt durumu * |
| `RESPONSEDESC` | varchar |  | Yanıt açıklaması * |

**İndeksler:** `DOCTYPE` + `DOCREF`


## LG_XXX_EBOOKINFO

e-Defter dönem bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TYP` | smallint |  | Tür * |
| `CONTROLNO` | varchar |  | Kontrol numarası * |
| `DATEOFCREATE` | datetime |  | Oluşturulma tarihi * |
| `PERMONTH` | smallint |  | Dönem ayı * |
| `PERYEAR` | smallint |  | Dönem yılı * |
| `FTELNRTYPE` | smallint |  | Firma telefon türü * |
| `FTELCODE` | varchar |  | Firma telefon alan kodu * |
| `FTELNR` | varchar |  | Firma telefon numarası * |
| `REPORTSTARTDATE` | datetime |  | Rapor başlangıç tarihi * |
| `REPORTENDDATE` | datetime |  | Rapor bitiş tarihi * |
| `SMMTELNRTYPE` | smallint |  | SMM telefon türü * |
| `SMMTELCODE` | varchar |  | SMM telefon alan kodu * |
| `SMMTELNR` | varchar |  | SMM telefon numarası * |
| `BOOKSTATUS` | smallint |  | Defter durumu * |
| `GENEXP1` | varchar |  | Genel açıklama 1 * |
| `GENEXP2` | varchar |  | Genel açıklama 2 * |
| `GENEXP3` | varchar |  | Genel açıklama 3 * |
| `GENEXP4` | varchar |  | Genel açıklama 4 * |
| `GENEXP5` | varchar |  | Genel açıklama 5 * |
| `GENEXP6` | varchar |  | Genel açıklama 6 * |
| `FILESIZE` | int |  | Dosya boyutu * |
| `CONTROLNOBEG` | varchar |  | Başlangıç kontrol numarası * |
| `FILECOUNT` | smallint |  | Dosya sayısı * |
| `BRANCH` | smallint |  | İşyeri * |
| `WITHTIMESTAMP` | smallint |  | Zaman damgalı * |
| `TIMESTAMPDATE` | datetime |  | Zaman damgası tarihi * |
| `TIMESTAMPTIME` | int |  | Zaman damgası saati * |
| `WITHGROUP` | smallint |  | Gruplu * |
| `TAXNR` | varchar |  | Vergi numarası * |
| `GROUPNO` | smallint |  | Grup numarası * |
| `PARTLYSENT` | smallint |  | Parçalı gönderildi * |
| `SENDSTATUSSTR` | varchar |  | Gönderim durumu metni * |
| `BJOURNALNO` | int |  | Başlangıç yevmiye numarası * |
| `EJOURNALNO` | int |  | Bitiş yevmiye numarası * |
| `BGLOBLINENO` | int |  | Başlangıç müteselsil satır no * |
| `EGLOBLINENO` | int |  | Bitiş müteselsil satır no * |
| `TOTALDEBIT` | float |  | Toplam borç * |
| `TOTALCREDIT` | float |  | Toplam alacak * |
| `CURRTYPE` | smallint |  | Döviz Türü * |
| `ORJREPSTARTDATE` | datetime |  | Orijinal rapor başlangıç tarihi * |
| `SENDINGCNT` | smallint |  | Gönderim sayısı * |
| `BACKUPSTATUS` | smallint |  | Yedekleme durumu * |
| `ACCVALUES1` … `ACCVALUES10` | float |  | Hesap değeri * (10 alan) * |
| `JOURNALCOUNT` | int |  | Yevmiye sayısı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`


## LG_XXX_EBOOKPARAMS

e-Defter parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LINENR` | smallint |  | Satır numarası * |
| `MODULENR` | smallint |  | Modül numarası * |
| `TRANSTYPE1` … `TRANSTYPE40` | smallint |  | Hareket türü * (40 alan) * |
| `EINVTYPE1` | smallint |  | e-Fatura türü 1 * |
| `EINVTYPE2` | smallint |  | e-Fatura türü 2 * |
| `EINVTYPE3` | smallint |  | e-Fatura türü 3 * |
| `EINVTYPE4` | smallint |  | e-Fatura türü 4 * |
| `DOCNOFOREBOOK` | smallint |  | e-Defter belge numarası * |
| `DOCDATEFOREBOOK` | smallint |  | e-Defter belge tarihi * |
| `DOCEXP` | varchar |  | Belge açıklaması * |
| `PAYMTHD` | varchar |  | Ödeme yöntemi * |


## LG_XXX_XX_EBOOKDETAILDOC

e-Defter belge detayları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `EMFICHEREF` | int |  | Muhasebe fişi referansı † |
| `DOCUMENTTYPE` | smallint |  | Belge türü * |
| `EXPLAIN` | varchar |  | Açıklama * |
| `DOCUMENTNR` | varchar |  | Belge numarası * |
| `DOCUMENTDATE` | datetime |  | Belge tarihi * |
| `PAYTYPE` | varchar |  | Ödeme türü * |
| `UNDOCUMENTED` | smallint |  | Belgesiz * |
| `NOPAYMENT` | smallint |  | Ödemesiz * |
| `EMFLINEREF` | int |  | Muhasebe satırı referansı † |
| `MODULENR` | smallint |  | Modül numarası * |
| `SOURCEFREF` | int |  | Tanımlanmış modülde fiş referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |

**İndeksler:** `EMFICHEREF`; `EMFLINEREF`; `MODULENR` + `SOURCEFREF`; `EMFICHEREF` + `EMFLINEREF` + `MODULENR` + `SOURCEFREF`; `LOGICALREF` + `EMFICHEREF` + `DOCUMENTTYPE` + `EXPLAIN` + `DOCUMENTNR` + `DOCUMENTDATE` + `PAYTYPE` + `NOPAYMENT` + `UNDOCUMENTED` + `SOURCEFREF` + `MODULENR` + `EMFLINEREF`


## LG_XXX_XX_GIBACCFICHE

GİB defter beyan fişleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHENO` | varchar |  | Fiş Numarası * |
| `DATE_` | datetime |  | Tarih * |
| `DOCDATE` | datetime |  | Belge tarihi * |
| `SPECODE` | varchar |  | Özel Kod * |
| `DOCODE` | varchar |  | Belge Numarası * |
| `TRCODE` | smallint |  | Hareket türü * |
| `VATTOTAL` | float |  | KDV toplamı * |
| `GROSSTOTAL` | float |  | Toplam * |
| `NETTOTAL` | float |  | Net Toplam * |
| `GENEXP` | varchar |  | Genel açıklama * |
| `TOTALACTIVE` | float |  | Toplam aktif * |
| `TOTALPASSIVE` | float |  | Kullanım dışı toplamı * |
| `GIBDOCTYPREF` | int |  | GİB belge türü referansı * |
| `GIBDOCSERIALNO` | varchar |  | GİB belge seri numarası * |
| `GIBDOCROWNO` | varchar |  | GİB belge sıra numarası * |
| `GIBCLCARDTYPE` | smallint |  | GİB cari hesap türü * |
| `GIBCLCARDREF` | int |  | GİB cari hesap referansı * |
| `GIBCLCARDNAME` | varchar |  | GİB cari hesap adı * |
| `GIBCLCARDSURNAME` | varchar |  | GİB cari hesap soyadı * |
| `GIBCREDITCARDTOTAL` | float |  | GİB kredi kartı tutarı * |
| `GIBCOUNTRYREF` | int |  | GİB ülke referansı * |
| `GIBID` | varchar |  | GİB kimliği * |
| `GIBSTATUS` | smallint |  | GİB durumu * |
| `SOURCEFICHEREF` | int |  | Kaynak fiş referansı * |
| `SOURCEFICHETYPE` | smallint |  | Kaynak fiş türü * |
| `PERIODICITYDOCREF` | int |  | Dönemsellik belgesi referansı * |


## LG_XXX_XX_GIBACCFICHELN

GİB defter beyan fişi satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHEREF` | int |  | Fiş referansı * |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `VATACCREF` | int |  | KDV muhasebe hesabı referansı * |
| `TRCODE` | smallint |  | Hareket türü * |
| `VATINCLUDE` | smallint |  | KDV dahil * |
| `LINENR` | smallint |  | Satır numarası * |
| `SIGN` | smallint |  | Borç/Alacak İşareti * |
| `TOTAL` | float |  | Toplam * |
| `LINENET` | float |  | Net Satır Toplamı * |
| `VATRATE` | float |  | KDV oranı * |
| `VATTOTAL` | float |  | KDV toplamı * |
| `LINEEXP` | varchar |  | Satır Açıklaması * |
| `VATCALCDIFF` | float |  | Alım faturasında KDV farkı * |
| `GIBLINETYPREF` | int |  | GİB satır türü referansı * |
| `GIBRECTYPREF` | int |  | GİB kayıt türü referansı * |
| `GIBSUBRECTYPREF` | int |  | GİB kayıt alt türü referansı * |
| `GIBINCMTAXREF` | int |  | GİB gelir vergisi stopajı referansı * |
| `GIBINCMTAXRATE` | float |  | GİB gelir vergisi stopaj oranı * |
| `GIBINCMTAXTOTAL` | float |  | GİB gelir vergisi stopaj tutarı * |
| `GIBEXPSALESREF` | int |  | GİB ihracat/istisnalı satış türü referansı * |
| `GIBPARTDEDUCTREF` | int |  | GİB kısmi tevkifat türü referansı * |
| `GIBPARTDEDUCTRATE` | float |  | GİB kısmi tevkifat oranı * |
| `GIBPARTDEDUCTTOTAL` | float |  | GİB kısmi tevkifat tutarı * |
| `GIBOTHEROPRREF` | int |  | GİB diğer işlem türü referansı * |
| `GIBPARTEXCEPTREF` | int |  | GİB kısmi istisna türü referansı * |
| `GIBFULLEXCEPTREF` | int |  | GİB tam istisna türü referansı * |
| `NOVAT` | smallint |  | KDV'siz * |
| `GIBPAYMENTTYPREF` | int |  | GİB ödeme türü referansı * |
| `GIBCUSTVATMATRAH` | float |  | GİB özel KDV matrahı * |
| `GIBCUSTSTOCKTOTAL` | float |  | GİB özel matrah mal bedeli * |
| `GIBCUSTEXTPAYMENT` | float |  | GİB özel matrah ek ödeme * |
| `GIBID` | varchar |  | GİB kimliği * |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı * |
| `GIBFAREGEXPTYPREF` | int |  | GİB sabit kıymet gider türü referansı * |
| `GIBCOSTID` | varchar |  | GİB maliyet kimliği * |
| `GIBSALESQUANTITY` | float |  | GİB satış miktarı * |
| `GIBFAREGSALESREF` | int |  | GİB sabit kıymet satışı referansı * |
| `PERIODICITY` | smallint |  | Dönemsellik * |
| `PARENTPERCTYGIBID` | varchar |  | Üst dönemsellik kaydının GİB kimliği * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](14-sabit-kiymet.md#lg_xxx_faregist) | * |


## LG_XXX_XX_EINVOICELOG

e-Fatura eşleştirme kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INVFCNO` | varchar |  | Fatura numarası * |
| `INVFCDATE` | datetime |  | Fatura tarihi * |
| `STFCNO` | varchar |  | İrsaliye numarası * |
| `STFCDATE` | datetime |  | İrsaliye tarihi * |
| `STFCNOIN` | varchar |  | Gelen irsaliye numarası * |
| `STFCREF` | int |  | Malzeme Fişleri Referansı * |
| `ITEMCODE` | varchar |  | Malzeme kodu * |
| `UOMCODE` | varchar |  | Birim kodu * |
| `AMOUNT` | float |  | Miktar/tutar * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı * |
| `UOMREF` | int |  | Birim referansı * |
| `ERRORTYP` | smallint |  | Hata türü * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |

**İndeksler:** `INVFCNO`; `ITEMCODE`


## LG_XXX_XX_LDXRECDELREQ

LDX kayıt silme istekleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DOCTYPE` | smallint |  | Belge türü * |
| `DOCREF` | int |  | Belge referansı * |
| `DOCTRCODE` | smallint |  | Belge hareket türü * |
| `DOCNUMBER` | varchar |  | Belge numarası * |
| `DOCDATE` | datetime |  | Belge tarihi * |
| `DOCAUXCODE` | varchar |  | Belge özel kodu * |
| `DOCDESC` | varchar |  | Belge açıklaması * |
| `ARPLID` | varchar |  | Cari hesap kimliği * |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı * |
| `PARAM1` | int |  | Parametre 1 * |
| `PARAM2` | varchar |  | Parametre 2 * |
| `PARAM3` | int |  | Parametre 3 * |
| `PARAM4` | varchar |  | Parametre 4 * |


## LG_XXX_XX_SPECTEMPLATES

Özel e-belge tasarım şablonları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `HEADERREF` | int |  | Başlık referansı * |
| `DOCTYPE` | smallint |  | Belge türü * |
| `EDOCTYPE` | smallint |  | e-Belge türü * |
| `SPECCODE` | varchar |  | Özel Kod * |
| `TEMPLATENAME` | varchar |  | Şablon adı * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `HEADERREF` + `DOCTYPE` + `EDOCTYPE` + `SPECCODE`


## L_DRIVERS

Şoförler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TCNO` | varchar |  | T.C. kimlik numarası * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SURNAME` | varchar |  | Soyadı * |
| `PLATENUM` | varchar |  | Plaka * |
| `CHASSISNUM` | varchar |  | Dorse/şasi numarası * |

**İndeksler:** `NAME`


## L_GIBDOCTYPE

GİB belge türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBCODE` | varchar |  | GİB kodu * |
| `GIBDEF` | varchar |  | GİB açıklaması * |
| `SIMPLEMETHOD` | smallint |  | Basit usul için geçerli * |
| `IDACCOUNT` | smallint |  | İşletme hesabı için geçerli * |
| `SELFEMP` | smallint |  | Serbest meslek için geçerli * |
| `FCTYPE` | smallint |  | Fiş türü * |
| `SERIALREQUIRED` | smallint |  | Seri zorunlu * |


## L_GIBLINETYPE

GİB satır türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBCODE` | varchar |  | GİB kodu * |
| `GIBDEF` | varchar |  | GİB açıklaması * |
| `FCTYPE` | smallint |  | Fiş türü * |


## L_GIBRECTYPE

GİB kayıt türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBCODE` | varchar |  | GİB kodu * |
| `GIBDEF` | varchar |  | GİB açıklaması * |
| `FCTYPE` | smallint |  | Fiş türü * |
| `SUBRECUSETYPE` | smallint |  | Alt kayıt türü kullanımı * |
| `CONSTSUBRECTYPREF` | int |  | Sabit alt kayıt türü referansı * |


## L_GIBSUBRECTYPE

GİB kayıt alt türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBCODE` | varchar |  | GİB kodu * |
| `GIBDEF` | varchar |  | GİB açıklaması * |
| `FCTYPE` | smallint |  | Fiş türü * |
| `RECGIBCODE` | varchar |  | Kayıt türünün GİB kodu * |
| `GIBID` | varchar |  | GİB kimliği * |
| `GIBCLIENTID` | varchar |  | GİB istemci kimliği * |
| `GIBRECTYPREF` | int |  | GİB kayıt türü referansı * |
| `GIBUPDATE` | smallint |  | GİB güncelleme bilgisi * |


## L_GIBDOCLINETYPEREL

GİB belge ve satır türü eşleşmeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBBOOKTYPE` | smallint |  | GİB defter türü * |
| `GIBDOCTYPREF` | int |  | GİB belge türü referansı * |
| `GIBLINETYPREF` | int |  | GİB satır türü referansı * |


## L_GIBLINERECTYPEREL

GİB satır ve kayıt türü eşleşmeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBDOCLINETYPREF` | int |  | GİB belge/satır türü referansı * |
| `GIBRECTYPREF` | int |  | GİB kayıt türü referansı * |


## L_GIBLNSBRCTYPREL

GİB satır ve kayıt alt türü eşleşmeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBLINERECTYPRELREF` | int |  | GİB satır/kayıt türü eşleşmesi referansı * |
| `GIBSUBRECTYPREF` | int |  | GİB kayıt alt türü referansı * |


## L_GIBFAREGTYPE

GİB sabit kıymet türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBCODE` | varchar |  | GİB kodu * |
| `NOTIFNO` | varchar |  | Tebliğ numarası * |
| `ITEMNO` | varchar |  | Madde numarası * |
| `GIBDEF` | varchar |  | GİB açıklaması * |
| `RATE` | float |  | Oran * |
| `YEAR_` | smallint |  | Yıl * |


## L_GIBOTHERPARAMS

GİB diğer parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBCODE` | varchar |  | GİB kodu * |
| `GIBDEF` | varchar |  | GİB açıklaması * |
| `FCTYPE` | smallint |  | Fiş türü * |
| `RATE` | float |  | Oran * |


## L_GIBMMPARAM

GİB entegrasyon anahtarları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `GIBMMAPIKEY` | varchar |  | GİB API anahtarı * |
| `GIBMMAPISECRET` | varchar |  | GİB API gizli anahtarı * |
