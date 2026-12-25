# Bordro ve İnsan Kaynakları (Bordro Plus) Modülü

[← Ana sayfa](../README.md) · 110 tablo

Bu tablolar ayrı bir ürün olan Logo Bordro Plus ile gelir; ayrı bir veritabanında da durabilir. `XXX` firma numarasıdır. Logo bu ürünü GO 3 ve Tiger ile birlikte çalışacak şekilde sunar. Eğitim, performans, kariyer, iş tanımı ve borç tablolarının alanları Logo'nun 2012 tarihli veri aktarım belgesinden alındı; bu listeler eksiksiz değildir.

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LH_XXX_PERSON`](#lh_xxx_person) | Personel sicil kartları ‡ | 24 |
| [`LH_XXX_PNTCARD`](#lh_xxx_pntcard) | Puantaj kartları: personelin bir dönemdeki bordro sonucu ‡ | 48 |
| [`LH_XXX_PNTLINE`](#lh_xxx_pntline) | Puantaj satırları: mesai, ek ödeme, kesinti ve yasal kesintiler ‡ | 10 |
| [`LH_XXX_ASSIGN`](#lh_xxx_assign) | Personel görev ve ücret atamaları ‡ | 6 |
| [`LH_XXX_PERFIN`](#lh_xxx_perfin) | Personelin mali bilgileri (banka, IBAN, SGK durumu) ‡ | 5 |
| [`LH_XXX_PERIDINF`](#lh_xxx_peridinf) | Personelin nüfus cüzdanı bilgileri ‡ | 23 |
| [`LH_XXX_FAMILY`](#lh_xxx_family) | Personelin aile bireyleri ‡ | 5 |
| [`LH_XXX_CONTACT`](#lh_xxx_contact) | İletişim bilgileri (adres, telefon) ‡ | 3 |
| [`LH_XXX_ROLLPAR`](#lh_xxx_rollpar) | Bordro parametreleri ‡ | 1 |
| [`LH_XXX_LAWPAR`](#lh_xxx_lawpar) | Kanun parametreleri (dönem dönem geçerli yasal oran ve tutarlar) ‡ | 2 |
| [`LH_XXX_TYPEDEF`](#lh_xxx_typedef) | Tür tanımları ‡ | 7 |
| [`LH_XXX_LAWCHG`](#lh_xxx_lawchg) | Personelin tabi olduğu kanun ve teşvik değişiklikleri ‡ | 3 |
| [`LH_XXX_QUALFDEF`](#lh_xxx_qualfdef) | Nitelik tanımları ‡ | 3 |
| [`LH_XXX_EDOCMLIST`](#lh_xxx_edocmlist) | Muhtasar ve prim hizmet beyannamesi çalışan listesi ‡ | 28 |
| [`LH_XXX_UNIONDEF`](#lh_xxx_uniondef) | Sendika tanımları ‡ | 1 |
| [`LH_XXX_PAYELEM`](#lh_xxx_payelem) | Genel çalışma parametreleri ‡ | 0 |
| [`LH_XXX_FIRMPAR`](#lh_xxx_firmpar) | Kurum çalışma parametreleri ‡ | 0 |
| [`LH_XXX_WORKFLAG`](#lh_xxx_workflag) | Mesai türlerinin bağlantıları ‡ | 0 |
| [`LH_XXX_USERTAB`](#lh_xxx_usertab) | Kullanıcı ve kanun parametre tabloları ‡ | 0 |
| [`LH_XXX_DEFAULT`](#lh_xxx_default) | Öndeğer tanımları ‡ | 0 |
| [`LH_XXX_QCODE`](#lh_xxx_qcode) | Kullanıcı tanımlı kodlar ‡ | 0 |
| [`LH_XXX_PERHIST`](#lh_xxx_perhist) | Sicil tarihçesi ‡ | 0 |
| [`LH_XXX_PEREXPR`](#lh_xxx_perexpr) | Personelin iş deneyimleri ‡ | 0 |
| [`LH_XXX_PWORKFLG`](#lh_xxx_pworkflg) | Personelin ödeme ve kesinti bağlantıları ‡ | 0 |
| [`LH_XXX_HEALTH`](#lh_xxx_health) | Sağlık hareketleri ‡ | 0 |
| [`LH_XXX_RELATION`](#lh_xxx_relation) | Personel yakınlık ilişkileri ‡ | 0 |
| [`LH_XXX_TRANS`](#lh_xxx_trans) | TTF satırları ‡ | 0 |
| [`LH_XXX_PERJOBD`](#lh_xxx_perjobd) | Personel iş tanımları ‡ | 0 |
| [`LH_XXX_PERQUALF`](#lh_xxx_perqualf) | Personelin nitelikleri ‡ | 4 |
| [`LH_XXX_PERFIXR`](#lh_xxx_perfixr) | Personele verilen demirbaşlar ‡ | 0 |
| [`LH_XXX_PERSPECD`](#lh_xxx_perspecd) | Personelin özel günleri ‡ | 0 |
| [`LH_XXX_PNTTEMP`](#lh_xxx_pnttemp) | Puantaj hesaplama şablonları ‡ | 0 |
| [`LH_XXX_PNTDEFS`](#lh_xxx_pntdefs) | Puantaj öndeğerleri ‡ | 6 |
| [`LH_XXX_PDEFLINE`](#lh_xxx_pdefline) | Puantaj öndeğer satırları ‡ | 10 |
| [`LH_XXX_PAYPERD`](#lh_xxx_payperd) | Bordro dönemleri ‡ | 0 |
| [`LH_XXX_PERDPAYM`](#lh_xxx_perdpaym) | Dönem ödemeleri ‡ | 0 |
| [`LH_XXX_LOANDEF`](#lh_xxx_loandef) | Borç tanımları ‡ | 1 |
| [`LH_XXX_PERLOAN`](#lh_xxx_perloan) | Personel borç takip kayıtları ‡ | 12 |
| [`LH_XXX_JOBDESC`](#lh_xxx_jobdesc) | İş tanımları ‡ | 4 |
| [`LH_XXX_JOBDLINE`](#lh_xxx_jobdline) | İş tanımı satırları ‡ | 11 |
| [`LH_XXX_POSJOBDL`](#lh_xxx_posjobdl) | Pozisyonların iş tanımları ‡ | 0 |
| [`LH_XXX_RANKDEF`](#lh_xxx_rankdef) | Derece ve basamak tanımları ‡ | 2 |
| [`LH_XXX_STAFF`](#lh_xxx_staff) | Kadro tanımları ‡ | 0 |
| [`LH_XXX_CARPLANS`](#lh_xxx_carplans) | Kariyer planları ‡ | 4 |
| [`LH_XXX_PERFDEF`](#lh_xxx_perfdef) | Performans tanımları ‡ | 7 |
| [`LH_XXX_PERFPERD`](#lh_xxx_perfperd) | Dönemsel performans değerlendirmeleri ‡ | 11 |
| [`LH_XXX_PERFLN`](#lh_xxx_perfln) | Performans değerlendirme satırları ‡ | 13 |
| [`LH_XXX_EDUCDEF`](#lh_xxx_educdef) | Eğitim tanımları ‡ | 3 |
| [`LH_XXX_EDUCPLAN`](#lh_xxx_educplan) | Eğitim planı detay satırları ‡ | 8 |
| [`LH_XXX_EDUCPRE`](#lh_xxx_educpre) | Eğitim önkoşulları ‡ | 0 |
| [`LH_XXX_EDUCREG`](#lh_xxx_educreg) | Eğitim kayıtları ‡ | 4 |
| [`LH_XXX_PEREDUC`](#lh_xxx_pereduc) | Personelin eğitim kayıtları ‡ | 8 |
| [`LH_XXX_EDUCEVAL`](#lh_xxx_educeval) | Eğitim değerlendirmeleri ‡ | 10 |
| [`LH_XXX_INSTDEF`](#lh_xxx_instdef) | Eğitmen tanımları ‡ | 3 |
| [`LH_XXX_EDUCPLC`](#lh_xxx_educplc) | Eğitim yeri tanımları ‡ | 0 |
| [`LH_XXX_EDUCREQ`](#lh_xxx_educreq) | Eğitim talepleri ‡ | 6 |
| [`LH_XXX_EDUCQLF`](#lh_xxx_educqlf) | Eğitimlerin kazandırdığı nitelikler ‡ | 0 |
| [`LH_XXX_REMINDER`](#lh_xxx_reminder) | Hatırlatıcılar ‡ | 0 |
| [`LH_XXX_FIXREG`](#lh_xxx_fixreg) | Demirbaş tanımları ‡ | 0 |
| [`LH_XXX_EXPENSE`](#lh_xxx_expense) | Masraf kayıtları ‡ | 0 |
| [`LH_XXX_SPECDAY`](#lh_xxx_specday) | Özel gün tanımları ‡ | 0 |
| [`LH_XXX_APPRJ`](#lh_xxx_apprj) | İş başvurusu projeleri ‡ | 0 |
| [`LH_XXX_APPRJLN`](#lh_xxx_apprjln) | Başvuru projesi adımları ‡ | 0 |
| [`LH_XXX_APNOTICE`](#lh_xxx_apnotice) | Başvuru ve duyuru planları ‡ | 0 |
| [`LH_XXX_APPWORKS`](#lh_xxx_appworks) | Başvurulan işler ‡ | 0 |
| [`LH_XXX_PERREQ`](#lh_xxx_perreq) | Açık kadro talepleri ‡ | 8 |
| [`LH_XXX_APPRJREQ`](#lh_xxx_apprjreq) | Başvuru projesinin personel ihtiyaçları ‡ | 0 |
| [`LH_XXX_APPNOM`](#lh_xxx_appnom) | Projeye yapılan başvurular ‡ | 0 |
| [`LH_XXX_APPLET`](#lh_xxx_applet) | Kayıtlı mektuplar ‡ | 0 |
| [`LH_XXX_GENINFO`](#lh_xxx_geninfo) | Genel bilgiler ‡ | 0 |
| [`LH_XXX_ERROR`](#lh_xxx_error) | Bakım işlemlerinin hata kayıtları ‡ | 0 |
| [`LH_XXX_EDUCREL`](#lh_xxx_educrel) | Eğitim ilişkileri ‡ | 0 |
| [`LH_XXX_PERDDEF`](#lh_xxx_perddef) | Performans dönemi tanımları ‡ | 0 |
| [`LH_XXX_PERFGRD`](#lh_xxx_perfgrd) | Performans değerlendirme dereceleri ‡ | 6 |
| [`LH_XXX_FISERV`](#lh_xxx_fiserv) | Fiilî ve itibarî hizmet süreleri ‡ | 0 |
| [`LH_XXX_PERAWARD`](#lh_xxx_peraward) | Personel ödül ve cezaları ‡ | 2 |
| [`LH_XXX_PERPAY`](#lh_xxx_perpay) | Personelin ödeme ve kesinti satırları ‡ | 0 |
| [`LH_XXX_STAFFENT`](#lh_xxx_staffent) | Kadro ve pozisyon kartları ‡ | 0 |
| [`LH_XXX_STAFHIST`](#lh_xxx_stafhist) | Kadro ve pozisyon tarihçesi ‡ | 0 |
| [`LH_XXX_PERFTRGT`](#lh_xxx_perftrgt) | Performans hedef grupları ‡ | 0 |
| [`LH_XXX_PNTLNDET`](#lh_xxx_pntlndet) | Puantaj farkı detay satırları ‡ | 0 |
| [`LH_XXX_DIFFCARD`](#lh_xxx_diffcard) | İntibak (fark) kartları ‡ | 0 |
| [`LH_XXX_JOBFAMLY`](#lh_xxx_jobfamly) | İş aileleri ‡ | 0 |
| [`LH_XXX_JOBFAMLN`](#lh_xxx_jobfamln) | İş ailesi üyeleri ‡ | 0 |
| [`LH_XXX_CARMATRX`](#lh_xxx_carmatrx) | Kariyer matrisi ‡ | 0 |
| [`LH_XXX_CPTRGLN`](#lh_xxx_cptrgln) | Kariyer planı hedefleri ‡ | 0 |
| [`LH_XXX_CPINTSLN`](#lh_xxx_cpintsln) | Kariyer planındaki yetkinliklerin başlangıç düzeyleri ‡ | 0 |
| [`LH_XXX_CPEDUCLN`](#lh_xxx_cpeducln) | Kariyer planındaki gelişim faaliyetleri ‡ | 4 |
| [`LH_XXX_CPQLFLN`](#lh_xxx_cpqlfln) | Kariyer planındaki yetkinlik gelişimi ‡ | 8 |
| [`LH_XXX_CPINTLN`](#lh_xxx_cpintln) | Kariyer planı görüşmeleri ‡ | 0 |
| [`LH_XXX_CARSUGS`](#lh_xxx_carsugs) | Kariyer önerileri ‡ | 0 |
| [`LH_XXX_PERFSUM`](#lh_xxx_perfsum) | Performans özet bilgileri ‡ | 0 |
| [`LH_XXX_ACTIVITY`](#lh_xxx_activity) | Aktivite tanımları ‡ | 2 |
| [`LH_XXX_VACGROUP`](#lh_xxx_vacgroup) | İzin grubu tanımları ‡ | 0 |
| [`LH_XXX_VACGRPLN`](#lh_xxx_vacgrpln) | İzin grubu satırları ‡ | 0 |
| [`LH_XXX_CRITCGRP`](#lh_xxx_critcgrp) | Kritik grup tanımları ‡ | 0 |
| [`LH_XXX_CRIGRPLN`](#lh_xxx_crigrpln) | Kritik grup satırları ‡ | 0 |
| [`LH_XXX_TIMEPLAN`](#lh_xxx_timeplan) | Zaman planlama kayıtları ‡ | 3 |
| [`LH_XXX_ACTPLNLN`](#lh_xxx_actplnln) | İzin ve aktivite planı satırları ‡ | 3 |
| [`LH_XXX_VACTRANS`](#lh_xxx_vactrans) | Yıldan yıla devreden izinler ‡ | 0 |
| [`LH_XXX_WORKDAYS`](#lh_xxx_workdays) | Çalışma günleri ‡ | 0 |
| [`LH_XXX_EDUCFIRM`](#lh_xxx_educfirm) | Eğitim kurumları ‡ | 0 |
| [`LH_XXX_APPNTCLN`](#lh_xxx_appntcln) | İş başvurusu görüşme ve test satırları ‡ | 0 |
| [`LH_XXX_WORKCAL`](#lh_xxx_workcal) | Çalışma takvimleri ‡ | 0 |
| [`LH_XXX_WORKCALLN`](#lh_xxx_workcalln) | Çalışma takvimi satırları ‡ | 0 |
| [`LH_XXX_SIMINFO`](#lh_xxx_siminfo) | Sicil emsal bilgileri ‡ | 0 |
| [`LH_XXX_PRJREG`](#lh_xxx_prjreg) | Proje takibi kayıtları ‡ | 0 |
| [`LH_XXX_PRJPLNLN`](#lh_xxx_prjplnln) | Proje aktivite satırları ‡ | 0 |
| [`LH_XXX_RIGHTGRP`](#lh_xxx_rightgrp) | Yetki grubu tanımları ‡ | 0 |
| [`LH_XXX_RIGHTGLN`](#lh_xxx_rightgln) | Yetki grubu satırları ‡ | 0 |

## LH_XXX_PERSON

Personel sicil kartları ‡

**Birincil anahtar:** `LREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt numarası ‡ |
| `CODE` | varchar |  | Sicil numarası ‡ |
| `NAME` | varchar |  | Adı ‡ |
| `SURNAME` | varchar |  | Soyadı ‡ |
| `PREFIX` | - |  | Akademik unvan ‡ |
| `TYP` | smallint |  | Personel durumu (1: Aktif, 2: Eski personel, 3: Başvuru) ‡ |
| `SEX` | smallint |  | Cinsiyet (1: Erkek, 2: Kadın) ‡ |
| `STATUS` | smallint |  | Medeni hâl (1: Bekâr, 2: Evli, 3: Dul) ‡ |
| `EDUCATION` | smallint |  | Eğitim durumu; kodları sürüme göre değişebilir ‡ |
| `BIRTHDATE` | datetime |  | Doğum tarihi ‡ |
| `INDATE` | datetime |  | İşe giriş tarihi ‡ |
| `FIRMINDATE` | datetime |  | Kuruma giriş tarihi ‡ |
| `OUTDATE` | datetime |  | İşten çıkış tarihi ‡ |
| `FIRMNR` | smallint |  | Firma numarası ‡ |
| `DEPTNR` | smallint |  | Bölüm numarası ‡ |
| `UNITNR` | smallint |  | Birim numarası ‡ |
| `SSKNO` | varchar |  | SGK sicil numarası ‡ |
| `TTFNO` | varchar |  | T.C. kimlik numarası ‡ |
| `LOCNR` | smallint |  | İşyeri numarası ‡ |
| `MIDNAME` | varchar |  | İkinci adı ‡ |
| `TITLE` | varchar |  | Unvanı ‡ |
| `APPDATE` | datetime |  | Başvuru tarihi ‡ |
| `SPECODE` | - |  | Özel kod ‡ |
| `SPECIALCODE` | - |  | İkinci özel kod ‡ |

