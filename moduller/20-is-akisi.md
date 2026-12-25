# İş Akışı, Onay ve Zamanlanmış Görev Modülü

[← Ana sayfa](../README.md) · 12 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_WORKFLOWCARD`](#lg_xxx_workflowcard) | İş akış kartları * | 40 |
| [`LG_XXX_WORKFLOWLINE`](#lg_xxx_workflowline) | İş akış satırları * | 28 |
| [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) | İş akış rolleri * | 21 |
| [`LG_XXX_WFLOWROLELN`](#lg_xxx_wflowroleln) | İş akış rolündeki kullanıcılar * | 5 |
| [`LG_XXX_WFTASK`](#lg_xxx_wftask) | İş akış görevleri * | 99 |
| [`LG_XXX_WFTASKPER`](#lg_xxx_wftaskper) | Periyodik görev tanımları * | 7 |
| [`LG_XXX_XX_APPROVAL`](#lg_xxx_xx_approval) | Onay kayıtları * | 92 |
| [`LG_XXX_XX_APPROVERS`](#lg_xxx_xx_approvers) | Onaylayanlar * | 8 |
| [`LG_XXX_XX_APPROVE`](#lg_xxx_xx_approve) | Dönem/işyeri onayları * | 6 |
| [`LG_XXX_APPROVEUSER`](#lg_xxx_approveuser) | Kayıtları onaylayacak kullanıcılar * | 8 |
| [`LG_XXX_TSKSHELN`](#lg_xxx_tsksheln) | Zamanlanmış görev satırları * | 12 |
| [`L_TSPROPS`](#l_tsprops) | Zamanlanmış görev rapor ayarları * | 8 |

## LG_XXX_WORKFLOWCARD

İş akış kartları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 25 | Kod * |
| `NAME` | varchar | 51 | Adı * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `WORKPLACE` | int |  | İşyeri * |
| `ACTIONTYPE` | smallint |  | Hareket * |
| `ACTIVE` | smallint |  | Kullanımda / Kullanım Dışı * |
| `PRIORITY` | smallint |  | Öncelik * |
| `WFUSERNR` | smallint |  | Kullanıcı numarası * |
| `WFROLEREF` | int |  | İş Akışı Rolü referansı * |
| `CONDITION` | varchar | 251 | Koşul * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `NEXTWFREF` | int |  | Sonraki iş akışı referansı * |
| `STATUSGRPA` | smallint |  | Statü grubu A * |
| `STATUSGRPB` | smallint |  | Statü grubu B * |
| `STATUSGRPC` | smallint |  | Statü grubu C * |
| `STATUSGRPD` | smallint |  | Statü grubu D * |
| `STATUSGRPE` | smallint |  | Statü grubu E * |
| `STATUSGRPF` | smallint |  | Statü grubu F * |
| `CARDTYPE` | smallint |  | Kart Türü * |
| `MODULE_` | smallint |  | Modül * |
| `PROCTYPE` | smallint |  | İşlem türü * |
| `MSGTEMPREF` | int |  | Mesaj şablonu referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WFROLEREF` | [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) |  |

**İndeksler:** `CODE` + `CARDTYPE`; `ACTIVE` + `CODE` + `CARDTYPE`


## LG_XXX_WORKFLOWLINE

İş akış satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `WFCARDREF` | int |  | İş akışı referansı * |
| `LINENR` | smallint |  | Satır Numarası * |
| `LEVEL_` | smallint |  | Seviye * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
| `ROLEREF` | int |  | İş Akışı Rolü referansı * |
| `INFORM` | smallint |  | Bilgilendirilecek * |
| `TASKTIMEAMNT` | float |  | Görev süresi * |
| `TASKTIMEUNIT` | smallint |  | Zaman birimi * |
| `DELAYSTATUS` | smallint |  | Gecikme Durumu * |
| `SENDWARN` | smallint |  | Uyar * |
| `WARNTYPE` | smallint |  | Uyarı tipi * |
| `WARNUSERNR` | smallint |  | Uyarılacak kullanıcı sayısı * |
| `WARNROLEREF` | int |  | İş Akışı Rolü referansı * |
| `CONDITION` | varchar | 251 | Koşul * |
| `TASKTYPE` | smallint |  | Görev tipi * |
| `TASKDEF` | varchar | 251 | Görev Tanımı * |
| `PROCESSTYPE` | smallint |  | Hareket türü * |
| `REMINDER` | smallint |  | Hatırlatma * |
| `BMAILTO` | varchar |  | E-posta alıcısı * |
| `BMAILCC` | varchar |  | E-posta bilgi (CC) * |
| `BMAILBCC` | varchar |  | E-posta gizli bilgi (BCC) * |
| `IMPORTANCE` | smallint |  | Öncelik derecesi * |
| `NOTIFICATION` | smallint |  | Bildirim * |
| `EMAIL` | smallint |  | E-posta * |
| `SMS` | smallint |  | SMS * |
| `MSGTEMPREF` | int |  | Mesaj şablonu referansı * |
| `MOBILE` | smallint |  | Mobil * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WFCARDREF` | [`LG_XXX_WORKFLOWCARD`](#lg_xxx_workflowcard) |  |
| `ROLEREF` | [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) |  |
| `WARNROLEREF` | [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) |  |


## LG_XXX_WFLOWROLE

İş akış rolleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 25 | Kod * |
| `NAME` | varchar | 51 | Açıklama * |
| `SPECODE` | varchar | 11 | Özel kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `CARDTYPE` | smallint |  | Kart Türü * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE` + `CARDTYPE`; `NAME`


