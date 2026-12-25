# Genel Muhasebe Modülü

[← Ana sayfa](../README.md) · 24 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | Muhasebe hesap planı | 44 |
| [`LG_XXX_XX_EMFICHE`](#lg_xxx_xx_emfiche) | Muhasebe fişlerinin başlık bilgileri | 48 |
| [`LG_XXX_XX_EMFLINE`](#lg_xxx_xx_emfline) | Muhasebe fişi satırları | 38 |
| [`LG_XXX_XX_EMUHTOT`](#lg_xxx_xx_emuhtot) | Muhasebe hesaplarının aylık toplamları (GO 3 ve GO Wings sorgularında LV_XXX_XX_EMUHTOT görünümünden okunuyor) | 12 |
| [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | Masraf merkezleri ‡ | 23 |
| [`LG_XXX_CRDACREF`](#lg_xxx_crdacref) | Kartlara bağlı muhasebe hesapları | 10 |
| [`LG_XXX_ACCCODES`](#lg_xxx_acccodes) | Muhasebe entegrasyonu bağlantı kodları ‡ | 22 |
| [`LG_XXX_ACCOUNTTEMPLATES`](#lg_xxx_accounttemplates) | Muhasebe hesabı şablonları * | 7 |
| [`LG_XXX_ACCDISTTEMP`](#lg_xxx_accdisttemp) | Muhasebe dağıtım şablonları * | 29 |
| [`LG_XXX_ACCDISTTEMPLN`](#lg_xxx_accdisttempln) | Muhasebe dağıtım şablonu satırları * | 7 |
| [`LG_XXX_XX_ACCDISTDETLN`](#lg_xxx_xx_accdistdetln) | Muhasebe fişi satırlarının dağıtım detayları ‡ | 30 |
| [`LG_XXX_XX_EMFLNINFCOEF`](#lg_xxx_xx_emflninfcoef) | Muhasebe satırlarının enflasyon düzeltme katsayıları * | 19 |
| [`LG_XXX_XX_JOURNAL`](#lg_xxx_xx_journal) | Yevmiye numarası takibi * | 4 |
| [`LG_XXX_FINTBLHEADER`](#lg_xxx_fintblheader) | Mali tablo tanımları * | 24 |
| [`LG_XXX_FINTABLEITEM`](#lg_xxx_fintableitem) | Mali tablo satırları * | 28 |
| [`LG_XXX_FINTBLLINEACC`](#lg_xxx_fintbllineacc) | Mali tablo satırlarına bağlı hesaplar * | 5 |
| [`LG_XXX_XX_PREACCDISTDETLINE`](#lg_xxx_xx_preaccdistdetline) | Muhasebeleştirme öncesi dağıtım detayları * | 22 |
| [`LG_XXX_GLCONNFILT`](#lg_xxx_glconnfilt) | Muhasebe bağlantı kodu filtreleri * | 7 |
| [`LG_XXX_REFLECT`](#lg_xxx_reflect) | Yansıtma tanımları * | 24 |
| [`LG_XXX_REFLECTTRANS`](#lg_xxx_reflecttrans) | Yansıtma hareketleri * | 30 |
| [`LG_XXX_XX_REFLECTASGN`](#lg_xxx_xx_reflectasgn) | Yansıtma ve muhasebe fişi bağlantıları * | 8 |
| [`LG_XXX_EMGRPASS`](#lg_xxx_emgrpass) | Çalışan ve grup bağlantıları ‡ | 5 |
| [`LG_XXX_EMUHACCSUBACCASGN`](#lg_xxx_emuhaccsubaccasgn) | Muhasebe hesabı ve alt hesap eşleşmeleri * | 3 |
| [`LG_XXX_COMPANSEACC`](#lg_xxx_companseacc) | Mahsup hesabı eşleşmeleri * | 5 |

## LG_XXX_EMUHACC

Muhasebe hesap planı

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı * |
| `CODE` | varchar | 25 | Genel Muhasebe Hesap Kodu |
| `DEFINITION_` | varchar | 51 | Açıklama |
| `EXTNAME` | varchar | 41 | İkinci açıklama * |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `UNITS` | varchar | 5 | Birim * |
| `ADDINFOPTR` | int |  | Ek Bilgi referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `CURRDIFREF` | int |  | Döviz Kuru Farkı Hes. referansı * |
| `SUBACCOUNTS` | smallint |  | Alt hesap sayısı (iç kullanım) * |
| `LEVEL_` | smallint |  | Seviye * |
| `GROUPCODE` | smallint |  | Grup Kodu |
| `ACCTYPE` | smallint |  | Hesap tipi (0: Borç, 1: Alacak, 2: Borç+Alacak) * |
| `QUANCTRL` | smallint |  | Seviye Kontrolü * |
| `CENTERCTRL` | smallint |  | Masraf Merkezi Kontrolü * |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı * |
| `ORGLOGICALREF` | int |  | Orijinal Kayıt referansı * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `POSTINGONLY` | smallint |  | Kullanımda Değil * |
| `CATEGORY` | int |  | Kullanımda Değil * |
| `FTFLAGS` | varchar | 51 | Kullanımda Değil * |
| `MONETARY` | smallint |  | Parasal / Parasal Olmayan * |
| `PROJECTCTRL` | smallint |  | Proje kontrol (0=İşleme devam edilecek; 1= Kullanıcı uyarılacak; 2= İşlem durdurulacak) * |
| `NOTINFLATED` | smallint |  | Enflasyon Hesaplama İşareti (0=Birleştir; 1=Birleştirme) * |
| `CURRDIFFDEBTREF` | int |  | Muhasebe hesabı referansı * |
| `INFDIFFACCREF` | int |  | Enflasyon Fark Hesabı referansı * |
| `SPECODE2` | varchar |  | Özel kod 2 |
| `SPECODE3` | varchar |  | Özel kod 3 |
| `SPECODE4` | varchar |  | Özel kod 4 |
| `SPECODE5` | varchar |  | Özel kod 5 |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) |  |
| `CURRDIFREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `CURRDIFFDEBTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |

**İndeksler:** `CODE`; `DEFINITION_`; `ACTIVE` + `CODE` + `DEFINITION_` + `ACTIVE`


## LG_XXX_XX_EMFICHE

Muhasebe fişlerinin başlık bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRCODE` | smallint |  | Fiş türü (1: açılış 2: tahsil 3: tediye 4: mahsup 5: özel 6: kur farkı hesabı) ‡ |
| `FICHENO` | varchar | 9 | Fiş Numarası ‡ |
| `DATE_` | datetime |  | Tarih * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `DOCODE` | varchar | 9 | Belge Numarası * |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `MODULENO` | smallint |  | Modül numarası (entegrasyon yapılan modüller) * |
| `SOURCEFREF` | int |  | İlgili modüldeki ilgili fişin referansı * |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı * |
| `GENEXP1` | varchar | 51 | Genel Açıklama ‡ |
| `GENEXP2` | varchar | 51 | Genel Açıklama * |
| `GENEXP3` | varchar | 51 | Genel Açıklama * |
| `GENEXP4` | varchar | 51 | Genel Açıklama * |
| `JOURNALNO` | int |  | Yevmiye Madde Numarası * |
| `TOTALACTIVE` | float |  | Toplam aktif * |
| `TOTALPASSIVE` | float |  | Kullanım dışı toplamı * |
| `CANCELLED` | smallint |  | İptal Edilmiş ‡ |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap * |
| `MODULENR` | smallint |  | Modül Numarası ‡ |
| `CANCFREF` | int |  | Kullanımda Değil * |
| `EMUTOTACTIVE` | float |  | Toplam aktif (EURO) * |
| `EMUTOTPASSIVE` | float |  | Kullanım dışı toplamı (EURO) * |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `ORGLOGICALREF` | int |  | Orijinal Kayıt referansı * |
| `REPTOTACTIVE` | float |  | Toplam aktif (RD) * |
| `REPTOTPASSIVE` | float |  | Kullanım dışı toplamı (RD) * |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `CROSSFREF` | int |  | Ters Kayıt referansı * |
| `CROSSFLAG` | smallint |  | Ters işaretleme (0: Orijinal; 1: Ters) * |
| `DOCTYPE` | smallint |  | Fiş satış maliyeti durumu (0: Normal; 1: Satış maliyeti; 2: Satış maliyeti farkları) ‡ |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İndeksler:** `TRCODE` + `FICHENO`; `DATE_` + `TRCODE` + `FICHENO`; `MODULENR` + `CANCFREF`; `SITEID` + `ORGLOGICALREF`


## LG_XXX_XX_EMFLINE

Muhasebe fişi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası ‡ |
| `DATE_` | datetime |  | Tarih |
| `SIGN` | smallint |  | Borç/Alacak İşareti |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı ‡ |
| `CENTERREF` | int |  | Masraf Merkezi referansı ‡ |
| `TRCODE` | smallint |  | Fiş türü (1: açılış 2: tahsil 3: tediye 4: mahsup 5: özel 6: kur farkı hesabı) |
| `BRANCH` | smallint |  | İşyeri ‡ |
| `KEBIRCODE` | varchar | 25 | Defter-i Kebir Kodu * |
| `ACCOUNTCODE` | varchar | 25 | Genel Muhasebe Hesap Kodu |
| `SPECODE` | varchar | 17 | Özel Kod * |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `LINENO_` | smallint |  | Satır Numarası * |
| `LINEEXP` | varchar | 51 | Satır Açıklaması ‡ |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `TRCURR` | smallint |  | İD Türü ‡ |
| `CURRDIFFCALC` | smallint |  | Döviz Kuru Farkı Hes. * |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı ‡ |
| `AMNT` | float |  | Miktar * |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı * |
| `EMUDEBIT` | float |  | Borç (EURO) * |
| `EMUCREDIT` | float |  | Alacak (EURO) * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `CROSSCODE` | varchar | 25 | Karşı hesap kodu ‡ |
| `INFIDX` | float |  | Enflasyon Endeksi * |
| `NOTINFLATED` | smallint |  | Enflasyon İşareti (0=Birleştir; 1=Birleştirme) * |
| `NOTCALCULATED` | smallint |  | Enflasyon Hesaplama İşareti (0=Birleştir; 1=Birleştirme) * |
| `FROMWHERE` | smallint |  | Nereden * |
| `OWNERACCREF` | int |  | Genel Muhasebe Hesapları Referansı * |
| `CODEREF` | int |  | Kod referansı † |
| `LINETYPE` | smallint |  | Satır türü † |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](#lg_xxx_xx_emfiche) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) |  |

**İndeksler:** `KEBIRCODE` + `DATE_` + `SIGN` + `ACCOUNTCODE`; `CENTERREF` + `DATE_` + `SIGN`; `ACCFICHEREF` + `LINENO_`; `ACCOUNTREF` + `DATE_` + `SIGN`


## LG_XXX_XX_EMUHTOT

Muhasebe hesaplarının aylık toplamları (GO 3 ve GO Wings sorgularında LV_XXX_XX_EMUHTOT görünümünden okunuyor)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ACCOUNTREF` | int |  | Muhasebe hesabı referansı |
| `TRANCOUNT` | int |  | Hareket sayısı * |
| `TOTTYPE` | smallint |  | Toplam türü (1: muhasebe tl toplam, 2: muh. dövizli toplam, 3: muh. Birimli toplam, 4: mas.mer. tl toplam, 5: mas.mer. dövizli toplam) |
| `MONTH_` | smallint |  | Ay * |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `DEBITREM` | float |  | Bakiye borç * |
| `CREDITREM` | float |  | Bakiye alacak * |
| `DEBITINFL` | float |  | Enflasyon Borç Toplamı * |
| `CREDITINFL` | float |  | Enflasyon Alacak Toplamı * |
| `YEAR_` | smallint |  | Yıl |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |

**İndeksler:** `ACCOUNTREF` + `TOTTYPE` + `MONTH_`


## LG_XXX_EMCENTER

Masraf merkezleri ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası ‡ |
| `CODE` | varchar | 17 | Genel gider kodu ‡ |
| `DEFINITION_` | varchar | 51 | Genel gider açıklaması ‡ |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `UNITS` | varchar | 5 | Birim * |
| `ADDINFOREF` | int |  | Ek Bilgi referansı * |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı * |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı * |
| `ORGLOGICALREF` | int |  | Orijinal Kayıt referansı * |
| `WFSTATUS` | int |  | Kullanımda Değil * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İndeksler:** `CODE`; `DEFINITION_`; `ACTIVE` + `CODE`; `SITEID` + `ORGLOGICALREF`


## LG_XXX_CRDACREF

Kartlara bağlı muhasebe hesapları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TRCODE` | smallint |  | Kart Türü (1: Malzeme; 3: Alınan Hizmet; 4: Satılan Hizmet; 5: Cari Hesap; 8: Kasa Hareketi; 9: Alış Promosyonu; 10: Satış Promosyonu; 11: Alış İndirimi; 12: Satış İndirimi; 13: Alış Masrafı; 14: Satış Masrafı) |
| `CARDREF` | int |  | Cari Hesap Kartı referansı |
| `TYP` | smallint |  | İşlem Tipi (trCode=1 İçin: 1: Alım, 2: diğer giriş, 3: satış, 4: diğer çıkış, 5: sarf, 6: fire, 7: diğer giriş, 8: kullanıcı tanımlı giriş, 9: kullanıcı tanımlı çıkış, 10: alım iade, 11: satış iade, 12: alım indirim, 13: satış indirim, 14: alım masraf, 15: satış masraf, 16: alınan promosyon, 17: verilen promosyon, 18: prom KDV, 19: satışta kar/zarar, 20: amortisman tükenme payları, 21: yeniden değerlendirmeler, 22: sonraki yıl indirilecek, 23: birikmiş amortismanlar, 24: sabit kıymet giderleri) (trcode=3 için: 1: hizmetler, 2: hizmet indirimleri, 3: hizmet masraflar, 4: hizmet promosyonlar, 5: hizmet iadeleri) |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `PROJECTREF` | int |  | Proje Referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | `TRCODE=1` |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) |  |
| `CARDREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | `TRCODE=3,4` |
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | `TRCODE=5` |
| `CARDREF` | [`LG_XXX_KSCARD`](09-kasa.md#lg_xxx_kscard) | `TRCODE=8` |
| `CARDREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) | `TRCODE=9,10` |
| `CARDREF` | [`LG_XXX_DECARDS`](06-satis-ve-fiyat.md#lg_xxx_decards) | `TRCODE=11,12,13,14` |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

**İndeksler:** `TRCODE` + `CARDREF` + `TYP`


## LG_XXX_ACCCODES

Muhasebe entegrasyonu bağlantı kodları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `MODNR` | smallint |  | Modül Numarası * |
| `GRPFILTER` | image |  | Grup filtresi * |
| `VATRATE` | float |  | KDV oranı * |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `LINEEXP` | varchar | 31 | Satır Açıklaması * |
| `CALCFORMULA` | varchar | 64 | Hesaplanan Formül * |
| `INDEXCODE` | varchar | 25 | İndeks Kodu * |
| `PREVALUE` | smallint |  | Öndeğer olarak kullanılacak * |
| `PRDIFF` | smallint |  | Fiyatlar * |
| `PROJECTREF` | int |  | Proje Referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

**İndeksler:** `MODNR` + `LOGICALREF`; `INDEXCODE` + `LOGICALREF` + `MODNR`; `MODNR` + `LOGICALREF` + `PREVALUE`


## LG_XXX_ACCOUNTTEMPLATES

Muhasebe hesabı şablonları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `TRCODE` | smallint |  | Hareket türü * |
| `TYP` | smallint |  | Tür * |
| `LASTPARTLEVEL` | smallint |  | Son kırılım seviyesi * |
| `LASTCODE` | varchar |  | Son kod * |
| `USECARDCODE` | smallint |  | Kart kodunu kullan * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |

**İndeksler:** `TRCODE` + `TYP`


## LG_XXX_ACCDISTTEMP

Muhasebe dağıtım şablonları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ACCOUNTREF` | int |  | Muhasebe hesabı referansı * |
| `CODE` | varchar | 25 | Genel Muh. Dağıtım Şablonu Kodu * |
| `NAME` | varchar | 51 | Genel Muh. Dağıtım Şablonu Açıklaması * |
| `SPECODE` | varchar | 11 | Genel Muh. Dağıtım Şablonu Özel Kodu * |
| `CYPHCODE` | varchar | 11 | Genel Muh. Dağıtım Şablonu Yetki Kodu * |
| `PRIORITY` | smallint |  | Öncelik * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir (1: Evet, 0: Hayır) * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `BEGACCCODE` | varchar |  | Başlangıç hesap kodu * |
| `ENDACCCODE` | varchar |  | Bitiş hesap kodu * |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |

**İndeksler:** `ACCOUNTREF` + `CODE`; `ACCOUNTREF` + `NAME`; `ACCOUNTREF` + `BEGDATE` + `ENDDATE`; `ACCOUNTREF` + `ACTIVE` + `CODE`; `ACCOUNTREF` + `ACTIVE` + `NAME`


## LG_XXX_ACCDISTTEMPLN

Muhasebe dağıtım şablonu satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DISTTEMPREF` | int |  | Hesap Dağıtım Şablonu LOGICALREF * |
| `CENTERREF` | int |  | Masraf merkezi referansı * |
| `PROJECTREF` | int |  | Proje referansı * |
| `DISTFACT` | float |  | Dağıtım Katsayısı * |
| `LINENR` | smallint |  | Satır Numarası * |
| `LINEEXP` | varchar |  | Satır Açıklaması * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](02-birim-ve-varyant.md#lg_xxx_disttemp) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |


## LG_XXX_XX_ACCDISTDETLN

Muhasebe fişi satırlarının dağıtım detayları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `ACCFICHEREF` | int |  | EMFICHE LOGICALREF * |
| `LINENR` | smallint |  | Satır Numarası * |
| `ACCOUNTREF` | int |  | Muhasebe hesabı referansı * |
| `PREVLINEREF` | int |  | Proje referansı ‡ |
| `CENTERREF` | int |  | Masraf merkezi referansı * |
| `PROJECTREF` | int |  | Proje referansı ‡ |
| `BRANCH` | smallint |  | İşyeri * |
| `DISTRATE` | float |  | Dağıtım Oranı ‡ |
| `CREDEBNET` | float |  | Borç/Alacak Net Tutar ‡ |
| `EMUCREDEBNET` | float |  | Borç/Alacak Net Tutar (EURO) * |
| `TRCURR` | smallint |  | İD Türü * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı ‡ |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `TRCODE` | smallint |  | Fiş türü * |
| `DATE_` | datetime |  | Tarih * |
| `TSIGN` | smallint |  | Borç/Alacak İşareti * |
| `CANCELLED` | smallint |  | İptal Edilmiş * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `STATUS` | smallint |  | Durum * |
| `MONTH_` | smallint |  | Ay * |
| `YEAR_` | smallint |  | Yıl * |
| `DISTTEMPREF` | int |  | Dağıtım Şablonu referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](02-birim-ve-varyant.md#lg_xxx_disttemp) | * |

**İndeksler:** `PREVLINEREF`; `CENTERREF` + `DATE_` + `TSIGN`; `PROJECTREF` + `DATE_` + `TSIGN`


## LG_XXX_XX_EMFLNINFCOEF

Muhasebe satırlarının enflasyon düzeltme katsayıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHEREF` | int |  | Emfiche referansı * |
| `INVREF` | int |  | Fatura referansı * |
| `LINEREF` | int |  | Emfline referansı * |
| `FICHEDATE` | datetime |  | Fiş tarihi * |
| `COEFARR0` … `COEFARR13` | float |  | Enflasyon Katsayısı (14 alan) * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |

**İndeksler:** `FICHEREF` + `LINEREF`


## LG_XXX_XX_JOURNAL

Yevmiye numarası takibi *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `BRANCHNR` | smallint |  | İşyeri numarası * |
| `LSTJNDATE` | datetime |  | Son yevmiye tarihi * |
| `LSTJNUMBER` | int |  | Son yevmiye numarası * |

**İndeksler:** `BRANCHNR` + `LSTJNDATE` + `LSTJNUMBER`


## LG_XXX_FINTBLHEADER

Mali tablo tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TABTYPE` | smallint |  | Tablo türü * |
| `TABNAME` | varchar | 81 | Tablo adı * |
| `ITEMSZ` | smallint |  | Kullanımda Değil * |
| `TOTALTYP` | smallint |  | Toplam tipi * |
| `CURRTYP` | smallint |  | Döviz Türü * |
| `REPLEVEL` | smallint |  | Rapor seviyesi * |
| `TABLEMULT` | int |  | Tablo katsayısı * |
| `TABLEGENEXP` | varchar | 31 | Tablo açıklaması * |
| `TABLEEXP` | varchar | 81 | Tablo açıklaması * |
| `WFSTATUS` | int |  | Kullanımda Değil * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `TABTYPE` + `TABNAME`


## LG_XXX_FINTABLEITEM

Mali tablo satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LINENO_` | smallint |  | Satır Numarası * |
| `SIDE` | smallint |  | Taraf (aktif/pasif) * |
| `ITEMLEVEL` | smallint |  | Hesabın hangi seviyesi * |
| `CALCTYPE` | smallint |  | Hareket türü * |
| `REMTYPE` | smallint |  | Ters Bakiye * |
| `LINETYPE` | smallint |  | Satır Tipi * |
| `ITEMTYPE` | smallint |  | Malzeme tipi (1: Grup; 2: Hesap; 3: Hesap aralığı; 4: Ara toplam; 6: Kar /Zarar; 8: Sayfa düzeni; 9: Formül) * |
| `TOTTYPE` | smallint |  | Hesap Türü (TagNo + 1) * |
| `ACCTYPE` | smallint |  | Hesap Türü * |
| `PRINTINREPORT` | smallint |  | Rapor basımı * |
| `CURRTYPE` | smallint |  | Döviz Türü * |
| `TOTALTL` | float |  | Toplam TL * |
| `TOTALCURR` | float |  | Toplam döviz * |
| `ITEMNAME` | varchar | 81 | Malzeme Adı * |
| `ITEMCODE` | varchar | 25 | Hesap Kodu * |
| `BEGCODE` | varchar | 25 | Hesap aralığı başlangıç kodu * |
| `ENDCODE` | varchar | 25 | Hesap Aralığı Bitiş Kodu * |
| `FORMULA` | varchar | 201 | Formül * |
| `RATES1` | varchar | 25 | Kur 1 * |
| `RATES2` | varchar | 25 | Kur 2 * |
| `RATES3` | varchar | 25 | Kur 3 * |
| `RATES4` | varchar | 25 | Kur 4 * |
| `TABLEREF` | int |  | Finans Tablosu referansı * |
| `TAXDECLLNREF` | int |  | Beyanname satırı referansı * |
| `FIELDNR` | smallint |  | Alan numarası * |
| `TAXDECLTYP` | smallint |  | Beyanname türü * |
| `KDV1TXT` | varchar |  | KDV metni 1 * |


## LG_XXX_FINTBLLINEACC

Mali tablo satırlarına bağlı hesaplar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `TBLREF` | int |  | Tablo referansı * |
| `LNREF` | int |  | Satır referansı * |
| `TBLTYP` | smallint |  | Tablo türü * |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |


## LG_XXX_XX_PREACCDISTDETLINE

Muhasebeleştirme öncesi dağıtım detayları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHEREF` | int |  | Fiş referansı * |
| `LINENR` | smallint |  | Satır numarası * |
| `PREVLINEREF` | int |  | Üst Malzeme Sınıfı Satır Referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `DISTRATE` | float |  | Dağıtım Oranı * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `DATE_` | datetime |  | Tarih * |
| `TSIGN` | smallint |  | Borç/Alacak İşareti * |
| `CANCELED` | smallint |  | İptal edilmiş * |
| `WFSTATUS` | int |  | İş akışı durumu * |
| `STATUS` | smallint |  | Durum * |
| `MONTH_` | smallint |  | Ay * |
| `YEAR_` | smallint |  | Yıl * |
| `PREVLINETYPE` | smallint |  | Önceki satır türü * |
| `MODULNR` | smallint |  | Modül numarası * |
| `DISTTEMPREF` | int |  | Dağıtım Şablonu referansı * |
| `MADDTAXLNREF` | int |  | Çoklu ek vergi satırı referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](02-birim-ve-varyant.md#lg_xxx_disttemp) | * |

**İndeksler:** `FICHEREF` + `PREVLINEREF` + `PREVLINETYPE`


## LG_XXX_GLCONNFILT

Muhasebe bağlantı kodu filtreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CONNECTIONREF` | int |  | Muhasebe bağlantı kodu referansı * |
| `SELNR` | smallint |  | Filtre numarası * |
| `SELTYPE` | smallint |  | Filtre türü * |
| `GRPVALUE` | varchar |  | Grup değeri * |
| `BEGVALUE` | varchar |  | Başlangıç Değeri * |
| `ENDVALUE` | varchar |  | Bitiş Değeri * |

**İndeksler:** `LOGICALREF` + `CONNECTIONREF`


## LG_XXX_REFLECT

Yansıtma tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 9 | Yansıtma kodu * |
| `DEFINITION` | varchar | 51 | Yansıtma açıklaması * |
| `EXPACCREF` | int |  | Periyot kar/zarar hesabı referansı * |
| `EXPACCCODE` | varchar | 25 | Periyot kar/zarar hesabı kodu * |
| `BEGDATE` | datetime |  | Başlangıç Tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `MODULENO` | smallint |  | Modül Numarası * |
| `BFIRSTFICHE` | smallint |  | Oluşturulan İlk Fiş * |
| `BSECONDFICHE` | smallint |  | Oluşturulan İkinci Fiş * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXPACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |

**İndeksler:** `CODE`


## LG_XXX_REFLECTTRANS

Yansıtma hareketleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHEREF` | int |  | Yansıtma referansı * |
| `LINENR` | smallint |  | Satır Numarası * |
| `PERLINENR` | smallint |  | Üst satır num. * |
| `LINEREF` | int |  | Üst satır referansı * |
| `EXBEGACCREF` | int |  | Başlangıç gider hesabı referansı * |
| `EXBEGACCCODE` | varchar | 25 | Başlangıç gider hesabı kodu * |
| `EXENDACCREF` | int |  | Bitiş gider hesabı referansı * |
| `EXENDACCCODE` | varchar | 25 | Bitiş gider hesabı kodu * |
| `EXRATIO` | float |  | Çıkış hesabı oranı * |
| `YHACCREF` | int |  | Çıkış yansıtma hesabı referansı * |
| `YHACCCODE` | varchar | 25 | Çıkış yansıtma hesabı kodu * |
| `YHRATIO` | float |  | Çıkış yansıtma hesabı oranı * |
| `INACCREF` | int |  | Yansıtma Hesabı referansı * |
| `INACCCODE` | varchar | 25 | Yansıtma Hesabı Kodu * |
| `INRATIO` | float |  | Yansıtma Hesabı Oranı * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FICHEREF` | [`LG_XXX_REFLECT`](#lg_xxx_reflect) |  |
| `LINEREF` | [`LG_XXX_REFLECTTRANS`](#lg_xxx_reflecttrans) |  |
| `EXBEGACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `EXENDACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `YHACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `INACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | * |

**İndeksler:** `FICHEREF`; `LINEREF`


## LG_XXX_XX_REFLECTASGN

Yansıtma ve muhasebe fişi bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `REFLECTREF` | int |  | Yansıtma referansı * |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı * |
| `FICHETYPE` | smallint |  | Fiş Türü (1: Yansıtma1; 2: Yansıtma2; 3: Gider Kapatma Fişi; 4: Gelir Kapatma Fişi) * |
| `BRANCH` | smallint |  | İşyeri * |
| `BEGDATE` | datetime |  | Başlangıç Tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `DEPARTMENT` | smallint |  | Bölüm * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](#lg_xxx_xx_emfiche) | * |

**İndeksler:** `ACCFICHEREF` + `FICHETYPE`

## LG_XXX_EMGRPASS

Çalışan ve grup bağlantıları ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `EMPGRPREF` | int |  | Çalışan Grup referansı |
| `PRIORITY` | smallint |  | Öncelik |
| `EMPREF` | int |  | Çalışan referansı |
| `DOMINSHFTGRP` | smallint |  | Kullanılacak Vardiya |

**İndeksler:** `EMPGRPREF` + `PRIORITY` + `EMPREF`; `EMPREF` + `EMPGRPREF`

## LG_XXX_EMUHACCSUBACCASGN

Muhasebe hesabı ve alt hesap eşleşmeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `SUBACCOUNTREF` | int |  | Alt hesap referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |

**İndeksler:** `ACCOUNTREF`; `ACCOUNTREF` + `SUBACCOUNTREF`

## LG_XXX_COMPANSEACC

Mahsup hesabı eşleşmeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Hesap Kartı referansı |
| `ACCOUNTREF` | int |  | Karşı Hesap referansı |
| `TRNTYPE` | smallint |  | Hareket türü |
| `MIRRORACC` | smallint |  | Karşı hesap (0: Hayır; 1: Evet) |

**İndeksler:** `CARDREF`; `ACCOUNTREF`