## LH_XXX_PNTCARD

Puantaj kartları: personelin bir dönemdeki bordro sonucu ‡

**Birincil anahtar:** `LREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt numarası ‡ |
| `PERREF` | int |  | Bağlı olduğu personel kaydı (PERSON.LREF) ‡ |
| `PERNAME` | - |  | Personelin adı ve soyadı ‡ |
| `FIRMNR` | smallint |  | Firma numarası ‡ |
| `LOCNR` | smallint |  | İşyeri numarası ‡ |
| `PERDBEG` | datetime |  | Bordro döneminin başlangıç tarihi ‡ |
| `MNR` | - |  | Bordro ayı ‡ |
| `ACTDATE` | datetime |  | İşten çıkış tarihi ‡ |
| `SSKMDAYREASON` | - |  | SGK eksik gün nedeni ‡ |
| `WAGE_WAGE` | - |  | Ücret ‡ |
| `WAGE_CLCTYPE` | smallint |  | Ücretin türü (1: Net, 2: Brüt) ‡ |
| `BALN_GROSSWAGE` | - |  | Brüt ücret ‡ |
| `BALN_DAYGROSSWAGE` | - |  | Günlük brüt ücret ‡ |
| `BALN_HOURGROSSWAGE` | - |  | Saatlik brüt ücret ‡ |
| `BALN_WORKS_PTD` | - |  | Dönemin normal mesai kazançları toplamı ‡ |
| `BALN_ADDWORKS_PTD` | - |  | Dönemin fazla mesai toplamı ‡ |
| `BALN_ADDPAYMS_PTD` | - |  | Dönemin ek ödemeler toplamı ‡ |
| `BALN_PAYMENTS_PTD` | - |  | Dönemin brüt kazançlar toplamı ‡ |
| `BALN_SSKNDAY_PTD` | - |  | Dönemin SGK gün sayısı ‡ |
| `BALN_SSKNBASE_PTD` | - |  | Dönemin SGK matrahı ‡ |
| `BALN_SSKNBASEWG_PTD` | - |  | SGK matrahının ücretten gelen bölümü ‡ |
| `BALN_SSKNBASEAP_PTD` | - |  | SGK matrahının ek ödemelerden gelen bölümü ‡ |
| `BALN_SSKNONTRNSAP_PTD` | - |  | Sonraki aya devretmeyen ek ödemeler toplamı ‡ |
| `BALN_SSKABASE_PTD` | - |  | İş kazası sigortası matrahı ‡ |
| `BALN_SSKADAY_PTD` | - |  | İş kazası sigortası gün sayısı ‡ |
| `BALN_SSKAPRMDIFF` | - |  | İşverenin üstlendiği işçi kaza primi ‡ |
| `BALN_SSKPRIMGOV` | - |  | Hazinenin karşıladığı 5510 prim indirimi ‡ |
| `BALN_SSKPRIMGOVDEPLAW` | - |  | Teşvik kanununa bağlı prim indirimi ‡ |
| `BALN_SSKPRIMUNEMP` | - |  | 4857 sayılı kanuna göre engelli prim indirimi ‡ |
| `BALN_TTFEXCLTOT` | - |  | Bordronun SGK matrahı toplamı ‡ |
| `BALN_TAXNBASE_PTD` | - |  | Dönemin gelir vergisi matrahı ‡ |
| `BALN_TAXNBASE_YTD` | - |  | Yıl başından beri gelir vergisi matrahı ‡ |
| `BALN_TAXNORM` | - |  | Gelir vergisi (asgari geçim indirimi düşülmeden) ‡ |
| `BALN_TAXNORM_YTD` | - |  | Yıl başından beri gelir vergisi ‡ |
| `BALN_TAXFIX` | - |  | Sabit gelir vergisi ‡ |
| `BALN_TAXDISC_PTD` | - |  | Vergi matrahından düşülen işçi kesintileri toplamı ‡ |
| `BALN_MINWAGEDISC` | - |  | Asgari geçim indirimi (AGİ) ‡ |
| `BALN_MINWAGEDISC_PTD` | - |  | Dönemin asgari geçim indirimi (AGİ) ‡ |
| `BALN_STAMP` | - |  | Damga vergisi ‡ |
| `BALN_STAMPBASE_PTD` | - |  | Dönemin damga vergisi matrahı ‡ |
| `BALN_LAWDEDUCTS_PTD` | - |  | Dönemin yasal kesintileri toplamı ‡ |
| `BALN_ADDDDCTEPLE_PTD` | - |  | Dönemin ek kesintiler toplamı (işçi) ‡ |
| `BALN_SECEPLE_PTD` | - |  | SGK kesintilerinin işçi payı toplamı ‡ |
| `BALN_SECEPLR_PTD` | - |  | SGK kesintilerinin işveren payı toplamı ‡ |
| `BALN_AUTOINDPEND_PTD` | - |  | Zorunlu bireysel emeklilik kesintisi ‡ |
| `BALN_ROUNDDIFF_PTD` | - |  | Yuvarlama farkı ‡ |
| `BALN_NETWAGE` | - |  | Net istihkak ‡ |
| `BALN_NETDESERVE` | - |  | Ödenecek net tutar ‡ |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_PNTLINE

Puantaj satırları: mesai, ek ödeme, kesinti ve yasal kesintiler ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PREF` | int |  | Bağlı olduğu puantaj kartı (PNTCARD.LREF) ‡ |
| `PERREF` | int |  | Bağlı olduğu personel kaydı (PERSON.LREF) ‡ |
| `PERDBEG` | datetime |  | Bordro döneminin başlangıç tarihi ‡ |
| `TYP` | smallint |  | Satır türü (0: Toplamlar, 1: Normal mesai, 2: Fazla mesai, 4: Ek ödeme, 5: Ek kesinti, 6: Yasal kesinti) ‡ |
| `NR` | smallint |  | Türün içindeki kalem numarası (normal mesaide 1: Normal gün, 2: Hafta tatili, 3: Genel tatil, 6: Ücretsiz izin, 7: İstirahat; yasal kesintide 4, 5, 7: SGK, 6: İşsizlik, 41-44: Gelir vergisi) ‡ |
| `DAY_` | - |  | Gün ‡ |
| `HOUR_` | - |  | Saat ‡ |
| `GROSSAM` | - |  | Brüt tutar ‡ |
| `NETAM` | - |  | Net tutar; yasal kesintilerde işçi payı ‡ |
| `TAXEXCL` | - |  | Yasal kesintilerde işveren payı ‡ |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PREF` | [`LH_XXX_PNTCARD`](#lh_xxx_pntcard) |  |
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_ASSIGN

Personel görev ve ücret atamaları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERREF` | int |  | Bağlı olduğu personel kaydı (PERSON.LREF) ‡ |
| `TITLE` | varchar |  | Görev unvanı ‡ |
| `WAGE_WAGE` | - |  | Ücret tutarı ‡ |
| `WAGE_CLCTYPE` | smallint |  | Ücretin türü (1: Net, 2: Brüt) ‡ |
| `ENDDATE` | datetime |  | Atamanın bitiş tarihi; geçerli atamada boştur ‡ |
| `MWDISCREF` | - |  | Asgari geçim indirimi tanımının bağlantısı ‡ |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_PERFIN

