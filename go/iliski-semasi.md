# Tablo İlişki Şeması

[← Ana sayfa](../README.md)

Okun üstündeki alan, karşı tablonun `LOGICALREF` alanını gösterir. Logo bu bağları genellikle veritabanında yabancı anahtar olarak tanımlamaz; bağlantıyı sorguda siz kurarsınız. Firma ve dönem ön ekleri kısaltıldı.

## Cari, malzeme, fatura ve sipariş

```mermaid
erDiagram
    CLCARD ||--o{ INVOICE : "CLIENTREF"
    CLCARD ||--o{ STFICHE : "CLIENTREF"
    CLCARD ||--o{ ORFICHE : "CLIENTREF"
    CLCARD ||--o{ CLFLINE : "CLIENTREF"
    INVOICE ||--o{ STFICHE : "INVOICEREF"
    INVOICE ||--o{ STLINE : "INVOICEREF"
    STFICHE ||--o{ STLINE : "STFICHEREF"
    ORFICHE ||--o{ ORFLINE : "ORDFICHEREF"
    ORFLINE ||--o{ STLINE : "ORDTRANSREF"
    ITEMS ||--o{ STLINE : "STOCKREF"
    ITEMS ||--o{ ORFLINE : "STOCKREF"
    ITEMS ||--o{ STINVTOT : "STOCKREF"
    UNITSETF ||--o{ ITEMS : "UNITSETREF"
    UNITSETF ||--o{ UNITSETL : "UNITSETREF"
    ITEMS ||--o{ PRCLIST : "CARDREF"
    ITEMS ||--o{ UNITBARCODE : "ITEMREF"
    ITEMS ||--o{ SLTRANS : "ITEMREF"
    SERILOTN ||--o{ SLTRANS : "SLREF"
```

## Ödeme, çek/senet, kasa ve banka

```mermaid
erDiagram
    CLCARD ||--o{ PAYTRANS : "CARDREF"
    PAYPLANS ||--o{ PAYLINES : "PAYPLANREF"
    CSROLL ||--o{ CSTRANS : "ROLLREF"
    CSCARD ||--o{ CSTRANS : "CSREF"
    KSCARD ||--o{ KSLINES : "CARDREF"
    BNCARD ||--o{ BANKACC : "BANKREF"
    BNFICHE ||--o{ BNFLINE : "SOURCEFREF"
    BANKACC ||--o{ BNFLINE : "BNACCREF"
```

## Muhasebe

```mermaid
erDiagram
    EMFICHE ||--o{ EMFLINE : "ACCFICHEREF"
    EMUHACC ||--o{ EMFLINE : "ACCOUNTREF"
    EMCENTER ||--o{ EMFLINE : "CENTERREF"
    EMFICHE ||--o{ INVOICE : "ACCFICHEREF"
    EMUHACC ||--o{ CRDACREF : "ACCOUNTREF"
    CLCARD ||--o{ CRDACREF : "CARDREF"
```

## Satış, fiyat ve tedarik tanımları

```mermaid
erDiagram
    LG_SLSMAN ||--o{ INVOICE : "SALESMANREF"
    LG_SLSMAN ||--o{ ORFICHE : "SALESMANREF"
    LG_SLSMAN ||--o{ SLSCLREL : "SALESMANREF"
    CLCARD ||--o{ SLSCLREL : "CLIENTREF"
    CLCARD ||--o{ SHIPINFO : "CLIENTREF"
    ITEMS ||--o{ INVDEF : "ITEMREF"
    ITEMS ||--o{ SUPPASGN : "ITEMREF"
    CLCARD ||--o{ SUPPASGN : "CLIENTREF"
    ITEMS ||--o{ VARIANT : "ITEMREF"
    PURCHOFFER ||--o{ PURCHOFFERLN : "ORDFICHEREF"
```

## Toplam görünümleri

```mermaid
erDiagram
    ITEMS ||--o{ LV_STINVTOT : "STOCKREF"
    ITEMS ||--o{ LV_GNTOTST : "STOCKREF"
    VARIANT ||--o{ LV_VRNTINVTOT : "VARIANTREF"
    CLCARD ||--o{ LV_GNTOTCL : "CARDREF"
    CLCARD ||--o{ LV_CLTOTFIL : "CARDREF"
    SRVCARD ||--o{ LV_SRVTOT : "CARDREF"
    EMUHACC ||--o{ LV_EMUHTOT : "ACCOUNTREF"
```

## Birleştirme koşulları

| Bağlantı | Koşul |
|---|---|
| Fatura → satır | `s.INVOICEREF = f.LOGICALREF` |
| İrsaliye/fiş → satır | `s.STFICHEREF = i.LOGICALREF` |
| Sipariş → satır | `l.ORDFICHEREF = o.LOGICALREF` |
| Satır → malzeme | `i.LOGICALREF = s.STOCKREF AND s.LINETYPE IN (0, 1, 5, 6, 7, 9, 10)` |
| Satır → hizmet kartı | `h.LOGICALREF = s.STOCKREF AND s.LINETYPE = 4` |
| Cari hareket → fatura | `f.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 4` |
| Cari hareket → cari fişi | `c.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 5` |
| Ödeme hareketi → fatura | `f.LOGICALREF = p.FICHEREF AND p.MODULENR = 4` |

`SOURCEFREF` ve `FICHEREF` gibi alanlar `MODULENR` değerine göre farklı tabloları gösterir ([neden önemli?](sik-yapilan-hatalar.md)).