## LG_XXX_WFLOWROLELN

İş akış rolündeki kullanıcılar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LINENR` | smallint |  | Satır Numarası * |
| `WFROLEREF` | int |  | İş Akışı Rolü referansı * |
| `WFUSERNR` | smallint |  | Kullanıcı numarası * |
| `WFGRPNR` | smallint |  | İş akışı grup numarası * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WFROLEREF` | [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) |  |

**İndeksler:** `WFROLEREF`


## LG_XXX_WFTASK

İş akış görevleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar |  | Kod * |
| `WFCARDREF` | int |  | İş akış kartı referansı * |
| `WFLINEREF` | int |  | İş akış satırı referansı * |
| `LEVEL_` | smallint |  | Seviye * |
| `TASKDEF` | varchar |  | Görev Tanımı * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `BEGTIME` | int |  | Başlangıç saati * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `ENDTIME` | int |  | Bitiş saati * |
| `STATUS` | smallint |  | Durum * |
| `COMPLETEDPER` | smallint |  | Tamamlanma yüzdesi * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
| `WFROLEREF` | int |  | İş Akışı Rolü referansı * |
| `TASKTYPE` | smallint |  | Görev tipi * |
| `PROCESSTYPE` | smallint |  | Hareket türü * |
| `PERTASKREF` | int |  | Periyodik görev referansı * |
| `REMINDCOUNT` | int |  | Hatırlatma sayısı * |
| `REMINDER` | smallint |  | Hatırlatma * |
| `REMINDDATE` | datetime |  | Hatırlatma tarihi * |
| `REMINDTIME` | int |  | Hatırlatma saati * |
| `REMINDDAY` | smallint |  | Hatırlatma günü * |
| `REMINDMINUTE` | smallint |  | Hatırlatma dakikası * |
| `DEFINITION_` | varchar |  | Açıklama * |
| `WORKPLACETYPE` | int |  | İşyeri türü * |
| `RECORDREF` | int |  | Kayıt referansı * |
| `RECORDPERIOD` | smallint |  | Kayıt dönemi * |
| `PARENTTASKREF` | int |  | Üst görev referansı * |
| `RECORDCUROP` | smallint |  | Kaydın geçerli işlemi * |
| `APPROVESTAT` | smallint |  | Onay durumu * |
| `WARNED` | smallint |  | Uyarıldı * |
| `TASKGRPNR` | smallint |  | Görev grubu numarası * |
| `ACTENDDATE` | datetime |  | Gerçekleşen Bitiş Tarihi * |
| `ACTENDTIME` | int |  | Gerçekleşen Bitiş Zamanı * |
| `DELAYSTATUS` | smallint |  | Gecikme Durumu * |
| `SENDWARN` | smallint |  | Uyar * |
| `WARNTYPE` | smallint |  | Uyarı tipi * |
| `WARNUSERNR` | smallint |  | Uyarılacak kullanıcı numarası * |
| `WARNROLEREF` | int |  | İş Akışı Rolü referansı * |
| `WARNSENDED` | smallint |  | Uyarı gönderildi * |
| `BEGINMAILGROUP` | varchar |  | Başlangıç e-posta grubu * |
| `ENDMAILGROUP` | varchar |  | Bitiş e-posta grubu * |
| `BEGINALERT` | smallint |  | Başlangıçta uyar * |
| `ENDALERT` | smallint |  | Bitişte uyar * |
| `REPEATTYPE` | smallint |  | Tekrar türü * |
| `REPDATE` | datetime |  | Tekrar tarihi * |
| `REPTIME` | int |  | Tekrar saati * |
| `REPMONTH` | smallint |  | Tekrar ayı * |
| `REPDAY36` | smallint |  | Tekrar günü 36 * |
| `REPDAY7` | smallint |  | Tekrar günü 7 * |
| `REPDAY6` | smallint |  | Tekrar günü 6 * |
| `REPYEARSPIN` | smallint |  | Tekrar aralığı (yıl) * |
| `REPMONTHSPIN` | smallint |  | Tekrar aralığı (ay) * |
| `REPDAYSPIN` | smallint |  | Tekrar aralığı (gün) * |
| `REPHOURSPIN` | smallint |  | Tekrar aralığı (saat) * |
| `REPMINSPIN` | smallint |  | Tekrar aralığı (dakika) * |
| `BEGINREPEATINGTIME` | int |  | Tekrar başlangıç saati * |
| `BEGINREPEATINGDATE` | datetime |  | Tekrar başlangıç tarihi * |
| `ENDREPEATINGTYPE` | smallint |  | Tekrar bitiş türü * |
| `ENDREPEATINGDATE` | datetime |  | Tekrar bitiş tarihi * |
| `ENDREPEATINGTIME` | int |  | Tekrar bitiş saati * |
| `ENDREPEATINGCOUNT` | smallint |  | Tekrar sayısı * |
| `PRIORITY` | smallint |  | Öncelik * |
| `TASKPARAMS` | int |  | Görev parametreleri * |
| `WAITTIME` | smallint |  | Bekleme süresi * |
| `CARDTYPE` | smallint |  | Kart Türü * |
| `BMAILTO` | varchar |  | E-posta alıcısı * |
| `BMAILCC` | varchar |  | E-posta bilgi (CC) * |
| `BMAILBCC` | varchar |  | E-posta gizli bilgi (BCC) * |
| `BMAILUSER` | varchar |  | Başlangıç e-postası kullanıcıları * |
| `BMAILROLE` | varchar |  | Başlangıç e-postası rolleri * |
| `EMAILTO` | varchar |  | E-posta alıcısı * |
| `EMAILCC` | varchar |  | E-posta bilgi (CC) * |
| `EMAILBCC` | varchar |  | E-posta gizli bilgi (BCC) * |
| `EMAILROLE` | varchar |  | Bitiş e-postası rolleri * |
| `EMAILUSER` | varchar |  | Bitiş e-postası kullanıcıları * |
| `MAILTYPE` | smallint |  | E-posta türü * |
| `ISSMS` | smallint |  | SMS gönder * |
| `SENDMAILREPORT` | smallint |  | Raporu e-postayla gönder * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `USESMS` | smallint |  | SMS kullan * |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) * |
| `BEGTOTAL` | float |  | Başlangıç toplamı * |
| `ENDTOTAL` | float |  | Bitiş toplamı * |
| `PAYMENTS` | int |  | Ödemeler * |
| `ARRIVALS` | int |  | Gelişler * |
| `COLLECTIONS` | int |  | Tahsilatlar * |
| `PROCUREMENTS` | int |  | Temin işlemleri * |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |

**İndeksler:** `CODE`; `USERNR`


## LG_XXX_WFTASKPER

Periyodik görev tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PERIODTYPE` | smallint |  | Dönem türü * |
| `PERIOD` | smallint |  | Periyot * |
| `WEEKDAYS` | smallint |  | Haftanın günleri * |
| `MONTHDAYS` | smallint |  | Ayın günleri * |
| `PERIODENDDATE` | datetime |  | Periyot kapanış tarihi * |
| `NONWORKDAYS` | smallint |  | Çalışılmayan günler * |


## LG_XXX_XX_APPROVAL

Onay kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DOCNR` | varchar |  | Doküman numarası * |
| `GENEXP` | varchar |  | Genel açıklama * |
| `DATE_` | datetime |  | Tarih * |
| `RECTYPE` | smallint |  | Kayıt türü * |
| `STATUS` | smallint |  | Durum * |
| `APPROVED` | smallint |  | Onay Bilgisi * |
| `TRANSREF` | int |  | Hareket referansı * |
| `LINECOUNT` | smallint |  | Satır sayısı * |
| `SENDER` | varchar |  | Gönderen * |
| `EXPLAIN` | varchar |  | Açıklama * |
| `FILENAME` | varchar |  | Dosya adı * |
| `TRCODE` | smallint |  | Hareket türü * |
| `DOCREF` | int |  | Belge referansı * |
| `ATTRIBUTE` | smallint |  | Öznitelik * |
| `ERRORCODE` | smallint |  | Hata kodu * |
| `TIME` | int |  | Zaman * |
| `SCROSS` | smallint |  | Çapraz imza işareti * |
| `SUBTYPE` | smallint |  | Alt tür * |
| `DECRYPTED` | smallint |  | Şifresi çözüldü * |
| `APPROVERGROUPREF` | int |  | Onaylayan grubu referansı * |
| `CUSTOMDATA1` | varchar |  | Özel veri 1 * |
| `CUSTOMDATA2` | varchar |  | Özel veri 2 * |
| `CUSTOMDATA3` | varchar |  | Özel veri 3 * |
| `CUSTOMDATA4` | varchar |  | Özel veri 4 * |
| `PLUGID` | smallint |  | Eklenti kimliği * |
| `AUTOPACKREF` | int |  | Otomatik paket referansı * |
| `OPTYPE` | smallint |  | 0: Ekleme 1: Güncelleme 2: Silme * |
| `DISPCOLOR` | smallint |  | Görüntüleme rengi * |
| `ARPREF` | int |  | Cari Hesap referansı * |
| `ENVELOPETYPE` | smallint |  | Zarf türü * |
| `CONFIRMRES` | smallint |  | Onay sonucu * |
| `PROFILEID` | smallint |  | e-Belge senaryosu (profil) * |
| `ENVELOPEREF` | int |  | Zarf referansı * |
| `RESPCODE` | smallint |  | Yanıt kodu * |
| `READFLAG` | smallint |  | Okundu işareti * |
| `GBLABEL` | varchar |  | Gönderici birim etiketi (GB) * |
| `PKLABEL` | varchar |  | Posta kutusu etiketi (PK) * |
| `APPRFLOWSTAT` | smallint |  | Onay akışı durumu * |
| `APPRFLOWGRP` | smallint |  | Onay akışı grubu * |
| `DOCDATE` | datetime |  | Belge tarihi * |
| `DOCTOTAL` | float |  | Belge toplamı * |
| `DOCEXPLAIN` | varchar |  | Belge açıklaması * |
| `APPRFLOWACTION` | smallint |  | Onay akışı işlemi * |
| `RESPONSECODE` | smallint |  | Yanıt kodu * |
| `RESPONSEDESC` | varchar |  | Yanıt açıklaması * |
| `ENVELOPEID` | varchar |  | Zarf kimliği * |
| `REFERENCEID` | varchar |  | Referans kimliği * |
| `SENDERTITLE` | varchar |  | Gönderici unvanı * |
| `RESPONSESTATUS` | smallint |  | Yanıt durumu * |
| `DESPMATCHINGSTAT` | smallint |  | İrsaliye eşleştirme durumu * |
| `EMAILCOUNT` | smallint |  | E-posta gönderim sayısı * |
| `SERVERREF` | int |  | Sunucu kaydı referansı * |
| `PRINTCOUNT` | int |  | Yazdırma sayısı * |
| `BRANCH` | smallint |  | İşyeri * |
| `DATATYPE` | smallint |  | Veri türü * |
| `DATASIZE` | int |  | Veri boyutu * |
| `EARCREPREF` | int |  | e-Arşiv raporu referansı * |
| `OTHERWORKSP` | smallint |  | Diğer çalışma alanı * |
| `GIBRESPONSE` | smallint |  | GİB yanıtı * |
| `RCVRESPONSE` | smallint |  | Alıcı yanıtı * |
| `LIFECYCLE` | smallint |  | Belge yaşam döngüsü * |
| `CURRENTDATE` | datetime |  | İşlem tarihi * |
| `CURRENTTIME` | int |  | İşlem saati * |
| `CYPHCODE` | varchar |  | Yetki Kodu * |
| `EARCSENDMOD` | smallint |  | e-Arşiv gönderim şekli * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `DOCTAXTOTAL` | float |  | Belge vergi toplamı * |
| `DOCTAXEXCLUSIVETOTAL` | float |  | Belge vergisiz toplamı * |
| `DOCCURRENCY` | varchar |  | Belge dövizi * |
| `SECONDKEY` | varchar |  | İkinci anahtar * |
| `SENDDATE` | datetime |  | Gönderim tarihi * |
| `REPORTNO` | varchar |  | Rapor numarası * |
| `REPORTSTAT` | smallint |  | Rapor durumu * |
| `REPORTSTATDESC` | varchar |  | Rapor durum açıklaması * |
| `GENEXP2` | varchar |  | Genel açıklama 2 * |
| `EDESPUSERTYP` | smallint |  | e-İrsaliye kullanıcı türü * |
| `CLRETAILDEF` | varchar |  | Perakende müşteri unvanı * |
| `CLRETAILVKN` | varchar |  | Perakende müşteri vergi/kimlik numarası * |
| `CLRETAILEMAIL` | varchar |  | Perakende müşteri e-postası * |
| `DESPSHIPDATE` | datetime |  | Sevk tarihi * |
| `DESPSHIPTIME` | int |  | Sevk saati * |
| `APPROVERUSER` | varchar |  | Onaylayan kullanıcı * |
| `USERNAME` | varchar |  | Kullanıcı adı * |
| `EDOCTYPE` | smallint |  | e-Belge türü * |
| `DOCTOTALLOCAL` | float |  | Belge toplamı (yerel para) * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `FACTORY` | smallint |  | Fabrika * |
| `WAREHOUSE` | smallint |  | Ambar * |
| `TEMPCODE` | varchar |  | Şablon kodu * |
| `EINVOICETYP` | smallint |  | e-Fatura türü * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `RECTYPE` + `FILENAME`; `RECTYPE` + `TRCODE`; `CUSTOMDATA1`; `CUSTOMDATA2`; `OPTYPE` + `STATUS`; `RECTYPE` + `STATUS` + `OPTYPE`; `FILENAME`; `OPTYPE` + `FILENAME` + `ENVELOPEID`; `ENVELOPEREF`; `DOCNR`; `TRANSREF`; `CURRENTDATE`