Personelin mali bilgileri (banka, IBAN, SGK durumu) ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERREF` | int |  | Bağlı olduğu personel kaydı (PERSON.LREF) ‡ |
| `IBANNO` | varchar |  | IBAN numarası ‡ |
| `SSKSTATUS` | - |  | SGK durumu (1: Normal, 2: Emekli) ‡ |
| `EXPCENTER` | - |  | Masraf merkezi ‡ |
| `PRJREF` | int |  | Proje bağlantısı ‡ |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_PERIDINF

Personelin nüfus cüzdanı bilgileri ‡

**Birincil anahtar:** `LREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt numarası ‡ |
| `IDTCNO` | varchar |  | T.C. kimlik numarası ‡ |
| `DADDY` | - |  | Baba adı ‡ |
| `MUMMY` | - |  | Ana adı ‡ |
| `BIRTHPLACE` | - |  | Doğum yeri ‡ |
| `BIRTHDATE` | datetime |  | Doğum tarihi ‡ |
| `BLOODGROUP` | - |  | Kan grubu (1: 0 Rh+, 2: 0 Rh-, 3: A Rh+, 4: A Rh-, 5: B Rh+, 6: B Rh-, 7: AB Rh+, 8: AB Rh-) ‡ |
| `SERIALNO` | - |  | Nüfus cüzdanı seri numarası ‡ |
| `NO_` | - |  | Nüfus cüzdanı numarası ‡ |
| `CITY` | - |  | Nüfusa kayıtlı olduğu il ‡ |
| `TOWN` | - |  | Nüfusa kayıtlı olduğu ilçe ‡ |
| `VILLAGE` | - |  | Nüfusa kayıtlı olduğu köy veya mahalle ‡ |
| `BOOK` | - |  | Cilt numarası ‡ |
| `PAGE` | - |  | Sayfa numarası ‡ |
| `ROW_` | - |  | Kütük sıra numarası ‡ |
| `GIVENPLACE` | - |  | Cüzdanın verildiği yer ‡ |
| `GIVENREASON` | - |  | Cüzdanın veriliş nedeni ‡ |
| `GIVENDATE` | datetime |  | Cüzdanın veriliş tarihi ‡ |
| `NATIONALITY` | - |  | Uyruk ‡ |
| `MILTSTATUS` | - |  | Askerlik durumu (1: Tecilli, 2: Terhis, 3: Muaf) ‡ |
| `MILTTERMDATE` | datetime |  | Terhis tarihi ‡ |
| `DRIVINGCLASS` | - |  | Sürücü belgesi sınıfı ‡ |
| `PROFESSION` | - |  | Mesleği ‡ |

