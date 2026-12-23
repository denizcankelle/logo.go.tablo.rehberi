# İş Akışı Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_WORKFLOWCARD`](#lg_xxx_workflowcard) | İş akış kartları * | 40 |
| [`LG_XXX_WORKFLOWLINE`](#lg_xxx_workflowline) | İş akış satırları * | 28 |
| [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) | İş akış rolleri * | 21 |
| [`LG_XXX_WFLOWROLELN`](#lg_xxx_wflowroleln) | İş akış rolündeki kullanıcılar * | 5 |
| [`LG_XXX_WFTASK`](#lg_xxx_wftask) | İş akış görevleri * | 99 |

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

**İndeksler:** `CODE`; `USERNR`
