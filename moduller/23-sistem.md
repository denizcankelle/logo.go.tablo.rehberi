# Sistem ve Yönetim Modülü

[← Ana sayfa](../README.md) · 56 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`L_CAPIFIRM`](#l_capifirm) | Firmalar | 232 |
| [`L_CAPIPERIOD`](#l_capiperiod) | Mali dönemler | 12 |
| [`L_CAPIDIV`](#l_capidiv) | İşyerleri | 122 |
| [`L_CAPIDEPT`](#l_capidept) | Bölümler ‡ | 9 |
| [`L_CAPIFACTORY`](#l_capifactory) | Fabrikalar ‡ | 9 |
| [`L_CAPIWHOUSE`](#l_capiwhouse) | Ambarlar | 34 |
| [`L_CAPIUSER`](#l_capiuser) | Kullanıcılar | 175 |
| [`L_CAPIGROUP`](#l_capigroup) | Kullanıcı grupları * | 4 |
| [`L_CAPIROLE`](#l_capirole) | Kullanıcı rolleri * | 4 |
| [`L_CAPIRIGHT`](#l_capiright) | Kullanıcı/grup yetkileri * | 6 |
| [`L_FIRMPARAMS`](#l_firmparams) | Firma parametreleri * | 6 |
| [`LG_XXX_XX_TRANSAC`](#lg_xxx_xx_transac) | Dönem onay bilgileri ‡ | 26 |
| [`L_GOUSERS`](#l_gousers) | Programa bağlı aktif kullanıcılar ‡ | 9 |
| [`L_NET`](#l_net) | Ağ kilit bilgileri ‡ | 3 |
| [`L_CAPIDRIGHT`](#l_capidright) | Veri erişim yetkileri * | 6 |
| [`L_CAPIROLEOBJ`](#l_capiroleobj) | Rollere bağlı nesneler * | 6 |
| [`L_CAPIROLETASK`](#l_capiroletask) | Rollere bağlı görevler * | 3 |
| [`L_CAPITERMINAL`](#l_capiterminal) | Terminaller * | 22 |
| [`L_CAPISITE`](#l_capisite) | Veri merkezi (site) ve lisans bilgileri * | 7 |
| [`L_CAPIVERS`](#l_capivers) | Veritabanı sürümleri * | 6 |
| [`L_CAPIDEF`](#l_capidef) | Sistem tanım kayıtları (iç kullanım) ‡ | 5 |
| [`L_CAPIDMCONN`](#l_capidmconn) | Doküman yönetimi bağlantıları * | 12 |
| [`L_CAPIWEBCONN`](#l_capiwebconn) | Web bağlantıları * | 4 |
| [`L_WEBPAGE`](#l_webpage) | Web sayfası ayarları * | 27 |
| [`LG_XXX_APPPARAM`](#lg_xxx_appparam) | Kullanıcı arayüz parametreleri * | 18 |
| [`LG_XXX_GENMODP`](#lg_xxx_genmodp) | Genel modül parametreleri * | 7 |
| [`LG_NTLCK`](#lg_ntlck) | Kayıt kilitleri * | 5 |
| [`LG_NET_XXX`](#lg_net_xxx) | Firma bazında ağ kilit bilgileri * | 3 |
| [`L_LOG`](#l_log) | Sistem logları * | 8 |
| [`L_USERSDEF`](#l_usersdef) | Kullanıcı öndeğerleri * | 8 |
| [`L_MESSAGES`](#l_messages) | Kullanıcı mesajları * | 19 |
| [`L_MESSAGEATT`](#l_messageatt) | Mesaj ekleri * | 6 |
| [`L_SMS`](#l_sms) | SMS görevleri * | 33 |
| [`L_SMSUSER`](#l_smsuser) | SMS kullanıcıları * | 6 |
| [`LG_XXX_MBLINFOUSER`](#lg_xxx_mblinfouser) | Mobil bilgilendirme kullanıcıları * | 10 |
| [`LG_XXX_MBLINFOGROUP`](#lg_xxx_mblinfogroup) | Mobil bilgilendirme grupları * | 7 |
| [`LG_XXX_MBLINFUSRGRPLN`](#lg_xxx_mblinfusrgrpln) | Mobil bilgilendirme kullanıcı/grup bağlantıları * | 5 |
| [`L_CAPIUNIT`](#l_capiunit) | Birimler (organizasyon) * | 9 |
| [`L_CAPIDO`](#l_capido) | Sistem dokümanları * | 6 |
| [`L_CAPIDOC`](#l_capidoc) | Sistem dokümanları (ek) * | 6 |
| [`L_CAPIEXTINFO`](#l_capiextinfo) | Firma dış sistem kullanıcı bilgileri * | 10 |
| [`L_CAPIPROG`](#l_capiprog) | Kurulu programlar * | 16 |
| [`L_CAPISIGN`](#l_capisign) | Sistem imza ve sürüm bilgileri * | 39 |
| [`L_CAPIUPDATE`](#l_capiupdate) | Güncelleme zamanı * | 7 |
| [`L_CDBTMP`](#l_cdbtmp) | Geçici sistem kayıtları (iç kullanım) ‡ | 6 |
| [`L_USERWINPREF`](#l_userwinpref) | Kullanıcı pencere tercihleri * | 4 |
| [`L_USERCOM`](#l_usercom) | Kullanıcılar arası iletişim istekleri * | 9 |
| [`L_USERBLOBTABLE`](#l_userblobtable) | Kullanıcıya ait ikili veriler * | 4 |
| [`L_BRWSSTAT`](#l_brwsstat) | Liste ekranı durumları * | 8 |
| [`L_STATUSINFO`](#l_statusinfo) | Durum bilgileri * | 6 |
| [`L_ADLOGS`](#l_adlogs) | Active Directory logları * | 6 |
| [`L_LNGEXCLS`](#l_lngexcls) | Dil karşılığı kayıtları * | 9 |
| [`L_ORGDEFS`](#l_orgdefs) | Organizasyon şeması tanımları * | 7 |
| [`L_ORGDOC`](#l_orgdoc) | Organizasyon dokümanları * | 6 |
| [`L_POSDEFS`](#l_posdefs) | Organizasyon şeması pozisyonları * | 11 |
| [`LG_XXX_LNOPASGN`](#lg_xxx_lnopasgn) | Reçete satırı ve operasyon eşleşmeleri ‡ | 12 |

## L_CAPIFIRM

Firmalar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NR` | smallint |  | Numara † |
| `NAME` | varchar |  | Ad/açıklama |
| `TITLE` | varchar |  | Unvan/başlık |
| `STREET` | varchar |  | Cadde * |
| `ROAD` | varchar |  | Sokak * |
| `DOORNR` | varchar |  | Kapı numarası * |
| `DISTRICT` | varchar |  | Semt Açıklaması * |
| `CITY` | varchar |  | Şehir * |
| `COUNTRY` | varchar |  | Ülke * |
| `ZIPCODE` | varchar |  | Posta kodu * |
| `PHONE1` | varchar |  | Telefon 1 * |
| `PHONE2` | varchar |  | Telefon 2 * |
| `FAX` | varchar |  | Faks * |
| `TAXOFF` | varchar |  | Vergi dairesi * |
| `TAXNR` | varchar |  | Vergi numarası * |
| `SECURNR` | varchar |  | Sosyal güvenlik numarası * |
| `DIRECT` | varchar |  | Klasör yolu * |
| `CPANAME` | varchar |  | Mali müşavir adı * |
| `CPASTREET` | varchar |  | Mali müşavir cadde * |
| `CPAROAD` | varchar |  | Mali müşavir sokak * |
| `CPADOORNR` | varchar |  | Mali müşavir kapı numarası * |
| `CPADISTRICT` | varchar |  | Mali müşavir semt * |
| `CPACITY` | varchar |  | Mali müşavir şehir * |
| `CPAPHONE` | varchar |  | Mali müşavir telefon * |
| `CPATAXOFF` | varchar |  | Mali müşavir vergi dairesi * |
| `CPATAXNR` | varchar |  | Mali müşavir vergi numarası * |
| `CPACHAMBNR` | varchar |  | Mali müşavir oda sicil numarası * |
| `BEGMON` | smallint |  | Başlangıç ayı * |
| `BEGDAY` | smallint |  | Başlangıç günü * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `PERNR` | smallint |  | Dönem numarası * |
| `COUNTOFLEG` | smallint |  | Yasal kayıt sayısı * |
| `CTABLE` | varchar |  | Tablo adı * |
| `WORKDAYFLGS1` … `WORKDAYFLGS7` | smallint |  | Çalışma günü işareti * (7 alan) * |
| `LOCALCTYP` | smallint |  | Yerel para birimi ‡ |
| `FIRMREPCURR` | smallint |  | Firma raporlama dövizi * |
| `SEPEXCHTABLE` | smallint |  | Ayrı döviz kuru tablosu kullan * |
| `VATROUNDMTD` | smallint |  | KDV yuvarlama yöntemi * |
| `FIRMEUVATNUMBER` | varchar |  | AB KDV numarası * |
| `MAJVERSNR` | smallint |  | Ana sürüm numarası * |
| `MINVERSNR` | smallint |  | Alt sürüm numarası * |
| `RELVERSNR` | smallint |  | Yayın sürüm numarası * |
| `ORGCHART` | int |  | Organizasyon şeması referansı * |
| `LOCALCALDR` | smallint |  | Yerel takvim * |
| `FIRMLANG` | smallint |  | Firma dili * |
| `TAXOFFCODE` | varchar |  | Vergi dairesi kodu * |
| `CNTRYCODE` | varchar |  | Ülke Kodu * |
| `LONGPERIODS` | smallint |  | Uzun dönem kullan * |
| `LOGOID` | varchar |  | Logo ID * |
| `EMAILADDR` | varchar |  | E-Posta Adresi * |
| `WEBADDR` | varchar |  | WEB adresi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `TRADEREGISNO` | varchar |  | Ticaret sicil numarası * |
| `EMPLOYERNAME` | varchar |  | İşveren adı * |
| `EMPLOYERSURNAME` | varchar |  | İşveren soyadı * |
| `EMPLOYERIDTCNO` | varchar |  | İşveren T.C. kimlik no * |
| `EMPLOYEREMAIL` | varchar |  | İşveren e-postası * |
| `FIRMYTLSTATUS` | smallint |  | Firma YTL dönüşüm durumu * |
| `YTLSOURCEFIRM` | smallint |  | YTL dönüşümü kaynak firması * |
| `ZUSATZNO` | varchar |  | Vergi ek numarası (Almanya) * |
| `TAXOFFSTATECD` | varchar |  | Vergi dairesi eyalet/il kodu * |
| `TAXOFFSTATENM` | varchar |  | Vergi dairesi eyalet/il adı * |
| `STATECODE` | varchar |  | Eyalet Kodu * |
| `STATENAME` | varchar |  | Eyalet İsmi * |
| `CPAOCCUPATION` | varchar |  | Mali müşavir mesleği * |
| `CPAEXTENSION` | varchar |  | Mali müşavir dahili numara * |
| `CPAEMAIL` | varchar |  | Mali müşavir e-posta * |
| `CPASURNAME` | varchar |  | Mali müşavir soyadı * |
| `CPAIDTCNO` | varchar |  | Mali müşavir T.C. kimlik no * |
| `ACCOFFICECODE` | varchar |  | Muhasebe birimi kodu * |
| `ADVANCEDPRODUCT` | smallint |  | Gelişmiş ürün * |
| `BAGKURNR` | varchar |  | Bağ-Kur numarası * |
| `USERNAME` | varchar |  | Kullanıcı adı * |
| `DBNAME` | varchar |  | Veritabanı adı * |
| `PASSWORD` | varchar |  | Parola * |
| `ACTAREA` | smallint |  | Faaliyet alanı * |
| `SECTOR` | smallint |  | Sektör * |
| `SRCCRITERIA` | varchar |  | Arama ölçütü * |
| `CONSCODEREF` | int |  | Konsolosluk kodu referansı * |
| `TCELLAPPID` | varchar |  | Turkcell uygulama kimliği * |
| `TCELLAPPPW` | varchar |  | Turkcell uygulama parolası * |
| `DNCNSTLEN` | smallint |  | Sabit belge numarası uzunluğu * |
| `USESERVERDATE` | smallint |  | Sunucu tarihini kullan * |
| `USECHANGELOG` | smallint |  | Değişiklik logu kullan * |
| `MOBUSERNAME` | varchar |  | Mobil kullanıcı adı * |
| `MOBPASSWORD` | varchar |  | Mobil parola * |
| `MOBFIRMALIAS` | varchar |  | Mobil firma kısa adı * |
| `ACCEPTEINV` | smallint |  | e-Fatura mükellefi * |
| `EINVOICEID` | varchar |  | e-Fatura seri kodu * |
| `PROFILEID` | varchar |  | e-Belge senaryosu (profil) * |
| `USECOMMONPARAM` | smallint |  | Ortak parametre kullan * |
| `PASSIVE` | smallint |  | Kullanım dışı * |
| `USERCODE` | varchar |  | Kullanıcı kodu * |
| `PAROLE` | varchar |  | Parola * |
| `PASSWORDTAXDECL` | varchar |  | Beyanname şifresi * |
| `FIRMEMAILADDR` | varchar |  | Firma e-posta adresi * |
| `FIRMTYPE` | smallint |  | Firma türü * |
| `NACECODE` | varchar |  | NACE kodu * |
| `CPACOUNTRY` | varchar |  | Mali müşavir ülke * |
| `CPAZIPCODE` | varchar |  | Mali müşavir posta kodu * |
| `CPAFAXNR` | varchar |  | Mali müşavir faks * |
| `CPACNTRYCODE` | varchar |  | Mali müşavir ülke kodu * |
| `USEEBOOK` | smallint |  | e-Defter kullanıyor * |
| `CONTRACTDESC` | varchar |  | Sözleşme açıklaması * |
| `CONTRACTTYPE` | varchar |  | Sözleşme türü * |
| `CONTRACTDATE` | datetime |  | Sözleşme tarihi * |
| `CONTRACTNUMBER` | varchar |  | Sözleşme numarası * |
| `HASHVERS` | varchar |  | Özet (hash) sürümü * |
| `TIMESTAMPUSER` | varchar |  | Zaman damgası kullanıcısı * |
| `TIMESTAMPPASS` | varchar |  | Zaman damgası parolası * |
| `TIMESTAMPSERVER` | varchar |  | Zaman damgası sunucusu * |
| `USEPROXY` | smallint |  | Proxy kullan * |
| `PTIMESTAMPUSER` | varchar |  | Proxy kullanıcısı * |
| `PTIMESTAMPPASS` | varchar |  | Proxy parolası * |
| `PTIMESTAMPHOST` | varchar |  | Proxy sunucusu * |
| `PTIMESTAMPPORT` | int |  | Proxy portu * |
| `TIMESTAMPPORT` | int |  | Zaman damgası portu * |
| `TIMESTAMPAPPPTH` | varchar |  | Zaman damgası uygulama yolu * |
| `JGSERVERURL` | varchar |  | J-Guar sunucu adresi * |
| `JGUSERNAME` | varchar |  | J-Guar kullanıcı adı * |
| `JGPASSWORD` | varchar |  | J-Guar parolası * |
| `JGCOMPANYNR` | int |  | J-Guar firma numarası * |
| `JGPERIODNR` | int |  | J-Guar dönem numarası * |
| `JGHRFIRMCODE` | varchar |  | J-Guar insan kaynakları firma kodu * |
| `DEDUCTLIMIT` | float |  | Tevkifat limiti * |
| `POSTLABELCODE` | varchar |  | Posta kutusu etiketi (PK) * |
| `SENDERLABELCODE` | varchar |  | Gönderici birim etiketi (GB) * |
| `EINVCONTTYPE` | smallint |  | e-Fatura sözleşme türü * |
| `EBOOKCONTTYPE` | smallint |  | e-Defter sözleşme türü * |
| `MERSISNO` | varchar |  | MERSİS numarası * |
| `OFFICALTITLE` | varchar |  | Resmi unvan * |
| `USEEARCHIVE` | smallint |  | e-Arşiv kullanıyor * |
| `INTSALESADDR` | varchar |  | İnternet satış adresi * |
| `FAXUSERNAME` | varchar |  | Faks kullanıcı adı * |
| `FAXUSERKEY` | varchar |  | Faks kullanıcı anahtarı * |
| `FAXEMAILADDR` | varchar |  | Faks e-posta adresi * |
| `EBOOKSTARTDATE` | datetime |  | e-Defter başlangıç tarihi * |
| `EBOOKCURRTYPE` | smallint |  | e-Defter döviz türü * |
| `EARCENTSEND` | smallint |  | e-Arşivi entegratörle gönder * |
| `EARCENTUSER` | varchar |  | e-Arşiv entegratör kullanıcısı * |
| `EARCENTPASS` | varchar |  | e-Arşiv entegratör parolası * |
| `EARCENTDEFADDR` | varchar |  | e-Arşiv entegratör adresi * |
| `CPATITLE` | smallint |  | Mali müşavir unvanı * |
| `ISEBOOKKEPTBYFIRM` | smallint |  | e-Defter firma tarafından tutuluyor * |
| `ISYMMCONTRACTMADE` | smallint |  | YMM sözleşmesi yapıldı * |
| `YMMNAME` | varchar |  | YMM adı * |
| `YMMSURNAME` | varchar |  | YMM soyadı * |
| `YMMCONTDESC` | varchar |  | YMM sözleşme açıklaması * |
| `YMMCONTTYPE` | varchar |  | YMM sözleşme türü * |
| `YMMCONTDATE` | datetime |  | YMM sözleşme tarihi * |
| `YMMCONTNUMBER` | varchar |  | YMM sözleşme numarası * |
| `LASTCONTROLNO` | int |  | Son kontrol numarası * |
| `LASTJOURNALNO` | int |  | Son yevmiye numarası * |
| `LASTGLOBLINENO` | int |  | Son müteselsil satır numarası * |
| `BACKUPEBOOKS` | smallint |  | e-Defterleri yedekle * |
| `EINVCUSTOM` | smallint |  | Gümrük e-Faturası kullanımı * |
| `YMMPHONE` | varchar |  | YMM telefon * |
| `YMMFAXNR` | varchar |  | YMM faks * |
| `YMMEMAIL` | varchar |  | YMM e-posta * |
| `EINVOICETYPSGK` | smallint |  | e-Fatura türü (SGK) * |
| `TAXPAYERCODE` | varchar |  | Mükellef kodu * |
| `TAXPAYERNAME` | varchar |  | Mükellef adı * |
| `YMMCHAMBNR` | varchar |  | YMM oda sicil numarası * |
| `YMMTCNO` | varchar |  | YMM T.C. kimlik no * |
| `YMMTAXNR` | varchar |  | YMM vergi numarası * |
| `USEEDESPATCH` | smallint |  | e-İrsaliye kullanıyor * |
| `POSTLABELCODEDESP` | varchar |  | e-İrsaliye posta kutusu etiketi * |
| `SENDERLABELCODEDESP` | varchar |  | e-İrsaliye gönderici birim etiketi * |
| `SHAALGORITHM` | smallint |  | SHA algoritması * |
| `USEEPRODUCERREC` | smallint |  | e-Müstahsil makbuzu kullanıyor * |
| `USEETRADESMANINV` | smallint |  | e-Esnaf/serbest meslek belgesi kullanıyor * |
| `CPAUSERNAME` | varchar |  | Mali müşavir kullanıcı adı * |
| `CPAKDSPASSWORD` | varchar |  | Mali müşavir KDS parolası * |
| `GETCPAFROMDIV` | smallint |  | Mali müşaviri işyerinden al * |
| `LIQUIDATIONTYP` | smallint |  | Tasfiye türü * |
| `LIQUIDATINGDATE` | datetime |  | Tasfiye tarihi * |
| `LIQUIDATEDFIRM` | smallint |  | Tasfiye halindeki firma * |
| `USEPAPERINV` | smallint |  | Kağıt fatura kullanıyor * |
| `CPATCKN` | smallint |  | Mali müşavir T.C. kimlik no * |
| `SHPAGNCOD` | varchar |  | Taşıyıcı Kodu * |
| `USERCODE2` | varchar |  | Kullanıcı kodu 2 * |
| `PAROLE2` | varchar |  | Parola 2 * |
| `PASSWORDTAXDECL2` | varchar |  | Beyanname şifresi 2 * |
| `EMUTENTSEND` | smallint |  | e-Mutabakatı entegratörle gönder * |
| `EMUTENTUSER` | varchar |  | e-Mutabakat entegratör kullanıcısı * |
| `EMUTENTPASS` | varchar |  | e-Mutabakat entegratör parolası * |
| `EMUTENTDEFADDR` | varchar |  | e-Mutabakat entegratör adresi * |
| `GETWHREXCHCUR` | smallint |  | Döviz kurunun alınacağı yer * |
| `EXCHCURRTYPE` | smallint |  | Alınacak kur türü * |
| `ISCCCLIENT` | smallint |  | Çağrı merkezi/bulut müşterisi * |
| `WEBNAVISVCURL` | varchar |  | Web Navigator servis adresi * |
| `ETURMOBTOKEN` | varchar |  | e-TÜRMOB erişim belirteci * |
| `MMGIBBOOKINTEG` | smallint |  | Mali müşavir GİB defter entegrasyonu * |
| `MMGIBBOOKTYPE` | smallint |  | Mali müşavir GİB defter türü * |
| `MMGIBCLIENTID` | varchar |  | Mali müşavir GİB istemci kimliği * |
| `PAYERUSERNAME` | varchar |  | Ödeyici sistem kullanıcı adı * |
| `MMGIBWORKTYPE` | smallint |  | Mali müşavir GİB çalışma şekli * |
| `PAYERWHNR` | smallint |  | Ödeyici ambar numarası * |
| `PAYERPASSWORD` | varchar |  | Ödeyici sistem parolası * |
| `UETDSUSERNAME` | varchar |  | U-ETDS kullanıcı adı * |
| `UETDSUSER` | smallint |  | U-ETDS kullanımı * |
| `UETDSDEFADDR` | varchar |  | U-ETDS adresi * |
| `UETDSPASS` | varchar |  | U-ETDS parolası * |
| `FLOWADDR` | varchar |  | Flow adresi * |
| `ESVCENTAPIKEY` | varchar |  | e-Servis entegratör API anahtarı * |
| `EMAILSERVERPORT` | int |  | E-posta sunucu portu * |
| `EMAILPASS` | varchar |  | E-posta parolası * |
| `EMAILUSERNAME` | varchar |  | E-posta kullanıcı adı * |
| `USEFIRMEMAIL` | smallint |  | Firma e-postasını kullan * |
| `SSLTYPE` | smallint |  | SSL türü * |
| `USETLS` | smallint |  | TLS kullan * |
| `CARGOPASSWORD` | varchar |  | Kargo parolası * |
| `CARGOUSERNAME` | varchar |  | Kargo kullanıcı adı * |
| `USEOFFICIALFIRMTITLE` | smallint |  | Resmi firma unvanını kullan * |
| `EMAILADDRSMTP` | varchar |  | SMTP e-posta adresi * |
| `EMAILSERVERADDR` | varchar |  | E-posta sunucu adresi * |
| `ORDCOMMITMENT` | smallint |  | Sipariş taahhüdü kullan * |
| `B2BUSERNAME2` | varchar |  | B2B kullanıcı adı * |
| `B2BPASSWORD1` | varchar |  | B2B parolası * |
| `B2BPASSWORD2` | varchar |  | B2B parolası * |
| `B2BADDRESS1` | varchar |  | B2B adresi * |
| `B2BADDRESS2` | varchar |  | B2B adresi * |
| `B2BUSERNAME1` | varchar |  | B2B kullanıcı adı * |

Sistem alanları: `SITEID`

**İndeksler:** `NR`; `NAME`


## L_CAPIPERIOD

Mali dönemler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara † |
| `FIRMNR` | smallint |  | Firma Numarası |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi ‡ |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) ‡ |
| `KEY1` | smallint |  | Anahtar 1 * |
| `KEY2` | smallint |  | Anahtar 2 * |
| `KEY3` | smallint |  | Anahtar 3 * |
| `KEY4` | smallint |  | Anahtar 4 * |
| `PERLOCALCTYPE` | smallint |  | Dönem yerel para birimi * |
| `PERREPCURR` | smallint |  | Dönem raporlama dövizi * |

**İndeksler:** `FIRMNR` + `NR`


## L_CAPIDIV

İşyerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FIRMNR` | smallint |  | Firma Numarası |
| `NR` | smallint |  | Numara † |
| `NAME` | varchar |  | Ad/açıklama |
| `STREET` | varchar |  | Cadde * |
| `ROAD` | varchar |  | Sokak * |
| `DOORNR` | varchar |  | Kapı numarası * |
| `DISTRICT` | varchar |  | Semt Açıklaması * |
| `CITY` | varchar |  | Şehir * |
| `COUNTRY` | varchar |  | Ülke * |
| `ZIPCODE` | varchar |  | Posta kodu * |
| `PHONE` | varchar |  | Telefon * |
| `FAX` | varchar |  | Faks * |
| `TAXOFF` | varchar |  | Vergi dairesi * |
| `TAXNR` | varchar |  | Vergi numarası * |
| `SECURNR` | varchar |  | Sosyal güvenlik numarası * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `TAXOFFCODE` | varchar |  | Vergi dairesi kodu * |
| `CNTRYCODE` | varchar |  | Ülke Kodu * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `ISKURNR` | varchar |  | İŞKUR numarası * |
| `FOUNDDATE` | datetime |  | Kuruluş tarihi * |
| `ISKURDEPT` | varchar |  | İŞKUR şubesi * |
| `INDSECTOR` | varchar |  | İş kolu * |
| `LOGOID` | varchar |  | Logo ID * |
| `SGKUSERNAME` | varchar |  | SGK kullanıcı adı * |
| `SGKUSERCODE` | varchar |  | SGK kullanıcı kodu * |
| `SGKSYSPASS` | varchar |  | SGK sistem şifresi * |
| `DIVPASSWORD` | varchar |  | İşyeri şifresi * |
| `ISKURTCKNO` | varchar |  | İŞKUR kullanıcısı T.C. kimlik no * |
| `ISKURPASS` | varchar |  | İŞKUR parolası * |
| `CSGBWORKCODE` | varchar |  | ÇSGB iş kolu kodu * |
| `CSGBFILENO` | varchar |  | ÇSGB dosya numarası * |
| `PASSIVE` | smallint |  | Kullanım dışı * |
| `USEEINV` | smallint |  | e-Fatura kullanıyor * |
| `POSTLABELCODE` | varchar |  | Posta kutusu etiketi (PK) * |
| `SENDERLABELCODE` | varchar |  | Gönderici birim etiketi (GB) * |
| `WEBADD` | varchar |  | Web adresi * |
| `EMAILADDR` | varchar |  | E-Posta Adresi * |
| `FIRMTYPE` | smallint |  | Firma türü * |
| `NACECODE` | varchar |  | NACE kodu * |
| `USEEBOOK` | smallint |  | e-Defter kullanıyor * |
| `TRADEREGISNO` | varchar |  | Ticaret sicil numarası * |
| `MERSISNO` | varchar |  | MERSİS numarası * |
| `TITLE` | varchar |  | Unvan/başlık * |
| `EBOOKFILENO` | smallint |  | e-Defter dosya numarası * |
| `USEEARCHIVE` | smallint |  | e-Arşiv kullanıyor * |
| `INTSALESADDR` | varchar |  | İnternet satış adresi * |
| `EBOOKSTARTDATE` | datetime |  | e-Defter başlangıç tarihi * |
| `EBOOKDIVNAME` | varchar |  | e-Defter şube adı * |
| `EBOOKFIRMNAME` | varchar |  | e-Defter firma adı * |
| `EBOOKFIRMTITLE` | varchar |  | e-Defter firma unvanı * |
| `EBOOKCURRTYPE` | smallint |  | e-Defter döviz türü * |
| `EARCENTSEND` | smallint |  | e-Arşivi entegratörle gönder * |
| `EARCENTUSER` | varchar |  | e-Arşiv entegratör kullanıcısı * |
| `EARCENTPASS` | varchar |  | e-Arşiv entegratör parolası * |
| `EARCENTDEFADDR` | varchar |  | e-Arşiv entegratör adresi * |
| `LASTCONTROLNO` | int |  | Son kontrol numarası * |
| `LASTJOURNALNO` | int |  | Son yevmiye numarası * |
| `LASTGLOBLINENO` | int |  | Son müteselsil satır numarası * |
| `BACKUPEBOOKS` | smallint |  | e-Defterleri yedekle * |
| `EINVCUSTOM` | smallint |  | Gümrük e-Faturası kullanımı * |
| `EINVOICETYPSGK` | smallint |  | e-Fatura türü (SGK) * |
| `TAXPAYERCODE` | varchar |  | Mükellef kodu * |
| `TAXPAYERNAME` | varchar |  | Mükellef adı * |
| `CPATITLE` | smallint |  | Mali müşavir unvanı * |
| `CPAIDTCNO` | varchar |  | Mali müşavir T.C. kimlik no * |
| `CPANAME` | varchar |  | Mali müşavir adı * |
| `CPASURNAME` | varchar |  | Mali müşavir soyadı * |
| `CPASTREET` | varchar |  | Mali müşavir cadde * |
| `CPAROAD` | varchar |  | Mali müşavir sokak * |
| `CPADOORNR` | varchar |  | Mali müşavir kapı numarası * |
| `CPADISTRICT` | varchar |  | Mali müşavir semt * |
| `CPACITY` | varchar |  | Mali müşavir şehir * |
| `CPAPHONE` | varchar |  | Mali müşavir telefon * |
| `CPATAXOFF` | varchar |  | Mali müşavir vergi dairesi * |
| `CPATAXNR` | varchar |  | Mali müşavir vergi numarası * |
| `CPACHAMBNR` | varchar |  | Mali müşavir oda sicil numarası * |
| `CPAEMAIL` | varchar |  | Mali müşavir e-posta * |
| `CPAUSERCODE` | varchar |  | Mali müşavir kullanıcı kodu * |
| `CPAPAROLE` | varchar |  | Mali müşavir parolası * |
| `CPAPASSWORDTAXDECL` | varchar |  | Mali müşavir beyanname şifresi * |
| `CPACNTRYCODE` | varchar |  | Mali müşavir ülke kodu * |
| `CPACOUNTRY` | varchar |  | Mali müşavir ülke * |
| `CPAZIPCODE` | varchar |  | Mali müşavir posta kodu * |
| `CPAFAXNR` | varchar |  | Mali müşavir faks * |
| `CPACONTRACTDESC` | varchar |  | Mali müşavir sözleşme açıklaması * |
| `CPACONTRACTTYPE` | varchar |  | Mali müşavir sözleşme türü * |
| `CPACONTRACTDATE` | datetime |  | Mali müşavir sözleşme tarihi * |
| `CPACONTRACTNUMBER` | varchar |  | Mali müşavir sözleşme numarası * |
| `CPAISEBOOKKEPTBYFIRM` | smallint |  | e-Defter firma tarafından tutuluyor (mali müşavir) * |
| `CPAISYMMCONTRACTMADE` | smallint |  | YMM sözleşmesi yapıldı (mali müşavir) * |
| `CPAYMMNAME` | varchar |  | YMM adı * |
| `CPAYMMCONTDESC` | varchar |  | YMM sözleşme açıklaması * |
| `CPAYMMCONTTYPE` | varchar |  | YMM sözleşme türü * |
| `CPAYMMPHONE` | varchar |  | YMM telefon * |
| `CPAYMMEMAIL` | varchar |  | YMM e-posta * |
| `CPAYMMSURNAME` | varchar |  | YMM soyadı * |
| `CPAYMMCONTDATE` | datetime |  | YMM sözleşme tarihi * |
| `CPAYMMCONTNUMBER` | varchar |  | YMM sözleşme numarası * |
| `CPAYMMFAXNR` | varchar |  | YMM faks * |
| `USEEDESPATCH` | smallint |  | e-İrsaliye kullanıyor * |
| `POSTLABELCODEDESP` | varchar |  | e-İrsaliye posta kutusu etiketi * |
| `SENDERLABELCODEDESP` | varchar |  | e-İrsaliye gönderici birim etiketi * |
| `USEEPRODUCERREC` | smallint |  | e-Müstahsil makbuzu kullanıyor * |
| `USEETRADESMANINV` | smallint |  | e-Esnaf/serbest meslek belgesi kullanıyor * |
| `EARCHIVETYPE` | smallint |  | e-Arşiv türü * |
| `USEPAPERINV` | smallint |  | Kağıt fatura kullanıyor * |
| `TRADEREGCODE` | smallint |  | Ticaret sicil kodu * |
| `LOCATIONTYPE` | smallint |  | Yerleşim türü * |
| `LOCBRANCHCODE` | varchar |  | Yerel şube kodu * |
| `LOCBRANCHADDRESSNR` | varchar |  | Yerel şube adres numarası * |
| `PROPERTYSTATUS` | smallint |  | Mülkiyet durumu * |
| `ISCCCLIENT` | smallint |  | Çağrı merkezi/bulut müşterisi * |
| `EBOOKFIRMOFFTITLE` | varchar |  | e-Defter resmi firma unvanı * |
| `USEOFFICIALFIRMTITLE` | smallint |  | Resmi firma unvanını kullan * |
| `EMPLOYERIDTCNO` | varchar |  | İşveren T.C. kimlik no * |
| `EMPLOYEREMAIL` | varchar |  | İşveren e-postası * |
| `EMPLOYERNAME` | varchar |  | İşveren adı * |
| `EMPLOYERSURNAME` | varchar |  | İşveren soyadı * |

Sistem alanları: `SITEID`

**İndeksler:** `FIRMNR` + `NR`; `FIRMNR` + `NAME`


## L_CAPIDEPT

Bölümler ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FIRMNR` | smallint |  | Firma Numarası ‡ |
| `NR` | smallint |  | Numara ‡ |
| `NAME` | varchar |  | Ad/açıklama ‡ |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `PASSIVE` | smallint |  | Kullanım dışı * |
| `NETFLAG` | varchar |  | Ağ işareti * |

**İndeksler:** `FIRMNR` + `NR`; `FIRMNR` + `NAME`


## L_CAPIFACTORY

Fabrikalar ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama * |
| `DIVISNR` | smallint |  | İşyeri numarası * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |

Sistem alanları: `SITEID`

**İndeksler:** `FIRMNR` + `NR`; `FIRMNR` + `NAME`


## L_CAPIWHOUSE

Ambarlar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `NR` | smallint |  | Numara † |
| `NAME` | varchar |  | Ad/açıklama |
| `DIVISNR` | smallint |  | İşyeri numarası † |
| `FACTNR` | smallint |  | Fabrika numarası * |
| `COSTGRP` | smallint |  | Maliyet grubu ‡ |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `VIRTUALINVEN` | smallint |  | Sanal ambar * |
| `LONGITUDE` | varchar |  | Boylam * |
| `LATITUTE` | varchar |  | Enlem * |
| `ADDR1` | varchar |  | Adres İlk Satır * |
| `ADDR2` | varchar |  | Adres İkinci Satır * |
| `TOWNCODE` | varchar |  | İlçe kodu * |
| `TOWN` | varchar |  | İlçe açıklaması * |
| `DISTRICTCODE` | varchar |  | Semt Kodu * |
| `DISTRICT` | varchar |  | Semt Açıklaması * |
| `CITYCODE` | varchar |  | Şehir kodu * |
| `CITY` | varchar |  | Şehir * |
| `COUNTRYCODE` | varchar |  | Ülke Kodu * |
| `COUNTRY` | varchar |  | Ülke * |
| `TELCODES1` | varchar |  | Telefon alan kodu 1 * |
| `TELCODES2` | varchar |  | Telefon alan kodu 2 * |
| `TELNRS1` | varchar |  | Telefon Numarası 1 * |
| `TELNRS2` | varchar |  | Telefon Numarası 2 * |
| `TELEXTNUMS1` | varchar |  | Dahili telefon 1 * |
| `TELEXTNUMS2` | varchar |  | Dahili telefon 2 * |
| `EMAILADDR` | varchar |  | E-Posta Adresi * |
| `SHPAGNCOD` | varchar |  | Taşıyıcı Kodu * |
| `AREACODE` | smallint |  | Alan kodu * |
| `POSTCODE` | varchar |  | Posta kodu * |

Sistem alanları: `SITEID`

**İndeksler:** `COSTGRP` + `VIRTUALINVEN` + `FIRMNR` + `NR`; `FIRMNR` + `NAME`; `VIRTUALINVEN` + `NR`


## L_CAPIUSER

Kullanıcılar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NR` | smallint |  | Numara † |
| `NAME` | varchar |  | Ad/açıklama |
| `KEY_` | varchar |  | Anahtar * |
| `GROUPS1` … `GROUPS100` | smallint |  | Üye olunan kullanıcı grubu * (100 alan) * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `LANG` | smallint |  | Dil * |
| `OPTIONS` | smallint |  | Seçenekler * |
| `BLOCKED` | smallint |  | Bloke durumu * |
| `LOGFLAG` | smallint |  | Log tutma işareti * |
| `INTFRES` | varchar |  | Arayüz kaynağı * |
| `EMAILA` | varchar |  | E-posta adresi * |
| `DEFROLE` | smallint |  | Öndeğer rol * |
| `ROLES1` … `ROLES5` | smallint |  | Rol * (5 alan) * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `UNIFLOG` | smallint |  | Tek oturum işareti * |
| `DMCONN` | smallint |  | Doküman yönetimi bağlantısı * |
| `WEBCONN` | smallint |  | Web bağlantısı * |
| `EXTROLES1` … `EXTROLES5` | smallint |  | Ek rol * (5 alan) * |
| `SELLER` | smallint |  | Satış elemanı kullanıcısı * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `DIVNR` | smallint |  | İşyeri numarası * |
| `DEPTNR` | smallint |  | Bölüm numarası * |
| `WHNR` | smallint |  | Ambar numarası * |
| `KEYCDATE` | datetime |  | Parola değişiklik tarihi * |
| `DISABLED` | smallint |  | Devre dışı * |
| `PRCLIMITGRP` | smallint |  | Fiyat limit grubu * |
| `BUDGETADMIN` | smallint |  | Bütçe yöneticisi * |
| `PREVKEY1` | varchar |  | Önceki anahtar 1 * |
| `PREVKEY2` | varchar |  | Önceki anahtar 2 * |
| `FOCUSADMIN` | smallint |  | Focus yöneticisi * |
| `BLOCKEDTHEME` | smallint |  | Tema değişikliği engelli * |
| `FACTNR` | smallint |  | Fabrika numarası * |
| `ACTIVEDIRECTORYUSER` | smallint |  | Active Directory kullanıcısı * |
| `ADUSERCANNOTMODIFY` | smallint |  | Active Directory kullanıcısı değiştirilemez * |
| `SINGLESIGNON` | smallint |  | Tek oturum açma * |
| `WORKSPACE` | smallint |  | Çalışma alanı * |
| `LOCALCALDR` | smallint |  | Yerel takvim * |
| `FORCERELOGIN` | smallint |  | Yeniden girişi zorla * |
| `FAILEDLOGINS` | smallint |  | Hatalı giriş sayısı * |
| `PHONENO` | varchar |  | Telefon numarası * |
| `LOGINBLCKCNT` | smallint |  | Giriş engelleme sayısı * |
| `USERNAME` | varchar |  | Kullanıcı adı * |
| `USERSURNAME` | varchar |  | Kullanıcı soyadı * |
| `MOBILSECURITYCODE` | varchar |  | Mobil güvenlik kodu * |
| `FORCERELOGINMSG` | varchar |  | Yeniden giriş zorlama mesajı * |
| `DONTSHOWLOGOBIPAGE` | smallint |  | Logo BI sayfasını gösterme * |
| `ONLYOBJECT` | smallint |  | Yalnızca nesne yetkisi * |
| `OBJECTFULLRIGHT` | smallint |  | Nesnede tam yetki * |
| `FAXUSERNAME` | varchar |  | Faks kullanıcı adı * |
| `FAXUSERKEY` | varchar |  | Faks kullanıcı anahtarı * |
| `FAXUSEREMAIL` | varchar |  | Faks kullanıcısı e-postası * |
| `KEY_MD5` | varchar |  | Anahtar özeti (MD5) * |
| `ACCESSTYPE` | smallint |  | Erişim türü * |
| `USERTYPE` | smallint |  | Kullanıcı türü * |
| `KVKKUSER` | smallint |  | KVKK kullanıcısı * |
| `USRPROJECTCODE` | varchar |  | Kullanıcı proje kodu * |
| `SELLERADMIN` | smallint |  | Satış yöneticisi * |
| `IDMTRANSFERRED` | smallint |  | IDM'e aktarıldı * |
| `USEIDMUSER` | smallint |  | IDM kullanıcısı kullan * |
| `IDMLOGINNAME` | varchar |  | IDM kullanıcı adı * |
| `PAYROLLUSERNAME` | varchar |  | Bordro kullanıcı adı * |
| `PAYROLLUSERKEY` | varchar |  | Bordro kullanıcı anahtarı * |
| `IDMUSERID` | varchar |  | IDM kullanıcı kimliği * |
| `FLOWUSERNAME` | varchar |  | Flow kullanıcı adı * |
| `LIMITADMIN` | smallint |  | Limit yöneticisi * |
| `B2BUSERNAME` | varchar |  | B2B kullanıcı adı * |

**İndeksler:** `NR`; `NAME`


## L_CAPIGROUP

Kullanıcı grupları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SUPERFLG` | smallint |  | Yönetici grubu * |

**İndeksler:** `NR`; `NAME`


## L_CAPIROLE

Kullanıcı rolleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama * |
| `CUSTTABLE` | varchar |  | Özel yetki tablosu * |

**İndeksler:** `NR`; `NAME`


## L_CAPIRIGHT

Kullanıcı/grup yetkileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TYP` | smallint |  | Tür * |
| `OWNER` | smallint |  | Sahibi * |
| `ID` | smallint |  | Kimlik * |
| `ITEM` | smallint |  | Öğe * |
| `RIGHTS` | image |  | Yetkiler * |

**İndeksler:** `TYP` + `OWNER` + `ID` + `ITEM`


## L_FIRMPARAMS

Firma parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `MODULENR` | smallint |  | Modül numarası * |
| `GROUPNR` | smallint |  | Grup numarası * |
| `CODE` | varchar |  | Kod * |
| `VALUE` | varchar |  | Değer * |

**İndeksler:** `FIRMNR` + `CODE`


## LG_XXX_XX_TRANSAC

Dönem onay bilgileri ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `APPRDATES1` … `APPRDATES20` | int |  | Onay Tarihi (20 alan) * |
| `LASTJNDATE` | datetime |  | Son Yevmiye Tarihi * |
| `LASTJNUMBER` | int |  | Son Yevmiye No * |
| `PERIODNR` | smallint |  | Periyot numarası * |
| `PERIODBEGDATE` | datetime |  | Periyot başlama tarihi * |
| `PERIODENDDATE` | datetime |  | Periyot kapanış tarihi * |


## L_GOUSERS

Programa bağlı aktif kullanıcılar ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `USRNR` | smallint |  | Kullanıcı No * |
| `TERMNR` | smallint |  | Terminal No * |
| `LLOGINDATE` | datetime |  | Programa giriş tarihi * |
| `LLOGINTIME` | int |  | Programa giriş saati * |
| `LLOGOUTDATE` | datetime |  | Programdan çıkış tarihi * |
| `LLOGOUTTIME` | int |  | Programdan çıkış saati * |
| `ABNTERMS` | int |  | İç kullanım * |
| `TDEFERRORS` | int |  | İç kullanım * |

**İndeksler:** `USRNR` + `TERMNR` + `LOGICALREF`; `TERMNR` + `USRNR` + `LOGICALREF`


## L_NET

Ağ kilit bilgileri ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LOCKSTR` | varchar |  | Lock açıklaması * |
| `COUNTER` | int |  | Sayaç * |

**İndeksler:** `LOCKSTR`


## L_CAPIDRIGHT

Veri erişim yetkileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TYP` | smallint |  | Tür * |
| `OWNER` | smallint |  | Sahibi * |
| `ID` | smallint |  | Kimlik * |
| `ITEM` | smallint |  | Öğe * |
| `ACSKEY` | varchar |  | Erişim anahtarı * |

**İndeksler:** `TYP` + `OWNER` + `ID` + `ITEM`


## L_CAPIROLEOBJ

Rollere bağlı nesneler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ROLENR` | smallint |  | Rol numarası * |
| `OBJTYP` | smallint |  | Nesne türü * |
| `APPID` | smallint |  | Uygulama kimliği * |
| `MDLID` | smallint |  | Modül kimliği * |
| `OBJID` | int |  | Nesne kimliği * |

**İndeksler:** `ROLENR` + `OBJID`


## L_CAPIROLETASK

Rollere bağlı görevler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ROLENR` | smallint |  | Rol numarası * |
| `TASKID` | int |  | Görev kimliği * |

**İndeksler:** `ROLENR` + `TASKID`


## L_CAPITERMINAL

Terminaller *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NR` | smallint |  | Numara * |
| `CODE` | varchar |  | Kod * |
| `TATTRIB` | int |  | Terminal özniteliği * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
| `PRNNR1` | smallint |  | Yazıcı numarası 1 * |
| `PRNNR2` | smallint |  | Yazıcı numarası 2 * |
| `PRNFILES1` … `PRNFILES5` | varchar |  | Yazıcı dosyası * (5 alan) * |
| `NAME` | varchar |  | Ad/açıklama * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `TASKCODE` | smallint |  | Görev kodu * |
| `GATEWAYADDR` | varchar |  | Ağ geçidi adresi * |
| `KEY_` | varchar |  | Anahtar * |
| `PROGID` | smallint |  | Program kimliği * |
| `SERIAL` | int |  | Seri numarası * |
| `LICENCESTR` | varchar |  | Lisans bilgisi * |
| `TERMINFO` | varchar |  | Terminal bilgisi * |
| `TERMTYPE` | smallint |  | Terminal türü * |

**İndeksler:** `NR`; `CODE`


## L_CAPISITE

Veri merkezi (site) ve lisans bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NAME` | varchar |  | Ad/açıklama * |
| `CURFLG` | smallint |  | Geçerli kayıt * |
| `PROGID` | smallint |  | Program kimliği * |
| `SERIAL` | int |  | Seri numarası * |
| `LICENCESTR` | varchar |  | Lisans bilgisi * |

Sistem alanları: `SITEID`

**İndeksler:** `SITEID`; `NAME`


## L_CAPIVERS

Veritabanı sürümleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NR` | smallint |  | Numara * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `MAJDBVERS` | smallint |  | Veritabanı ana sürümü * |
| `MINDBVERS` | smallint |  | Veritabanı alt sürümü * |
| `RELDBVERS` | smallint |  | Veritabanı yayın sürümü * |

**İndeksler:** `FIRMNR` + `NR`


## L_CAPIDEF

Sistem tanım kayıtları (iç kullanım) ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel adres * |
| `TYP` | smallint |  | İç kullanım * |
| `OWNER` | smallint |  | İç kullanım * |
| `ID` | smallint |  | İç kullanım * |
| `LDATA` | image |  | İç kullanım * |

**İndeksler:** `TYP` + `OWNER` + `ID`; `LREF`


## L_CAPIDMCONN

Doküman yönetimi bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NR` | smallint |  | Numara * |
| `CONNTYPE` | smallint |  | Bağlantı türü * |
| `USERNAME` | varchar |  | Kullanıcı adı * |
| `PASSWORD` | varchar |  | Parola * |
| `ROOTDIR` | varchar |  | Kök klasör * |
| `WORKSPACE` | varchar |  | Çalışma alanı * |
| `SAVEROOTDIR` | varchar |  | Kayıt kök klasörü * |
| `BASEURL` | varchar |  | Temel adres (URL) * |
| `PORT` | varchar |  | Port * |
| `WEBLINK` | varchar |  | Web bağlantısı * |
| `TYPEOFUSE` | smallint |  | Kullanım türü * |

**İndeksler:** `NR`


## L_CAPIWEBCONN

Web bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NR` | smallint |  | Numara * |
| `USERNAME` | varchar |  | Kullanıcı adı * |
| `PASSWORD` | varchar |  | Parola * |

**İndeksler:** `NR`


## L_WEBPAGE

Web sayfası ayarları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `STATUS` | smallint |  | Durum * |
| `FINTABUSAGE` | smallint |  | Mali tablo kullanımı * |
| `COMMUSAGE` | smallint |  | İletişim sayfası kullanımı * |
| `REFUSAGE` | smallint |  | Referans sayfası kullanımı * |
| `ITEMUSAGE` | smallint |  | Malzeme sayfası kullanımı * |
| `ANNUSAGE` | smallint |  | Duyuru sayfası kullanımı * |
| `CAMPUSAGE` | smallint |  | Kampanya sayfası kullanımı * |
| `IMAGEINC` | smallint |  | Resim var * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `SUBDOMAINNAME` | varchar |  | Alt alan adı * |
| `FIRMINFO` | varchar |  | Firma bilgisi * |
| `TAXNR` | varchar |  | Vergi numarası * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`


## LG_XXX_APPPARAM

Kullanıcı arayüz parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
| `TOPTENTYPE` | smallint |  | İlk 10 listesi türü * |
| `TOPTENINTERVAL` | float |  | İlk 10 listesi aralığı * |
| `ITEMTREEVIEW` | smallint |  | Malzeme ağaç görünümü * |
| `CLTREEVIEW` | smallint |  | Cari hesap ağaç görünümü * |
| `BDGTTREEVIEW` | smallint |  | Bütçe ağaç görünümü * |
| `PAYDATETYPE` | smallint |  | Ödeme tarihi türü * |
| `ITMCHARVIEW` | smallint |  | Malzeme özellik görünümü * |
| `VARCHARVIEW` | smallint |  | Varyant özellik görünümü * |
| `ITMLIVEAPPLY` | smallint |  | Malzeme filtresini anında uygula * |
| `VARLIVEAPPLY` | smallint |  | Varyant filtresini anında uygula * |
| `SRVTREEVIEW` | smallint |  | Hizmet ağaç görünümü * |
| `BTTMSPRDTGRPH` | smallint |  | Alt grafik: satış ürünleri * |
| `BTTMPPRDTGRPH` | smallint |  | Alt grafik: satınalma ürünleri * |
| `BTTMCLGRPH` | smallint |  | Alt grafik: cari hesap * |
| `BTTMCUSTGRPH` | smallint |  | Alt grafik: müşteri * |
| `GNRLSALESGRPH` | smallint |  | Genel satış grafiği * |

**İndeksler:** `USERNR`


## LG_XXX_GENMODP

Genel modül parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `MODULENR` | smallint |  | Modül numarası * |
| `LEVEL_` | smallint |  | Seviye * |
| `PARENTREF` | int |  | Üst kayıt referansı * |
| `OWNERREF` | int |  | Bağlı olduğu kayıt referansı * |
| `INDEX_` | int |  | Sıra * |
| `IVALUE` | int |  | Tamsayı değer * |

**İndeksler:** `MODULENR` + `LEVEL_` + `PARENTREF` + `OWNERREF` + `INDEX_`


## LG_NTLCK

Kayıt kilitleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LOCKSTR` | varchar |  | Kilit bilgisi * |
| `COUNTER` | int |  | Kontrol Sayısı * |
| `SESSIONCODE` | varchar |  | Oturum kodu * |
| `PROGRAMNAME` | varchar |  | Program adı * |

**İndeksler:** `LOCKSTR`; `LOCKSTR`; `LOCKSTR`; `LOCKSTR`; `LOCKSTR`; `LOCKSTR`; `LOCKSTR`


## LG_NET_XXX

Firma bazında ağ kilit bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LOCKSTR` | varchar |  | İç kullanım * |
| `COUNTER` | int |  | İç kullanım * |

**İndeksler:** `LOCKSTR`


## L_LOG

Sistem logları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LOGTYPE` | smallint |  | Log türü * |
| `LINENR` | int |  | Satır numarası * |
| `LINETYPE` | smallint |  | Satır Tipi * |
| `LINEEXP` | varchar |  | Satır Açıklaması * |
| `MSGNUM1` | int |  | Mesaj Numarası 1 * |
| `MSGNUM2` | int |  | Mesaj Numarası 2 * |
| `SESSIONCODE` | varchar |  | Oturum kodu * |

**İndeksler:** `LOGTYPE` + `SESSIONCODE` + `LINENR`


## L_USERSDEF

Kullanıcı öndeğerleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `DIVNR` | smallint |  | İşyeri numarası * |
| `DEPTNR` | smallint |  | Bölüm numarası * |
| `FACTNR` | smallint |  | Fabrika numarası * |
| `WHNR` | smallint |  | Ambar numarası * |
| `LINENR` | smallint |  | Satır numarası * |


## L_MESSAGES

Kullanıcı mesajları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PRIORITY` | smallint |  | Öncelik * |
| `READFLAG` | smallint |  | Okundu işareti * |
| `SENDEDCOPY` | smallint |  | Gönderilen kopya * |
| `DATE_` | datetime |  | Tarih * |
| `FROMUSERNR` | smallint |  | Gönderen kullanıcı numarası * |
| `FROMUSER` | varchar |  | Gönderen kullanıcı * |
| `TOUSERNR` | smallint |  | Alıcı kullanıcı numarası * |
| `TOUSER` | varchar |  | Alıcı kullanıcı * |
| `SUBJECT` | varchar |  | Konu * |
| `TIME_` | int |  | Zaman * |
| `LDATA` | image |  | İkili veri içeriği * |
| `RELATEDNO` | varchar |  | İlgili kayıt numarası * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `RELATEDTYP` | smallint |  | İlgili kayıt türü * |
| `CARDTYPE` | smallint |  | Kart Türü * |
| `RELATEDREF` | int |  | İlgili kayıt referansı * |
| `OPERATIONMSG` | varchar |  | İşlem mesajı * |
| `OPERATIONTYP` | smallint |  | İşlem türü * |

**İndeksler:** `FROMUSERNR`; `TOUSERNR`; `DATE_` + `TIME_` + `PRIORITY`


## L_MESSAGEATT

Mesaj ekleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `MESSAGEREF` | int |  | Mesaj referansı * |
| `ATTIDX` | smallint |  | Ek sırası * |
| `FILENAME` | varchar |  | Dosya adı * |
| `FILESIZE` | float |  | Dosya boyutu * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `MESSAGEREF`


## L_SMS

SMS görevleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `BEGTIME` | int |  | Başlangıç saati * |
| `STATUS` | smallint |  | Durum * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
| `DEFINITION_` | varchar |  | Açıklama * |
| `REPEATTYPE` | smallint |  | Tekrar türü * |
| `REPDATE` | datetime |  | Tekrar tarihi * |
| `REPTIME` | int |  | Tekrar saati * |
| `REPMONTH` | smallint |  | Tekrar ayı * |
| `REPDAY36` | smallint |  | Tekrar günü 36 * |
| `CARDTYPE` | smallint |  | Kart Türü * |
| `MISSEDSMSCOUNT` | smallint |  | Gönderilemeyen SMS sayısı * |
| `SMSSERVICE` | smallint |  | SMS servisi * |
| `SENDEDSMSCOUNT` | smallint |  | Gönderilen SMS sayısı * |
| `SMSFIRMS` | varchar |  | SMS firmaları * |
| `SUPPLIERCODE` | varchar |  | Tedarikçi kodu * |
| `SMSUSERS` | varchar |  | SMS kullanıcıları * |
| `SMSLOCK` | smallint |  | SMS kilidi * |
| `ISSMS` | smallint |  | SMS gönder * |
| `LASTSMSDAY` | datetime |  | Son SMS tarihi * |
| `GRPCODE` | varchar |  | Grup Kodu * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `BEGDATE` + `BEGTIME`


## L_SMSUSER

SMS kullanıcıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SURNAME` | varchar |  | Soyadı * |
| `TELONE` | varchar |  | Telefon 1 * |
| `ACTIVESTATUS` | smallint |  | Etkinlik durumu * |
| `SUPPLIERCONFIRMED` | smallint |  | Sağlayıcı onayladı * |


## LG_XXX_MBLINFOUSER

Mobil bilgilendirme kullanıcıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `USERTYPE` | smallint |  | Kullanıcı türü * |
| `CARDREF` | int |  | Kart Referansı * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SURNAME` | varchar |  | Soyadı * |
| `PHONENUMBER` | varchar |  | Telefon numarası * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `MBLTYPE` | int |  | Mobil tür * |
| `TCKNO` | varchar |  | T.C. kimlik numarası * |


## LG_XXX_MBLINFOGROUP

Mobil bilgilendirme grupları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `NAME` | varchar |  | Ad/açıklama * |
| `SPECODE` | varchar |  | Özel Kod * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `GROUPID` | varchar |  | Grup kimliği * |
| `MBLTYPE` | int |  | Mobil tür * |

**İndeksler:** `CODE` + `MBLTYPE`


## LG_XXX_MBLINFUSRGRPLN

Mobil bilgilendirme kullanıcı/grup bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `MBLINFUSERREF` | int |  | Mobil bilgilendirme kullanıcısı referansı * |
| `MBLINFGROUPREF` | int |  | Mobil bilgilendirme grubu referansı * |
| `LINENR` | smallint |  | Satır numarası * |
| `MBLTYPE` | smallint |  | Mobil tür * |

## L_CAPIUNIT

Birimler (organizasyon) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `PASSIVE` | smallint |  | Kullanım dışı * |
| `NETFLAG` | varchar |  | Ağ işareti * |

**İndeksler:** `FIRMNR` + `NR`; `FIRMNR` + `NAME`

## L_CAPIDO

Sistem dokümanları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt referansı |
| `INFOTYP` | smallint |  | Bilgi türü * |
| `INFOREF` | int |  | Bilgi kaydı referansı * |
| `DOCTYP` | int |  | Doküman türü * |
| `DOCNR` | int |  | Doküman numarası * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `LREF`; `INFOTYP` + `INFOREF` + `DOCTYP` + `DOCNR`

## L_CAPIDOC

Sistem dokümanları (ek) *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt referansı |
| `INFOTYP` | smallint |  | Bilgi türü * |
| `INFOREF` | int |  | Bilgi kaydı referansı * |
| `DOCTYP` | int |  | Doküman türü * |
| `DOCNR` | int |  | Doküman numarası * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `LREF`; `INFOTYP` + `INFOREF` + `DOCTYP` + `DOCNR`

## L_CAPIEXTINFO

Firma dış sistem kullanıcı bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `TYP` | smallint |  | Tür |
| `LINENR` | smallint |  | Satır numarası |
| `DEFAULT_` | smallint |  | Öndeğer * |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `PASSWORD` | varchar |  | Parola * |
| `SUBSCRIBER` | varchar |  | Abone * |
| `SENDERDEF` | varchar |  | Gönderici tanımı * |
| `COUNTRYTYPE` | smallint |  | Varış Ülke Tipi |

## L_CAPIPROG

Kurulu programlar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NAME` | varchar |  | Ad/açıklama |
| `PROGID` | smallint |  | Program kimliği * |
| `SERIAL` | int |  | Seri numarası * |
| `VERSION` | smallint |  | Sürüm * |
| `KEYCHG` | smallint |  | Parola değiştirme zorunluluğu * |
| `KEYPERD` | smallint |  | Parola değiştirme periyodu * |
| `KEYWARN` | smallint |  | Parola süresi uyarısı * |
| `MINKEYLEN` | smallint |  | Asgari parola uzunluğu * |
| `MINALPHALEN` | smallint |  | Asgari harf sayısı * |
| `MINNUMLEN` | smallint |  | Asgari rakam sayısı * |
| `LASTKEYUSE` | smallint |  | Son anahtar kullanımı * |
| `TYP` | smallint |  | Tür |
| `MAXFAILEDLOGINS` | smallint |  | Azami hatalı giriş sayısı * |
| `FORCEUPLOWERCASE` | smallint |  | Büyük/küçük harf zorunlu * |
| `SUPERVISORCHK` | smallint |  | Yönetici kontrolü * |

**İndeksler:** `PROGID` + `TYP`

## L_CAPISIGN

Sistem imza ve sürüm bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SIGN` | varchar |  | Borç/Alacak İşareti |
| `VERS` | int |  | Sürüm * |
| `KEY1` | smallint |  | Anahtar 1 * |
| `KEY2` | smallint |  | Anahtar 2 * |
| `KEY3` | smallint |  | Anahtar 3 * |
| `KEY4` | smallint |  | Anahtar 4 * |
| `WEBACC` | varchar |  | Web erişimi * |
| `WEBSERVER` | varchar |  | Web sunucusu * |
| `MTYPE` | smallint |  | Makine türü * |
| `OTHERPRGPATH` | varchar |  | Diğer program yolu * |
| `ESLIBRARY` | smallint |  | e-İmza kütüphanesi * |
| `NOTUSEHINT` | smallint |  | İpucu kullanma * |
| `USESITEBTERM` | smallint |  | Terminal bazında veri merkezi kullan * |
| `LCONNUSER` | varchar |  | Logo Connect kullanıcısı * |
| `LCONNUSERPASS` | varchar |  | Logo Connect parolası * |
| `WEBLINK` | varchar |  | Web bağlantısı * |
| `EMAILSERVERADDR` | varchar |  | E-posta sunucu adresi * |
| `EMAILADDR` | varchar |  | E-Posta Adresi |
| `EMAILUSERNAME` | varchar |  | E-posta kullanıcı adı * |
| `EMAILPASS` | varchar |  | E-posta parolası * |
| `EMAILSERVERPORT` | int |  | E-posta sunucu portu * |
| `USETLS` | smallint |  | TLS kullan * |
| `SSLTYPE` | smallint |  | SSL türü * |
| `LDBBACKUPUSER` | varchar |  | Bulut yedekleme kullanıcısı * |
| `LDBBACKUPUSERPASS` | varchar |  | Bulut yedekleme parolası * |
| `LDBBACKUPDOMAIN` | varchar |  | Bulut yedekleme alan adı * |
| `LDBBACKUPDOMAINIP` | varchar |  | Bulut yedekleme alan adı IP adresi * |
| `LDBBACKUPDATASETID` | varchar |  | Bulut yedekleme veri kümesi kimliği * |
| `LDBBACKUPDATASETNAME` | varchar |  | Bulut yedekleme veri kümesi adı * |
| `LDBBACKUPEXECAVREG` | smallint |  | Bulut yedekleme çalıştırma kaydı * |
| `LDBBACKUPWEBSRVURL` | varchar |  | Bulut yedekleme web servis adresi * |
| `LDBBACKUPREPORTLINK` | varchar |  | Bulut yedekleme rapor bağlantısı * |
| `TIGERHR` | smallint |  | Tiger HR kullanımı * |
| `MAXDOPNR` | smallint |  | Azami paralel işlem sayısı (MAXDOP) * |
| `LICCHECKDATE` | datetime |  | Lisans kontrol tarihi * |
| `TIGERHRABSENCE` | smallint |  | Tiger HR izin kullanımı * |
| `EBOOKVERS` | int |  | e-Defter sürümü * |
| `EBEYANNAMEVERS` | int |  | e-Beyanname sürümü * |

## L_CAPIUPDATE

Güncelleme zamanı *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `HR` | smallint |  | Saat * |
| `MIN_` | smallint |  | Dakika * |
| `SEC` | smallint |  | Saniye * |
| `MSEC` | smallint |  | Milisaniye * |
| `UPDATES` | varchar |  | Güncellemeler * |

**İndeksler:** `UPDATES`

## L_CDBTMP

Geçici sistem kayıtları (iç kullanım) ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel adres |
| `MODULE_` | int |  | İç kullanım |
| `INFOTYPE` | smallint |  | İç kullanım |
| `OBJID` | int |  | İç kullanım |
| `INSTID` | int |  | İç kullanım |
| `LDATA` | image |  | İç kullanım |

**İndeksler:** `MODULE_` + `INFOTYPE` + `OBJID` + `INSTID`; `LREF`

## L_USERWINPREF

Kullanıcı pencere tercihleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `FORMID` | smallint |  | Form kimliği * |
| `TYP` | smallint |  | Tür |

**İndeksler:** `USERNR` + `FORMID` + `TYP`

## L_USERCOM

Kullanıcılar arası iletişim istekleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SENDERUSERNR` | smallint |  | Gönderen kullanıcı numarası * |
| `RECEIVERUSERNR` | smallint |  | Alıcı kullanıcı numarası * |
| `COMTYPE` | smallint |  | İletişim türü * |
| `STATUS` | smallint |  | Durum |
| `REQUESTDATE` | varchar |  | İstek tarihi * |
| `STARTDATE` | varchar |  | Başlangıç tarihi |
| `CONFIRMDATE` | varchar |  | Onay tarihi * |
| `INFO` | varchar |  | Bilgi * |

## L_USERBLOBTABLE

Kullanıcıya ait ikili veriler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `TYP` | smallint |  | Tür |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `USERNR`

## L_BRWSSTAT

Liste ekranı durumları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OWNER` | smallint |  | Sahibi * |
| `BRWNR` | smallint |  | Liste ekranı numarası * |
| `DOCTYPE` | smallint |  | Belge türü |
| `ACTIVATED` | smallint |  | Etkin * |
| `CURREF` | int |  | Seçili kaydın referansı * |
| `IDXNR` | smallint |  | Sıralama indeksi numarası * |
| `STATTYPE` | smallint |  | Durum türü * |

**İndeksler:** `OWNER` + `BRWNR`

## L_STATUSINFO

Durum bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `INFOTYP` | smallint |  | Bilgi türü * |
| `NR` | smallint |  | Numara * |
| `DESCRIPTION` | varchar |  | Açıklama |
| `FROMWHERE` | smallint |  | Kaynağı |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `INFOTYP` + `NR` + `FROMWHERE`

## L_ADLOGS

Active Directory logları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ADUSER` | varchar |  | Active Directory kullanıcısı * |
| `ADDATE` | varchar |  | Tarih * |
| `ADTIME` | varchar |  | Saat * |
| `ADMSG` | varchar |  | Mesaj * |
| `ADINFO` | varchar |  | Bilgi * |

## L_LNGEXCLS

Dil karşılığı kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCID` | int |  | Doküman kimliği * |
| `DOCREF` | int |  | Belge referansı |
| `FIELDID` | int |  | Alan kimliği * |
| `LANGID` | smallint |  | Dil kimliği * |
| `FIELDCONT` | varchar |  | Alan içeriği * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `DOCID` + `DOCREF` + `FIELDID` + `LANGID`

## L_ORGDEFS

Organizasyon şeması tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CHARTID` | int |  | Organizasyon şeması kimliği * |
| `REVDATE` | datetime |  | Geçerlilik/revizyon tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `CODE` | varchar |  | Kod |
| `EXP` | varchar |  | Açıklama * |
| `GROUPING` | smallint |  | Gruplama * |

**İndeksler:** `CODE` + `REVDATE`; `CHARTID` + `REVDATE`

## L_ORGDOC

Organizasyon dokümanları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt referansı |
| `INFOTYP` | smallint |  | Bilgi türü * |
| `INFOREF` | int |  | Bilgi kaydı referansı * |
| `DOCTYP` | int |  | Doküman türü * |
| `DOCNR` | int |  | Doküman numarası * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `LREF`; `INFOTYP` + `INFOREF` + `DOCTYP` + `DOCNR`

## L_POSDEFS

Organizasyon şeması pozisyonları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CHARTREF` | int |  | Organizasyon şeması referansı * |
| `WORKID` | int |  | Pozisyon kimliği * |
| `UPID` | int |  | Üst pozisyon kimliği * |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `DEPTNR` | smallint |  | Bölüm numarası * |
| `CODE` | varchar |  | Kod |
| `EXP` | varchar |  | Açıklama * |
| `UNITNR` | smallint |  | Birim Numarası |
| `ASSISTANT` | smallint |  | Yardımcı pozisyon * |
| `EXPCENTER` | varchar |  | Masraf merkezi * |

**İndeksler:** `CHARTREF` + `WORKID`; `CHARTREF` + `UPID` + `CODE`

## LG_XXX_LNOPASGN

Reçete satırı ve operasyon eşleşmeleri ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `BOMLINEREF` | int |  | Ürün Reçetesi Satırı referansı |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `ROUTLINEREF` | int |  | Üretim rota satırı referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `UOMREF` | int |  | Birim referansı |
| `AMOUNT` | float |  | Miktar |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `BOMREVREF` + `BOMLINEREF` + `LOGICALREF`; `ROUTLINEREF` + `BOMLINEREF`; `LOGICALREF` + `BOMREVREF`