## LH_XXX_FAMILY

Personelin aile bireyleri ‡

**Birincil anahtar:** `LREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt numarası ‡ |
| `PERREF` | int |  | Bağlı olduğu personel kaydı (PERSON.LREF) ‡ |
| `RELATION` | smallint |  | Yakınlık derecesi (0: Personelin kendisi) ‡ |
| `IDREF` | int |  | Nüfus bilgisi kaydı (PERIDINF.LREF) ‡ |
| `LDATA` | - |  | Fotoğraf ‡ |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |
| `IDREF` | [`LH_XXX_PERIDINF`](#lh_xxx_peridinf) |  |

## LH_XXX_CONTACT

İletişim bilgileri (adres, telefon) ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CARDREF` | int |  | Bağlı olduğu aile bireyi kaydı (FAMILY.LREF) ‡ |
| `TYP` | smallint |  | İletişim türü (1: Adres, 2: Ev telefonu, 3: Cep telefonu) ‡ |
| `EXP1` | - |  | Adres metni veya telefon numarası ‡ |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CARDREF` | [`LH_XXX_FAMILY`](#lh_xxx_family) |  |

## LH_XXX_ROLLPAR

Bordro parametreleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IBANNO` | varchar |  | Kurumun IBAN numarası ‡ |

## LH_XXX_LAWPAR

