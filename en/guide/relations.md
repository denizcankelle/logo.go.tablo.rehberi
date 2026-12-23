# Table Relationships

[← Home](../README.md) · [Türkçe](../../go/iliski-semasi.md)

The field on the arrow points to the `LOGICALREF` field of the other table. Logo usually does not define these links as foreign keys in the database; you build the joins in your query. Company and period prefixes are left out.

## Accounts, materials, invoices and orders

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

## Payments, checks/notes, cash desk and bank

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

## General ledger

```mermaid
erDiagram
    EMFICHE ||--o{ EMFLINE : "ACCFICHEREF"
    EMUHACC ||--o{ EMFLINE : "ACCOUNTREF"
    EMCENTER ||--o{ EMFLINE : "CENTERREF"
    EMFICHE ||--o{ INVOICE : "ACCFICHEREF"
    EMUHACC ||--o{ CRDACREF : "ACCOUNTREF"
    CLCARD ||--o{ CRDACREF : "CARDREF"
```

## Sales, price and supply definitions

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

## Total views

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

## Join conditions

| Link | Condition |
|---|---|
| Invoice → line | `s.INVOICEREF = f.LOGICALREF` |
| Delivery note/slip → line | `s.STFICHEREF = i.LOGICALREF` |
| Order → line | `l.ORDFICHEREF = o.LOGICALREF` |
| Line → material | `i.LOGICALREF = s.STOCKREF AND s.LINETYPE IN (0, 1, 5, 6, 7, 9, 10)` |
| Line → service card | `h.LOGICALREF = s.STOCKREF AND s.LINETYPE = 4` |
| Account transaction → invoice | `f.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 4` |
| Account transaction → account slip | `c.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 5` |
| Payment transaction → invoice | `f.LOGICALREF = p.FICHEREF AND p.MODULENR = 4` |

Fields such as `SOURCEFREF` and `FICHEREF` point to different tables depending on `MODULENR` ([why it matters](common-mistakes.md)).
