# Fatura Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) | Faturaların başlık bilgileri | 104 |
| [`LG_XXX_XX_INVOICEINTEL`](#lg_xxx_xx_invoiceintel) | Fatura ek bilgileri * | 15 |
| [`LG_XXX_XX_PRODUCER`](#lg_xxx_xx_producer) | Müstahsil makbuzu ek bilgileri ‡ | 35 |
| [`LG_XXX_PRODUCERPARAMS`](#lg_xxx_producerparams) | Müstahsil makbuzu kesinti parametreleri * | 18 |
| [`LG_XXX_XX_OKCINFO`](#lg_xxx_xx_okcinfo) | Ödeme kaydedici cihaz (ÖKC) fiş bilgileri * | 11 |
| [`LG_XXX_XX_INSTALCARD`](#lg_xxx_xx_instalcard) | Taksit kartları * | 34 |
| [`LG_XXX_XX_GUARANTOR`](#lg_xxx_xx_guarantor) | Taksitli satış kefilleri * | 24 |

## LG_XXX_XX_INVOICE

Faturaların başlık bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `GRPCODE` | smallint |  | Grup Kodu (1: Alış Faturası; 2: Satış Faturası) |
| `TRCODE` | smallint |  | Fatura türü (1: Mal alım faturası, 2: Perakende satış iade faturası, 3: Toptan satış iade faturası, 4: Alınan hizmet faturası, 5: Alınan proforma fatura, 6: alım iade faturası, 7: Perakende satış faturası, 8: Toptan satış faturası, 9: Verilen hizmet faturası, 10: Verilen proforma fatura, 13: Alınan Fiyat farkı faturası, 14: Verilen fiyat farkı faturası, 26: Müstahsil makbuzu) |
| `FICHENO` | varchar | 17 | Fatura Numarası |
| `DATE_` | datetime |  | Tarih |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `RECVREF` | int |  | Borçlu Cari Hesabın (Teslimat) Referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi * |
| `PAIDINCASH` | smallint |  | Ödenmiş * |
| `FROMKASA` | smallint |  | Kasadan Fatura * |
| `ENTEGSET` | smallint |  | İndirim, masraf ve promosyonların dağıtım bilgisi * |
| `VAT` | float |  | KDV ‡ |
| `ADDDISCOUNTS` | float |  | Satıra Uygulanan Ek İndirimler |
| `TOTALDISCOUNTS` | float |  | Toplam İndirimler |
| `TOTALDISCOUNTED` | float |  | İndirimler Satır Toplamı |
| `ADDEXPENSES` | float |  | Satıra Uygulanan Ek Masraflar * |
| `TOTALEXPENSES` | float |  | Toplam Masraflar |
| `DISTEXPENSE` | float |  | Malzemelere Dağıtılacak Maliyet * |
| `TOTALDEPOZITO` | float |  | Toplam Depozito * |
| `TOTALPROMOTIONS` | float |  | Toplam Promosyonlar * |
| `VATINCGROSS` | float |  | KDV Dahil Tutar * |
| `TOTALVAT` | float |  | Toplam KDV |
| `GROSSTOTAL` | float |  | Toplam |
| `NETTOTAL` | float |  | Net Toplam |
| `GENEXP1` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP2` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP3` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP4` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP5` | varchar | 51 | Fiş genel açıklaması |
| `INTERESTAPP` | float |  | Vade Farkı * |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `TRNET` | float |  | İşlem dövizi tutarı |
| `REPORTRATE` | float |  | RD Kuru |
| `REPORTNET` | float |  | RD Tutarı |
| `ONLYONEPAYLINE` | smallint |  | Tek satırlı ödeme planı * |
| `KASTRANSREF` | int |  | Kasa hareketi referansı * |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap * |
| `GVATINC` | smallint |  | KDV (0: Dahil, 1: Hariç) * |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı ‡ |
| `ADDEXPACCREF` | int |  | Ek Masraflar Genel Muhasebe Hesabı Referansı * |
| `ADDEXPCENTREF` | int |  | Ek Masraflar Masraf Merkezi Referansı * |
| `DECPRDIFF` | smallint |  | Fiyat farkı (t: azalan, f: artan) * |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `CANCELLEDACC` | smallint |  | Muhasebeleştirme iptal(0: Hayır 1: Evet) * |
| `SHPTYPCOD` | varchar | 13 | Teslimat Şekli * |
| `SHPAGNCOD` | varchar | 13 | Taşıyıcı Kodu * |
| `TRACKNR` | varchar | 17 | Paket/Koli No * |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) * |
| `FACTORYNR` | smallint |  | Fabrika Numarası * |
| `TIME_` | int |  | Zaman |
| `SOURCECOSTGRP` | smallint |  | Ambar maliyet grubu * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `SHIPINFOREF` | int |  | Teslimat Bilgisi referansı * |
| `DISTORDERREF` | int |  | Dağıtım Emri Referansı * |
| `SENDCNT` | smallint |  | Gönderilenlerin Sayısı * |
| `DLVCLIENT` | smallint |  | Teslimat Adresi Müşteri Tipi * |
| `COSTOFSALEFCREF` | int |  | Satılan malların maliyeti, yevmiye fişi * |
| `OPSTAT` | smallint |  | Hareket durumu * |
| `DOCTRACKINGNR` | varchar | 21 | Belge İzleme Numarası * |
| `TOTALADDTAX` | float |  | Ek Vergi Toplamı * |
| `PAYMENTTYPE` | smallint |  | Ödeme türü * |
| `INFIDX` | float |  | Enflasyon Endeksi * |
| `ACCOUNTEDCNT` | smallint |  | Muhasebeleştirme sayısı * |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi * |
| `FROMEXIM` | smallint |  | İthalat/İhracat İlişkisi * |
| `FRGTYPCOD` | varchar | 13 | Taşıma türü kodu * |
| `EXIMFCTYPE` | smallint |  | İthalat / İhracat Fiş Türü * |
| `FROMORDWITHPAY` | smallint |  | Ödemeli / Ödemesiz Sipariş? * |
| `PROJECTREF` | int |  | Proje Referansı |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı * |
| `STATUS` | smallint |  | Durumu |
| `GUID` | varchar |  | Benzersiz kayıt kimliği; e-belgede ETTN olarak kullanılır ‡ |
| `EINVOICE` | smallint |  | e-Belge türü (0: kağıt, 1: e-Fatura, 2: e-Arşiv) † |
| `PROFILEID` | smallint |  | e-Fatura senaryosu (1: temel, 2: ticari) * |
| `ESTATUS` | smallint |  | e-Fatura durumu † |
| `GENEXP6` | varchar | 51 | Fiş genel açıklaması |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDDATE`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `RECVREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `KASTRANSREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `ADDEXPACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `ADDEXPCENTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) |  |
| `COSTOFSALEFCREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](20-is-akisi.md#lg_xxx_wftask) |  |

**İndeksler:** `GRPCODE` + `TRCODE` + `FICHENO`; `GRPCODE` + `DATE_` + `TRCODE`; `TRCODE` + `FICHENO`; `DATE_` + `TRCODE`; `ACCFICHEREF`; `CLIENTREF` + `DATE_`; `SALESMANREF` + `DATE_`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_INVOICEINTEL

Fatura ek bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INVOICEREF` | int |  | Fatura referansı * |
| `CLIENTREF` | int |  | Cari Hesap Referansı * |
| `INVOICEINFO1` … `INVOICEINFO10` | varchar | 51 | Fatura İstihbarat Bilgisi (10 alan) * |
| `INTELDESC` | varchar | 51 | Ek Açıklama * |
| `LINENUM` | smallint |  | Satır Numarası * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

**İndeksler:** `INVOICEREF`; `CLIENTREF`; `INVOICEREF` + `LINENUM`


## LG_XXX_XX_PRODUCER

Müstahsil makbuzu ek bilgileri ‡

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INVREF` | int |  | Fatura referansı * |
| `STOPAJPER` | float |  | Stopaj (%) * |
| `SSDFPER` | float |  | SSDF (%) * |
| `BORSAPER` | float |  | Borsa (%) * |
| `KOMISYONPER` | float |  | Komisyon (%) * |
| `KOMKDVPER` | float |  | Komisyon KDV'si (%) * |
| `BAGKURPER` | float |  | Bağkur (%) * |
| `STOPAJ` | float |  | Stopaj * |
| `SSDF` | float |  | SSDF * |
| `BORSA` | float |  | Borsa * |
| `KOMISYON` | float |  | Komisyon * |
| `KOMKDV` | float |  | Komisyon KDV'si * |
| `BAGKUR` | float |  | Bağkur * |
| `STOPAJACCREF` | int |  | Stopaj muhasebe hesabı referansı * |
| `SSDFACCREF` | int |  | SSDF Genel muhasebe hesabı referansı * |
| `BORSAACCREF` | int |  | Borsa muhasebe hesabı referansı * |
| `KOMISYONACCREF` | int |  | Komisyon Genel Muh. Hesabı referansı * |
| `KOMKDVACCREF` | int |  | Komisyon KDV'si muhasebe hesabı referansı * |
| `BAGKURACCREF` | int |  | Bağkur Genel Muhasebe Hesabı Referansı * |
| `STOPAJCREF` | int |  | Stopaj masraf merkezi referansı * |
| `SSDFCREF` | int |  | SSDF masraf merkezi referansı * |
| `BORSACREF` | int |  | Borsa masraf merkezi referansı * |
| `KOMISYONCREF` | int |  | Komisyon Masraf Merkezi referansı * |
| `KOMKDVCREF` | int |  | Komisyon KDV'si masraf merkezi referansı * |
| `BAGKURCREF` | int |  | Bağkur Masraf Merkezi Referansı * |
| `KOMENTRY` | smallint |  | Komisyon Girişi * |
| `EK1PER` | float |  | Ek 1 Oran (%) * |
| `EK2PER` | float |  | Ek 2 Oran (%) * |
| `EK1` | float |  | Ek 1 Tutar * |
| `EK2` | float |  | Ek 2 Tutar * |
| `EK1ACCREF` | int |  | Ek 1 muhasebe hesabı referansı * |
| `EK2ACCREF` | int |  | Ek 2 muhasebe hesabı referansı * |
| `EK1CREF` | int |  | Ek 1 masraf merkezi referansı * |
| `EK2CREF` | int |  | Ek 2 masraf merkezi referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOPAJACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `SSDFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `BORSAACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `KOMISYONACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `KOMKDVACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `BAGKURACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `STOPAJCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SSDFCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `BORSACREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `KOMISYONCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `KOMKDVCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `BAGKURCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `INVREF` | [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) |  |
| `EK1ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `EK2ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `EK1CREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `EK2CREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |

**İndeksler:** `INVREF`


## LG_XXX_PRODUCERPARAMS

Müstahsil makbuzu kesinti parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `LINENR` | smallint |  | Satır numarası * |
| `DIVNR` | smallint |  | İşyeri numarası * |
| `WHNR` | smallint |  | Ambar numarası * |
| `STOPAJPER1` | float |  | Stopaj oranı 1 * |
| `STOPAJPER2` | float |  | Stopaj oranı 2 * |
| `STOPAJPER3` | float |  | Stopaj oranı 3 * |
| `BORSAPER` | float |  | Borsa (%) * |
| `BAGKURPER` | float |  | Bağkur (%) * |
| `KOMISYONPER` | float |  | Komisyon (%) * |
| `KOMKDVPER` | float |  | Komisyon KDV'si (%) * |
| `SSDFPER` | float |  | SSDF (%) * |
| `EK1PER` | float |  | Ek 1 Oran (%) * |
| `EK2PER` | float |  | Ek 2 Oran (%) * |
| `EK3PER` | float |  | Ek kesinti 3 oranı (%) * |
| `EK4PER` | float |  | Ek kesinti 4 oranı (%) * |
| `EK5PER` | float |  | Ek kesinti 5 oranı (%) * |
| `BORSAMAXVALUE` | float |  | Borsa kesintisi üst sınırı * |


## LG_XXX_XX_OKCINFO

Ödeme kaydedici cihaz (ÖKC) fiş bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INVOICEREF` | int |  | Fatura Referansı * |
| `FICHETYPE` | smallint |  | Fiş Türü * |
| `FICHENUMBER` | varchar |  | Fiş numarası * |
| `DATE_` | datetime |  | Tarih * |
| `TIME_` | int |  | Zaman * |
| `SERIALNUMBER` | varchar |  | Seri numarası * |
| `ZNUMBER` | varchar |  | Z raporu numarası * |
| `FIXEDVALUE` | varchar |  | Sabit değer * |
| `LINENR` | smallint |  | Satır numarası * |
| `STFREF` | int |  | Malzeme fişi referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) | * |
| `STFREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

**İndeksler:** `INVOICEREF`


## LG_XXX_XX_INSTALCARD

Taksit kartları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `INSTALNO` | varchar | 17 | Taksit Numarası * |
| `FICHETYPE` | smallint |  | Fiş Türü (Fatura - Sipariş) * |
| `FICHEREF` | int |  | Sipariş fişi referansı - Fatura referansı * |
| `CLIENTREF` | int |  | Cari Hesap referansı * |
| `DATE_` | datetime |  | Tanzim Tarihi * |
| `DUEDATE` | datetime |  | Vade * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `SERINO` | varchar | 25 | Seri numarası * |
| `GUARANTOR1` | varchar | 51 | Kefil1 * |
| `GUARANTOR2` | varchar | 51 | Kefil2 * |
| `STAMP` | float |  | Pul * |
| `TRCURR` | smallint |  | İD Türü * |
| `TRANSFER` | smallint |  | Devirden * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir * |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap * |
| `RETURN_` | float |  | İade tutarı * |
| `DEVIR` | smallint |  | Devir * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | `If FicheType = 0` |
| `FICHEREF` | [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) | `If FicheType = 1` |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

**İndeksler:** `FICHETYPE` + `FICHEREF`; `DATE_`; `DUEDATE`


## LG_XXX_XX_GUARANTOR

Taksitli satış kefilleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHETYPE` | smallint |  | Fiş Türü * |
| `FICHEREF` | int |  | Kefil referansı * |
| `GUARANTORNR` | smallint |  | Taksit Numarası * |
| `GNAMESURNAME` | varchar | 51 | Taksit Soyadı * |
| `ADDR1` | varchar | 51 | Taksit Adresi 1 * |
| `ADDR2` | varchar | 51 | Taksit Adresi 2 * |
| `DISTRICT` | varchar | 51 | Semt * |
| `TOWN` | varchar | 51 | İlçe * |
| `CITY` | varchar | 21 | Şehir * |
| `COUNTRY` | varchar | 21 | Ülke * |
| `POSTCODE` | varchar | 11 | Posta kodu * |
| `TELNRS1` | varchar | 16 | Telefon numarası 1 * |
| `TELNRS2` | varchar | 16 | Telefon numarası 2 * |
| `FAXNR` | varchar | 16 | Faks Numarası * |
| `CLIENTREF` | int |  | Cari hesap referansı * |
| `TAXNR` | varchar |  | Vergi numarası * |
| `TAXOFFICE` | varchar |  | Vergi dairesi * |
| `TAXOFFCODE` | varchar |  | Vergi dairesi kodu * |
| `BANKBRANCHS` | varchar |  | Banka şubesi * |
| `BANKACCOUNTS` | varchar |  | Banka hesabı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `FICHEREF` + `FICHETYPE` + `GUARANTORNR`