Kanun parametreleri (dönem dönem geçerli yasal oran ve tutarlar) ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BEGDATE` | datetime |  | Geçerlilik başlangıcı ‡ |
| `ENDDATE` | datetime |  | Geçerlilik sonu; güncel kayıtta boş olabilir ‡ |

## LH_XXX_TYPEDEF

Tür tanımları ‡

**Birincil anahtar:** `LREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt numarası ‡ |
| `TYP` | smallint |  | Tanım türü ‡ |
| `NR` | smallint |  | Tür içindeki sıra numarası ‡ |
| `EXP` | - |  | Açıklama ‡ |
| `DESC_` | - |  | Ek açıklama ‡ |
| `STATIC` | - |  | Sabit tanım işareti ‡ |
| `NETFLAG` | - |  | Net işareti ‡ |

## LH_XXX_LAWCHG

Personelin tabi olduğu kanun ve teşvik değişiklikleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERREF` | int |  | Bağlı olduğu personel kaydı (PERSON.LREF) ‡ |
| `SSKDISCLAW` | - |  | SGK teşvik kanunu; 0 ise teşvik yok ‡ |
| `ENDDATE` | datetime |  | Bitiş tarihi; geçerli kayıtta boştur ‡ |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_QUALFDEF

Nitelik tanımları ‡

**Birincil anahtar:** `LREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt numarası ‡ |
| `CODE` | varchar |  | Nitelik kodu ‡ |
| `NAME` | varchar |  | Nitelik adı ‡ |

## LH_XXX_EDOCMLIST

Muhtasar ve prim hizmet beyannamesi çalışan listesi ‡

