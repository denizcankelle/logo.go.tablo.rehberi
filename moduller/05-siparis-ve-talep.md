# Sipariş ve Talep Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) | Sipariş fişlerinin başlık bilgileri | 82 |
| [`LG_XXX_XX_ORFLINE`](#lg_xxx_xx_orfline) | Sipariş fişi satırları | 108 |
| [`LG_XXX_XX_ORDPEGGING`](#lg_xxx_xx_ordpegging) | Satınalma siparişi karşılama bağlantıları * | 25 |
| [`LG_XXX_XX_DEMANDFICHE`](#lg_xxx_xx_demandfiche) | Talep fişleri * | 37 |
| [`LG_XXX_XX_DEMANDLINE`](#lg_xxx_xx_demandline) | Talep fişi satırları * | 74 |
| [`LG_XXX_XX_DEMANDPEGGING`](#lg_xxx_xx_demandpegging) | Talep karşılama bağlantıları * | 33 |

## LG_XXX_XX_ORFICHE

Sipariş fişlerinin başlık bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRCODE` | smallint |  | Fiş Türü (1: Alınan siparişler; 2: Verilen siparişler) |
| `FICHENO` | varchar | 9 | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `RECVREF` | int |  | Müşteri Cari Hesap Referansı * |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `UPDCURR` | smallint |  | İrsaliyeye ya da faturaya aktarıldığında fiyatlandırma dövizi güncellenecek * |
| `ADDDISCOUNTS` | float |  | Ek İndirimler * |
| `TOTALDISCOUNTS` | float |  | Toplam İndirimler * |
| `TOTALDISCOUNTED` | float |  | İndirimler Satır Toplamı * |
| `ADDEXPENSES` | float |  | Ek Masraflar * |
| `TOTALEXPENSES` | float |  | Toplam Masraflar * |
| `TOTALPROMOTIONS` | float |  | Toplam Promosyonlar * |
| `TOTALVAT` | float |  | Toplam KDV * |
| `GROSSTOTAL` | float |  | Toplam * |
| `NETTOTAL` | float |  | Net Toplam |
| `REPORTRATE` | float |  | RD Kuru * |
| `REPORTNET` | float |  | RD Tutarı * |
| `GENEXP1` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP2` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP3` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP4` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP5` | varchar | 51 | Fiş genel açıklaması * |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı * |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı * |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap * |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `STATUS` | smallint |  | Onay bilgisi (1: Öneri, 2: Sevkedilemez, 4: Sevkedilebilir) |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı * |
| `SHPTYPCOD` | varchar | 13 | Teslimat Şekli * |
| `SHPAGNCOD` | varchar | 13 | Taşıyıcı Kodu * |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) * |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) * |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu * |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) * |
| `FACTORYNR` | smallint |  | Fabrika Numarası * |
| `TIME_` | int |  | Zaman |
| `SOURCECOSTGRP` | smallint |  | Kaynak Ambar Maliyet Grubu * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `SHIPINFOREF` | int |  | Teslimat Bilgisi referansı |
| `CUSTORDNO` | varchar | 25 | Müşteri Sipariş Fişi Numarası * |
| `SENDCNT` | smallint |  | Gönderilenlerin Sayısı * |
| `DLVCLIENT` | smallint |  | Teslimat Adresi Müşteri Tipi * |
| `DOCTRACKINGNR` | varchar | 21 | Belge İzleme Numarası * |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi * |
| `OFFERREF` | int |  | Teklifler log. referansı * |
| `OFFALTREF` | int |  | Teklif Alternatif log. referansı * |
| `TYP` | smallint |  | Değer (0:Sipariş) * |
| `ALTNR` | smallint |  | Kullanımda Değil * |
| `ADVANCEPAYM` | float |  | Kullanımda Değil * |
| `TRCURR` | smallint |  | İD Türü * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `TRNET` | float |  | İşlem dövizi tutarı * |
| `PAYMENTTYPE` | smallint |  | Ödeme türü * |
| `ONLYONEPAYLINE` | smallint |  | Tek satırlı ödeme hareketi * |
| `OPSTAT` | smallint |  | Hareket durumu * |
| `WITHPAYTRANS` | smallint |  | Ödemeli / Ödemesiz? * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı * |
| `UPDTRCURR` | smallint |  | Güncellenen İşlem Dövizi * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDDATE`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `RECVREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `EXTENREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](20-is-akisi.md#lg_xxx_wftask) |  |

**İndeksler:** `TRCODE` + `FICHENO`; `TRCODE` + `DATE_`; `CLIENTREF` + `TRCODE` + `DATE_`; `SALESMANREF` + `DATE_` + `TIME_`; `TRCODE`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_ORFLINE

Sipariş fişi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `ORDFICHEREF` | int |  | Sipariş fişi referansı |
| `CLIENTREF` | int |  | Cari Hesap referansı * |
| `LINETYPE` | smallint |  | Satır türü (0: Malzeme satırı; 1: Promosyon; 2: İndirim; 3: Masraf; 4: Hizmet; 5: Depozito; 6: Karma koli satırı; 7: Karma koli detayı; 8: Sabit kıymet satırı) |
| `PREVLINEREF` | int |  | Üst Malzeme Sınıfı Satır Referansı * |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası * |
| `DETLINE` | int |  | Malzeme sınıfı detay satırı (0 : Hayır, 1 : Evet) * |
| `LINENO_` | smallint |  | Satır Numarası |
| `TRCODE` | smallint |  | Fiş Türü (1: Alınan siparişler; 2: Verilen siparişler) * |
| `DATE_` | datetime |  | Tarih * |
| `GLOBTRANS` | smallint |  | İndirim / Masraf ve Promosyon Satırları (0: Satır; 1: Genel) * |
| `CALCTYPE` | smallint |  | Hesaplama Türü (0: Yüzde %; 1: Fonksiyon f(x); 2: Tutar TL) * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `VATACCREF` | int |  | KDV muhasebe hesabı referansı * |
| `VATCENTERREF` | int |  | KDV masraf merkezi referansı * |
| `PRACCREF` | int |  | Promosyon muhasebe hesabı referansı * |
| `PRCENTERREF` | int |  | Promosyom masraf merkezi referansı * |
| `PRVATACCREF` | int |  | Promosyon KDV Genel Muhasebe Hesabı Numarası * |
| `PRVATCENREF` | int |  | Promosyon KDV Masraf Merkezi referansı * |
| `PROMREF` | int |  | Promosyon kartı referansı * |
| `SPECODE` | varchar | 17 | Özel Kod * |
| `DELVRYCODE` | varchar | 5 | Teslimat Kodu * |
| `AMOUNT` | float |  | Miktar |
| `PRICE` | float |  | Fiyat |
| `TOTAL` | float |  | Toplam * |
| `SHIPPEDAMOUNT` | float |  | Sevkedilen Miktar |
| `DISCPER` | float |  | İndirim yüzdesi * |
| `DISTCOST` | float |  | Satıra Dağıtılan Maliyet (Karma Koli) * |
| `DISTDISC` | float |  | Satıra Dağıtılan İndirim (Karma Koli) * |
| `DISTEXP` | float |  | Satıra Dağıtılan Masraf (Karma Koli) * |
| `DISTPROM` | float |  | Satıra Dağıtılan Promosyon (Karma Koli) * |
| `VAT` | float |  | KDV * |
| `VATAMNT` | float |  | Net KDV Tutarı * |
| `VATMATRAH` | float |  | KDV matrahı * |
| `LINEEXP` | varchar | 31 | Satır Açıklaması * |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Çevrim Katsayısı |
| `UINFO2` | float |  | Çevrim Katsayısı |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) * |
| `VATINC` | smallint |  | KDV dahil / hariç * |
| `CLOSED` | smallint |  | Sipariş kapandı |
| `DORESERVE` | smallint |  | Malzeme Rezerve Edilecek * |
| `INUSE` | smallint |  | Kullanımda * |
| `DUEDATE` | datetime |  | Teslimat Tarihi * |
| `PRCURR` | smallint |  | Fiyatlandırma dövizi kuru * |
| `PRPRICE` | float |  | Fiyat (Fiyatlandırma dövizi) * |
| `REPORTRATE` | float |  | Fiyat (Raporlama dövizi) * |
| `BILLEDITEM` | int |  | Faturalanacak Malzeme * |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı * |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı * |
| `CPSTFLAG` | smallint |  | Karma Koli Satırı * |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `SOURCECOSTGRP` | smallint |  | Ambar maliyet grubu * |
| `BRANCH` | smallint |  | İşyeri * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `LINENET` | float |  | Net Satır Toplamı * |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı * |
| `STATUS` | smallint |  | Onay bilgisi (1 : Öneri, 2 : Sevkedilemez, 4 : Sevkedilebilir) |
| `DREF` | smallint |  | Satır Dağıtım Şablonları Kayıt Referansı * |
| `TRGFLAG` | smallint |  | Trigger işareti (0: Trigger kullanılacak; 1: Trigger kullanılmayacak) * |
| `FACTORYNR` | smallint |  | Fabrika Numarası * |
| `TIME_` | int |  | Zaman * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `NETDISCFLAG` | smallint |  | Net İndirim Satırı ve Tutar İşareti * |
| `NETDISCPERC` | float |  | Net İndirim Oranı (%) * |
| `NETDISCAMNT` | float |  | Net İndirim Tutarı * |
| `CONDITIONREF` | int |  | Satınalma / Satış koşulları referansı * |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı * |
| `ONVEHICLE` | float |  | Dağıtımda * |
| `CAMPAIGNREFS1` … `CAMPAIGNREFS5` | int |  | Kampanya Kartı Referansı † (5 alan) * |
| `POINTCAMPREF` | int |  | Kampanya puanı referansı * |
| `CAMPPOINT` | float |  | Kampanya Puanı * |
| `PROMCLASITEMREF` | int |  | Promosyon sınıfı referansı (kampanyadan) * |
| `REASONFORNOTSHP` | smallint |  | Sevk edilememe nedeni * |
| `CMPGLINEREF` | int |  | Kampanya Satırı Referansı * |
| `PRRATE` | float |  | Fiyatlandırma dövizi kuru * |
| `GROSSUINFO1` | float |  | Brüt Çevrim Katsayısı 1 * |
| `GROSSUINFO2` | float |  | Brüt Çevrim Katsayısı 2 * |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `DEMPEGGEDAMNT` | float |  | Talep karşılamada kullanılan miktar * |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir * |
| `OFFERREF` | int |  | Teklifler referansı * |
| `ORDERPARAM` | smallint |  | Kullanımda Değil * |
| `ITEMASGREF` | int |  | Kullanımda Değil * |
| `EXIMAMOUNT` | float |  | İthalat/İhracat Miktarı * |
| `OFFTRANSREF` | int |  | Teklif işlemi log. referansı * |
| `ORDEREDAMOUNT` | float |  | Sipariş miktarı * |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi * |
| `TRCURR` | smallint |  | İD Türü * |
| `TRRATE` | float |  | İşlem dövizi kuru * |
| `WITHPAYTRANS` | smallint |  | Ödemeli / Ödemesiz? * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `VARIANTREF` | int |  | Malzeme varyantı referansı |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | `LINETYPE = 0, 5, 6, 7` |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROMREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `PREVLINEREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PREVLINENO` | [`LG_XXX_XX_ORFLINE`](#lg_xxx_xx_orfline) |  |
| `STOCKREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) | `LINETYPE = 1` |
| `STOCKREF` | [`LG_XXX_DECARDS`](06-satis-ve-fiyat.md#lg_xxx_decards) | `LINETYPE = 2, 3` |
| `STOCKREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | `LINETYPE = 4` |
| `STOCKREF` | [`LG_XXX_FAREGIST`](14-sabit-kiymet.md#lg_xxx_faregist) | `LINETYPE = 8` |
| `CAMPAIGNREFS1` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS2` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS3` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS4` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS5` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `POINTCAMPREF` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `PROMCLASITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CMPGLINEREF` | [`LG_XXX_CMPGNLINE`](06-satis-ve-fiyat.md#lg_xxx_cmpgnline) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

**İndeksler:** `STOCKREF` + `DATE_` + `TRCODE` + `ORDFICHEREF`; `DATE_` + `TRCODE` + `STOCKREF` + `ORDFICHEREF`; `ORDFICHEREF` + `LINENO_`; `CLIENTREF` + `DATE_` + `TRCODE`; `SALESMANREF` + `STOCKREF` + `TRCODE`; `UOMREF`; `PREVLINEREF` + `PREVLINENO` + `ORDFICHEREF`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_ORDPEGGING

Satınalma siparişi karşılama bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `PURORDLNREF` | int |  | Verilen sipariş satır referansı * |
| `PURORDFREF` | int |  | Verilen sipariş fiş referansı * |
| `PARENTTYPE` | smallint |  | Talep/Kaynak Türü (0=Manüel 1=MPS 2=MRP 4=Satış Siparişleri) * |
| `PARENTREF` | int |  | Alınan sipariş referansı * |
| `ITEMALTER` | smallint |  | Alternatif Malzeme Kullanımı * |
| `ITEMREF` | int |  | Alternatif Malzeme Referansı * |
| `UNITREF` | int |  | Alternatif Birim Referansı * |
| `MAINITEMREF` | int |  | Malzeme referansı * |
| `MAINUNITREF` | int |  | Birim referansı * |
| `MEETAMNT` | float |  | Alternatif İlişkili Miktar * |
| `MAINMEETAMNT` | float |  | İlişkili Miktar * |
| `SUPPLIERREF` | int |  | Verilen sipariş cari hesap referansı * |
| `CUSTREF` | int |  | Alınan sipariş cari hesap referansı * |
| `LINETYPE` | smallint |  | Satır Tipi * |
| `DETLINE` | smallint |  | Detay Satırı * |
| `PREVLINEREF` | int |  | Talep Tespiti referansı * |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası * |
| `LINENO_` | smallint |  | Satır Numarası * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `MAINVARIANTREF` | int |  | Ana varyant referansı * |
| `SALEORDFREF` | int |  | Satış siparişi fişi referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `PARENTTYPE` + `PARENTREF`; `PURORDLNREF`


## LG_XXX_XX_DEMANDFICHE

Talep fişleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `FICHENO` | varchar | 17 | Fiş Numarası * |
| `DATE_` | datetime |  | Tarih * |
| `TIME_` | int |  | Zaman * |
| `DOCODE` | varchar | 9 | Belge Numarası * |
| `STATUS` | smallint |  | Durumu * |
| `SPECODE` | varchar | 11 | Özel Kod * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `SOURCEINDEX` | smallint |  | Kaynak Ambar Numarası * |
| `BRANCH` | smallint |  | Şube * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `FACTORYNR` | smallint |  | Fabrika Numarası * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `DEMANDTYPE` | smallint |  | Talep Türü * |
| `DEMANDREF` | int |  | MRPHEAD referansı * |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap * |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir * |
| `USERNO` | smallint |  | Kullanıcı numarası * |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `PERREF` | int |  | Çalışan referansı * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `PRINTDATE` | datetime |  | Yazdırma tarihi * |
| `NOTIFYCRDREF` | int |  | Bildirim yapılacak cari hesap referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](20-is-akisi.md#lg_xxx_wftask) |  |

**İndeksler:** `DEMANDTYPE` + `FICHENO`; `DEMANDTYPE` + `DATE_` + `TIME_`


## LG_XXX_XX_DEMANDLINE

Talep fişi satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DEMANDFICHEREF` | int |  | Talep Fişi referansı * |
| `ITEMREF` | int |  | Malzemeler referansı * |
| `CLIENTREF` | int |  | Müşteri Kartı referansı * |
| `AMOUNT` | float |  | Tutar * |
| `MEETAMNT` | float |  | Sevkedilen Miktar * |
| `CANCAMOUNT` | float |  | Birim seti log. referansı * |
| `UOMREF` | int |  | Birim seti log. referansı * |
| `USREF` | int |  | Birim seti log. referansı * |
| `UINFO1` … `UINFO8` | float |  | Çevrim Katsayısı (8 alan) * |
| `MEETTYPE` | smallint |  | Teslimat Şekli (0=Alış Siparişi; 1=Üretim Emri; 2=Ambar Fişi) * |
| `PROCUREDATE` | datetime |  | Temin tarihi * |
| `SOURCEINDEX` | smallint |  | Kaynak Ambar Numarası * |
| `BRANCH` | smallint |  | Şube * |
| `DEPARTMENT` | smallint |  | Bölüm * |
| `FACTORYNR` | smallint |  | Fabrika Numarası * |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı * |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı * |
| `SPECODE` | varchar | 17 | Özel Kod * |
| `LINEEXP` | varchar | 51 | Satır Açıklaması * |
| `STATUS` | smallint |  | Durumu * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `PAYDEFREF` | int |  | Ödeme planı log. referansı * |
| `LINETYPE` | smallint |  | Satır Tipi * |
| `CYPHCODE` | varchar | 11 | Yetki Kodu * |
| `CPSTFLAG` | smallint |  | Karma Koli Satırı * |
| `DETLINE` | smallint |  | Detay Satırı * |
| `PREVLINEREF` | int |  | Malzemeler referansı * |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası * |
| `LINENO_` | smallint |  | Satır Numarası * |
| `USERNAME` | varchar | 25 | Kullanıcı adı * |
| `FICHEDATE` | datetime |  | Fiş Tarihi * |
| `MRPLINEREF` | int |  | MRPLINEREF referansı * |
| `MRPHEADREF` | int |  | MRPHEADREF referansı * |
| `ALTITEMUSE` | smallint |  | Alternatif malzeme kullanımı * |
| `MRPHEADTYPE` | smallint |  | Talep/Teklif Planlama Türü (1=MPS 2=MRP) * |
| `ORDPEGUSE` | smallint |  | Verilen sipariş bağlantıları * |
| `ORDPEGAMOUNT` | float |  | Verilen sipariş bağlantıları miktarı * |
| `PRICE` | float |  | Birim fiyat * |
| `PROCURETIME` | int |  | Temin tarihi * |
| `INVUSEPARAM` | smallint |  | 0: Tüm Ambarlar Kontrol Edilecek 1: Seçilen Ambarlar Kontrol Edilecek * |
| `PRODORDREF` | int |  | Üretim Emirleri referansı * |
| `POLINEREF` | int |  | Üretim Emri Satırları referansı * |
| `DISPLINEREF` | int |  | İş emirleri referansı * |
| `PLNSTFCREF` | int |  | Malzeme Fişleri Referansı * |
| `PLNSTLREF` | int |  | Malzeme Hareketleri referansı * |
| `PLNFICHEPER` | smallint |  | Planlanan fiş periyodu * |
| `REALSRCINDEX` | smallint |  | Talep Satırı Kaynak Ambarı * |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı * |
| `CENTERREF` | int |  | Masraf Merkezi referansı * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `CRSACCOUNTREF` | int |  | Karşı hesap referansı * |
| `CRSCENTERREF` | int |  | Karşı masraf merkezi referansı * |
| `CRSPROJECTREF` | int |  | Karşı proje referansı * |
| `PRCURR` | smallint |  | Fiyatlandırma dövizi türü * |
| `PRPRICE` | float |  | Fiyat (Fiyatlandırma dövizi) * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `MEETWITHSTOCK` | smallint |  | Stoktan karşıla * |
| `FICHETYPE` | smallint |  | Fiş Türü * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `PRODORDTYP` | smallint |  | Üretim emri türü * |
| `BOMTYPE` | smallint |  | Reçete türü * |
| `PRCLISTREF` | int |  | Alış/satış fiyat kartı referansı * |
| `FRCLINEREF` | int |  | Tahmin satırı referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `DEMANDFICHEREF` + `LINENO_`; `PROCUREDATE`; `DEMANDFICHEREF` + `PREVLINEREF` + `PREVLINENO`; `FICHEDATE`; `BOMREVREF`


## LG_XXX_XX_DEMANDPEGGING

Talep karşılama bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `DEMANDLINEREF` | int |  | Talep Satırı referansı * |
| `DEMANDFICHEREF` | int |  | Talep Fişi referansı * |
| `PARENTTYPE` | smallint |  | Talep/Kaynak Türü (0=Manüel 1=MPS 2=MRP) * |
| `PARENTREF` | int |  | MRPHEAD (Alt Tür = 1 ==>) * |
| `CHILDTYPE` | smallint |  | Talep Karşılama Türü (0=Verilen sipariş; 1=Üretim emri; 2=Ambar fişi; 3=Stoktan Karşılanan) * |
| `CHILDREF` | int |  | ALTMALZREF (0=Manual; 1=MPS; 2=MRP; 0=Manual; 1=MPS; 2=MRP; 0=Manual; 1=MPS; 2=MRP; 0=Manual; 1=MPS) * |
| `ITEMALTER` | smallint |  | Alternatif Malzeme Temini * |
| `ITEMREF` | int |  | Malzemeler referansı * |
| `UNITREF` | int |  | Birim seti log. referansı * |
| `MAINITEMREF` | int |  | Malzemeler referansı * |
| `MAINUNITREF` | int |  | Birim seti log. referansı * |
| `MEETAMNT` | float |  | Karşılama Miktarı * |
| `MAINMEETAMNT` | float |  | Sevkedilen Ana Malzeme Miktarı * |
| `ORDPERIOD` | int |  | Periyot numarası * |
| `CLIENTREF` | int |  | Müşteri Kartı referansı * |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı * |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı * |
| `LINETYPE` | smallint |  | Satır Tipi * |
| `DETLINE` | smallint |  | Detay Satırı * |
| `PREVLINEREF` | int |  | Talep Tespiti referansı * |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası * |
| `LINENO_` | smallint |  | Satır Numarası * |
| `PAYPLANREF` | int |  | Ödeme Planları * |
| `PRICE` | float |  | Fiyat * |
| `PROJECTREF` | int |  | Proje Referansı * |
| `VARIANTREF` | int |  | Varyant referansı * |
| `MAINVARIANTREF` | int |  | Ana varyant referansı * |
| `FICHETYPE` | smallint |  | Fiş Türü * |
| `BOMTYPE` | smallint |  | Reçete türü * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DEMANDLINEREF` | [`LG_XXX_XX_DEMANDLINE`](#lg_xxx_xx_demandline) |  |
| `DEMANDFICHEREF` | [`LG_XXX_XX_DEMANDFICHE`](#lg_xxx_xx_demandfiche) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

**İndeksler:** `PARENTTYPE` + `PARENTREF`; `CHILDTYPE` + `CHILDREF`; `DEMANDLINEREF` + `CHILDTYPE`; `LINETYPE` + `DEMANDFICHEREF`; `BOMREVREF`