## LG_XXX_XX_APPROVERS

Onaylayanlar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `APPROVALREF` | int |  | Onay kaydı referansı * |
| `USERNAME` | varchar |  | Kullanıcı adı * |
| `EXPLAIN` | varchar |  | Açıklama * |
| `STATUS` | smallint |  | Durum * |
| `DATE_` | datetime |  | Tarih * |
| `TIME_` | int |  | Zaman * |
| `USERID` | int |  | Kullanıcı kimliği * |

**İndeksler:** `APPROVALREF` + `USERID`


## LG_XXX_XX_APPROVE

Dönem/işyeri onayları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `BRANCHNR` | smallint |  | İşyeri numarası * |
| `MODNR` | smallint |  | Modül numarası * |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi * |
| `USERTYPE` | smallint |  | Kullanıcı türü * |
| `USERNR` | smallint |  | Kullanıcı numarası * |

**İndeksler:** `BRANCHNR` + `MODNR`; `MODNR` + `APPROVEDATE`


## LG_XXX_APPROVEUSER

Kayıtları onaylayacak kullanıcılar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `RECORDREF` | int |  | Kayıt referansı * |
| `RECORDTYPE` | smallint |  | Kayıt türü * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
| `STATUS` | smallint |  | Durum * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`


## LG_XXX_TSKSHELN

Zamanlanmış görev satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TSLEVEL` | smallint |  | Görev seviyesi * |
| `TSPROCESSNAME` | varchar |  | Süreç adı * |
| `TSPROCESSID` | int |  | Süreç kimliği * |
| `TSPARAMS` | varchar |  | Görev parametreleri * |
| `TSWAITTIME` | smallint |  | Bekleme süresi * |
| `TSBEGINALERT` | smallint |  | Başlangıçta uyar * |
| `TSENDALERT` | smallint |  | Bitişte uyar * |
| `LINENR` | smallint |  | Satır numarası * |
| `TASKREF` | int |  | Görev referansı * |
| `OLDTASK` | varchar |  | Önceki görev * |
| `APPROXTIME` | varchar |  | Yaklaşık süre * |

**İndeksler:** `TASKREF` + `LINENR` + `LOGICALREF`


## L_TSPROPS

Zamanlanmış görev rapor ayarları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TSID` | varchar |  | Zamanlanmış görev kimliği * |
| `USECUSTOMDIR` | smallint |  | Özel klasör kullan * |
| `USEREPORTNAME` | smallint |  | Rapor adını kullan * |
| `CUSTOMDIR` | varchar |  | Özel klasör * |
| `REPORTNAME` | varchar |  | Rapor adı * |
| `FIRMNR` | smallint |  | Firma Numarası * |
| `USERNR` | smallint |  | Kullanıcı numarası * |