**Birincil anahtar:** `LREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt numarası ‡ |
| `FIRMNR` | smallint |  | Firma numarası ‡ |
| `LOCNR` | smallint |  | İşyeri numarası ‡ |
| `PNTYEAR` | - |  | Bordro yılı ‡ |
| `PNTMONTH` | - |  | Bordro ayı ‡ |
| `DOCREASON` | - |  | Belgenin mahiyeti (asıl veya ek) ‡ |
| `SSKDOCTYP` | - |  | SGK belge türü ‡ |
| `SSKDISCLAW` | - |  | SGK teşvik kanunu ‡ |
| `IDTCNO` | varchar |  | T.C. kimlik numarası ‡ |
| `SSKNO` | varchar |  | SGK sicil numarası ‡ |
| `NAME` | varchar |  | Adı ‡ |
| `SURNAME` | varchar |  | Soyadı ‡ |
| `TOTSSKNDAY` | - |  | SGK gün sayısı ‡ |
| `TOTSSKNBASE_WG` | - |  | Ücretten gelen SGK matrahı ‡ |
| `TOTSSKNBASE_AP` | - |  | Ek ödemelerden gelen SGK matrahı ‡ |
| `INDAY` | - |  | İşe giriş günü ‡ |
| `INMONTH` | - |  | İşe giriş ayı ‡ |
| `OUTDAY` | - |  | İşten çıkış günü ‡ |
| `OUTMONTH` | - |  | İşten çıkış ayı ‡ |
| `OUTREASON` | - |  | İşten çıkış nedeni ‡ |
| `SGKMDAYCOUNT` | - |  | Eksik gün sayısı ‡ |
| `SSKMDAYREASON` | - |  | SGK eksik gün nedeni ‡ |
| `JOBCODE` | - |  | Meslek kodu ‡ |
| `CITYCODE` | - |  | İl kodu ‡ |
| `EMPLOYERNUMBER` | - |  | Aracı (alt işveren) numarası * |
| `MINWAGEDISC` | - |  | Asgari geçim indirimi (AGİ) ‡ |
| `TAXNBASE` | - |  | Gelir vergisi matrahı ‡ |
| `TAXDISC` | - |  | Kesilen gelir vergisi ‡ |

## LH_XXX_UNIONDEF

Sendika tanımları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IBANNO` | varchar |  | Sendikanın IBAN numarası ‡ |

## LH_XXX_PAYELEM

Genel çalışma parametreleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_FIRMPAR

Kurum çalışma parametreleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_WORKFLAG

Mesai türlerinin bağlantıları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_USERTAB

Kullanıcı ve kanun parametre tabloları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_DEFAULT

Öndeğer tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_QCODE

Kullanıcı tanımlı kodlar ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERHIST

Sicil tarihçesi ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PEREXPR

Personelin iş deneyimleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PWORKFLG

Personelin ödeme ve kesinti bağlantıları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_HEALTH

Sağlık hareketleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_RELATION

Personel yakınlık ilişkileri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_TRANS

TTF satırları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERJOBD

Personel iş tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERQUALF

Personelin nitelikleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `POINT` | float |  | Personelin mevcut düzeyi ‡ |
| `PARM1` | float |  | Mevcut okuma düzeyi ‡ |
| `PARM2` | float |  | Mevcut yazma düzeyi ‡ |
| `PARM3` | float |  | Mevcut konuşma düzeyi ‡ |

## LH_XXX_PERFIXR

Personele verilen demirbaşlar ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERSPECD

Personelin özel günleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PNTTEMP

Puantaj hesaplama şablonları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PNTDEFS

Puantaj öndeğerleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIRMNR` | smallint |  | Firma numarası ‡ |
| `DATE_` | datetime |  | Öndeğerin tarihi ‡ |
| `CODE` | varchar |  | Öndeğer kodu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |
| `CURRDATEOP` | smallint |  | Kur tarihinin nasıl seçildiği ‡ |
| `ACTIVE` | smallint |  | Kullanımda olup olmadığı ‡ |

## LH_XXX_PDEFLINE

Puantaj öndeğer satırları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TYP` | smallint |  | Puantaj parametresinin tipi ‡ |
| `NR` | smallint |  | Parametre numarası ‡ |
| `INCLUDE` | smallint |  | Hesaba katılıp katılmadığı ‡ |
| `CLCTYPE` | smallint |  | Hesaplama şekli ‡ |
| `OPTYPE` | smallint |  | Ödeme tipi ‡ |
| `AMOUNT` | varchar |  | Tutar formülü ‡ |
| `COEFF` | varchar |  | Katsayı formülü ‡ |
| `DAY_` | varchar |  | Gün formülü ‡ |
| `HOUR_` | varchar |  | Saat formülü ‡ |
| `BOSSPAY` | varchar |  | İşveren payı formülü ‡ |

## LH_XXX_PAYPERD

Bordro dönemleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERDPAYM

Dönem ödemeleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_LOANDEF

Borç tanımları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | varchar |  | Borç tanımının kodu ‡ |

## LH_XXX_PERLOAN

Personel borç takip kayıtları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIRMNR` | smallint |  | Firma numarası ‡ |
| `DEPTNR` | smallint |  | Bölüm numarası ‡ |
| `LOCNR` | smallint |  | İşyeri numarası ‡ |
| `DUEDATE` | datetime |  | Vade tarihi ‡ |
| `PAYTYPE` | smallint |  | Ödeme türü ‡ |
| `DEBIT` | float |  | Borç tutarı ‡ |
| `CURRTYPE` | smallint |  | Döviz türü ‡ |
| `NOTENUM` | smallint |  | Taksit sayısı ‡ |
| `NOTEAMOUNT` | float |  | Taksit tutarı ‡ |
| `REQAMOUNT` | float |  | Talep edilen tutar ‡ |
| `APPAMOUNT` | float |  | Onaylanan tutar ‡ |
| `STATUS` | smallint |  | Borcun durumu ‡ |

## LH_XXX_JOBDESC

İş tanımları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | varchar |  | İş tanımı kodu ‡ |
| `NAME` | varchar |  | İş tanımının adı ‡ |
| `EXP` | varchar |  | Açıklama ‡ |
| `TYP` | smallint |  | İş tanımının tipi ‡ |

## LH_XXX_JOBDLINE

İş tanımı satırları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRTYP` | smallint |  | Satırın ait olduğu liste ‡ |
| `TYP` | smallint |  | Niteliğin tipi ‡ |
| `GROUP_` | varchar |  | Nitelik grubu ‡ |
| `POINT` | float |  | Beklenen nitelik değeri ‡ |
| `WEIGHT` | float |  | Değerlendirmedeki ağırlığı ‡ |
| `PERFWEIGHT` | float |  | Performanstaki ağırlığı ‡ |
| `IMPORTANT` | smallint |  | Niteliğin önemi ‡ |
| `RISC` | float |  | Risk değeri ‡ |
| `FREQ` | smallint |  | Tekrar sayısı ‡ |
| `PERFNOTE` | smallint |  | Tam not değeri ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_POSJOBDL

Pozisyonların iş tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_RANKDEF

Derece ve basamak tanımları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | varchar |  | Derece ve basamak kodu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_STAFF

Kadro tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_CARPLANS

Kariyer planları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | varchar |  | Kariyer planının kodu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |
| `STATUS` | smallint |  | Planın durumu ‡ |
| `VALID` | smallint |  | Geçerli olup olmadığı ‡ |

## LH_XXX_PERFDEF

Performans tanımları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TYP` | smallint |  | Tanım tipi: ölçüt veya ödül ‡ |
| `CODE` | varchar |  | Tanım kodu ‡ |
| `NAME` | varchar |  | Tanımın adı ‡ |
| `GRPCODE` | varchar |  | Grup kodu ‡ |
| `GRADETYPE` | smallint |  | Değerlendirme tipi ‡ |
| `VALIDDATE` | datetime |  | Geçerlilik tarihi ‡ |
| `EXP1` | varchar |  | Açıklama ‡ |

## LH_XXX_PERFPERD

Dönemsel performans değerlendirmeleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD1` | datetime |  | Dönemin başlangıç tarihi ‡ |
| `PERIOD2` | datetime |  | Dönemin bitiş tarihi ‡ |
| `EVALDATE` | datetime |  | Değerlendirme tarihi ‡ |
| `RESULT` | float |  | Genel performans puanı ‡ |
| `RESULTH` | float |  | Hedef değerlendirme sonucu ‡ |
| `RESULTY` | float |  | Yetkinlik değerlendirme sonucu ‡ |
| `RESULTG` | float |  | Görev ve sorumluluk sonucu ‡ |
| `MODRESULT` | float |  | Düzeltilmiş genel puan ‡ |
| `STATUS` | smallint |  | Değerlendirmenin durumu ‡ |
| `AWARDSTAT` | smallint |  | Ödül veya ceza durumu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_PERFLN

Performans değerlendirme satırları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EVALDATE` | datetime |  | Değerlendirme tarihi ‡ |
| `GROUP_` | varchar |  | Değerlendirme grubu ‡ |
| `RESULT` | float |  | Değerlendirme sonucu ‡ |
| `SUCCRATE` | float |  | Başarı oranı ‡ |
| `WEIGHT` | smallint |  | Dönem içindeki ağırlığı ‡ |
| `TARGET` | float |  | Hedeflenen değer ‡ |
| `VALUE_` | float |  | Gerçekleşen değer ‡ |
| `CURRENT_` | float |  | Mevcut düzey ‡ |
| `EXPECT` | float |  | Beklenen düzey ‡ |
| `STATUS` | smallint |  | Değerlendirmenin durumu ‡ |
| `APPROVAL` | smallint |  | Onay durumu ‡ |
| `AWARDSTAT` | smallint |  | Ödül veya ceza durumu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_EDUCDEF

Eğitim tanımları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | varchar |  | Eğitim tanımı kodu ‡ |
| `NAME` | varchar |  | Eğitimin adı ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_EDUCPLAN

Eğitim planı detay satırları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LNNR` | smallint |  | Plan satırının sıra numarası ‡ |
| `TYP` | smallint |  | Satır tipi: tanım veya kayıt ‡ |
| `DAYTIME` | smallint |  | Eğitim günü ‡ |
| `ELAPSEDTIME` | smallint |  | Eğitimin süresi ‡ |
| `TIMETYPE` | smallint |  | Sürenin birimi ‡ |
| `STARTHOUR` | int |  | Başlangıç saati ‡ |
| `ENDHOUR` | int |  | Bitiş saati ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_EDUCPRE

Eğitim önkoşulları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_EDUCREG

Eğitim kayıtları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | varchar |  | Eğitim kaydının kodu ‡ |
| `BEGDATE` | datetime |  | Eğitimin başlangıç tarihi ‡ |
| `STATUS` | smallint |  | Eğitimin durumu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_PEREDUC

Personelin eğitim kayıtları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BEGDATE` | datetime |  | Eğitimin başlangıç tarihi ‡ |
| `GRADE` | smallint |  | Personelin aldığı not ‡ |
| `ATTENDTYPE` | smallint |  | Katılım türü ‡ |
| `EDUCSTATUS` | smallint |  | Eğitime katılım durumu ‡ |
| `EXAMSTATUS` | smallint |  | Sınava katılım durumu ‡ |
| `RESULT` | smallint |  | Eğitimin sonucu ‡ |
| `STATUS` | smallint |  | Kaydın durumu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_EDUCEVAL

Eğitim değerlendirmeleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TYP` | smallint |  | Satır tipi ‡ |
| `BEGDATE` | datetime |  | Kaydın başlangıç tarihi ‡ |
| `GRADE` | smallint |  | Genel kanaat notu ‡ |
| `TOTDAYS` | float |  | Toplam çalışma günü ‡ |
| `TOTHOURS` | float |  | Toplam çalışma saati ‡ |
| `TOTAL` | float |  | Toplam çalışma ücreti ‡ |
| `CURRTYPE` | smallint |  | Döviz türü ‡ |
| `COSTTYPE` | smallint |  | Ücretin tipi ‡ |
| `STATUSTYPE` | smallint |  | Gerçekleşen veya planlanan kayıt ‡ |
| `NOTES1` | varchar |  | Yorum ‡ |

## LH_XXX_INSTDEF

Eğitmen tanımları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | varchar |  | Eğitmen kodu ‡ |
| `NAME` | varchar |  | Eğitmenin adı ‡ |
| `SURNAME` | varchar |  | Eğitmenin soyadı ‡ |

## LH_XXX_EDUCPLC

Eğitim yeri tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_EDUCREQ

Eğitim talepleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRIORITY` | smallint |  | Talebin öncelik sırası ‡ |
| `APPROVE` | smallint |  | Onay durumu ‡ |
| `STATUS` | smallint |  | Talebin durumu ‡ |
| `SOURCE` | smallint |  | Talebin gerekçesi ‡ |
| `BEGDATE` | datetime |  | Planlanan başlangıç tarihi ‡ |
| `ENDDATE` | datetime |  | Planlanan bitiş tarihi ‡ |

## LH_XXX_EDUCQLF

Eğitimlerin kazandırdığı nitelikler ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_REMINDER

Hatırlatıcılar ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_FIXREG

Demirbaş tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_EXPENSE

Masraf kayıtları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_SPECDAY

Özel gün tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_APPRJ

İş başvurusu projeleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_APPRJLN

Başvuru projesi adımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_APNOTICE

Başvuru ve duyuru planları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_APPWORKS

Başvurulan işler ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERREQ

Açık kadro talepleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIRMNR` | smallint |  | Firma numarası ‡ |
| `CODE` | varchar |  | Açık pozisyon kodu ‡ |
| `REQNUM` | smallint |  | İstenen kişi sayısı ‡ |
| `PRJNUM` | smallint |  | Projeye atanan kişi sayısı ‡ |
| `WORKINNUM` | smallint |  | İşe alınan kişi sayısı ‡ |
| `EVALDATE` | datetime |  | İşlem tarihi ‡ |
| `STATUS` | smallint |  | Talebin durumu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_APPRJREQ

Başvuru projesinin personel ihtiyaçları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_APPNOM

Projeye yapılan başvurular ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_APPLET

Kayıtlı mektuplar ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_GENINFO

Genel bilgiler ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_ERROR

Bakım işlemlerinin hata kayıtları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_EDUCREL

Eğitim ilişkileri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERDDEF

Performans dönemi tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERFGRD

Performans değerlendirme dereceleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIRSTRANGE` | float |  | Aralığın alt sınırı ‡ |
| `LASTRANGE` | float |  | Aralığın üst sınırı ‡ |
| `GRADE` | varchar |  | Not değeri ‡ |
| `GRADEDEF` | varchar |  | Notun tanımı ‡ |
| `POINT` | float |  | Puan ‡ |
| `FORMULA1` | varchar |  | Tutar veya formül ‡ |

## LH_XXX_FISERV

Fiilî ve itibarî hizmet süreleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERAWARD

Personel ödül ve cezaları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE` | varchar |  | Ödül veya ceza kodu ‡ |
| `NAME` | varchar |  | Ödül veya cezanın adı ‡ |

## LH_XXX_PERPAY

Personelin ödeme ve kesinti satırları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_STAFFENT

Kadro ve pozisyon kartları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_STAFHIST

Kadro ve pozisyon tarihçesi ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERFTRGT

Performans hedef grupları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PNTLNDET

Puantaj farkı detay satırları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_DIFFCARD

İntibak (fark) kartları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_JOBFAMLY

İş aileleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_JOBFAMLN

İş ailesi üyeleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_CARMATRX

Kariyer matrisi ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_CPTRGLN

Kariyer planı hedefleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_CPINTSLN

Kariyer planındaki yetkinliklerin başlangıç düzeyleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_CPEDUCLN

Kariyer planındaki gelişim faaliyetleri ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACTDESC` | varchar |  | Faaliyetin açıklaması ‡ |
| `PLANNEDDATE` | datetime |  | Planlanan tarih ‡ |
| `ACTEDUCSTAT` | smallint |  | Faaliyetin durumu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_CPQLFLN

Kariyer planındaki yetkinlik gelişimi ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRGPOINT` | float |  | Hedeflenen düzey ‡ |
| `REALPOINT` | float |  | Ulaşılan düzey ‡ |
| `TRGRDPOINT` | float |  | Hedeflenen okuma düzeyi ‡ |
| `TRGWRPOINT` | float |  | Hedeflenen yazma düzeyi ‡ |
| `TRGSPPOINT` | float |  | Hedeflenen konuşma düzeyi ‡ |
| `REALRDPOINT` | float |  | Ulaşılan okuma düzeyi ‡ |
| `REALWRPOINT` | float |  | Ulaşılan yazma düzeyi ‡ |
| `REALSPPOINT` | float |  | Ulaşılan konuşma düzeyi ‡ |

## LH_XXX_CPINTLN

Kariyer planı görüşmeleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_CARSUGS

Kariyer önerileri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PERFSUM

Performans özet bilgileri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_ACTIVITY

Aktivite tanımları ‡

**Birincil anahtar:** `LREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt numarası ‡ |
| `EXP` | - |  | Aktivitenin adı; "Yıllık izin" gibi ‡ |

## LH_XXX_VACGROUP

İzin grubu tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_VACGRPLN

İzin grubu satırları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_CRITCGRP

Kritik grup tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_CRIGRPLN

Kritik grup satırları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_TIMEPLAN

Zaman planlama kayıtları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLANDATE` | datetime |  | Planlama tarihi ‡ |
| `STATUS` | smallint |  | Planın durumu ‡ |
| `EXP` | varchar |  | Açıklama ‡ |

## LH_XXX_ACTPLNLN

İzin ve aktivite planı satırları ‡

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERREF` | int |  | Bağlı olduğu personel kaydı (PERSON.LREF) ‡ |
| `ACTIVITYREF` | int |  | Aktivite kaydı (ACTIVITY.LREF) ‡ |
| `PERIOD` | - |  | Gün olarak süre ‡ |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |
| `ACTIVITYREF` | [`LH_XXX_ACTIVITY`](#lh_xxx_activity) |  |

## LH_XXX_VACTRANS

Yıldan yıla devreden izinler ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_WORKDAYS

Çalışma günleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_EDUCFIRM

Eğitim kurumları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_APPNTCLN

İş başvurusu görüşme ve test satırları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_WORKCAL

Çalışma takvimleri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_WORKCALLN

Çalışma takvimi satırları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_SIMINFO

Sicil emsal bilgileri ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PRJREG

Proje takibi kayıtları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_PRJPLNLN

Proje aktivite satırları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_RIGHTGRP

Yetki grubu tanımları ‡

Bu tablonun alanları henüz listelenmedi.

## LH_XXX_RIGHTGLN

Yetki grubu satırları ‡

Bu tablonun alanları henüz listelenmedi.
