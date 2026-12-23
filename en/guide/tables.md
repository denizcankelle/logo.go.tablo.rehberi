# Logo GO: Most Used Tables and Codes

[← Home](../README.md) · [Türkçe](../../go/tablolar.md)

## How to read table names

| Pattern | Meaning | Example |
|---|---|---|
| `LG_XXX_XX_TABLE` | Transaction table for a company and period | `LG_001_01_INVOICE` |
| `LG_XXX_TABLE` | Card/definition table for a company | `LG_001_CLCARD` |
| `LV_XXX_XX_TABLE` | View that totals are read from | `LV_001_01_STINVTOT` |
| `LG_TABLE`, `L_TABLE` | Table shared by all companies | `L_CAPIFIRM` |

`XXX` is the company number and `XX` is the period number.

In the GO 3 and GO Wings queries we examined, stock, customer/vendor account and G/L totals are read from the `LV_` views, not from the tables themselves: `STINVTOT`, `GNTOTST`, `VRNTINVTOT`, `GNTOTCL`, `EMUHTOT`. The reports in this guide are written the same way.

## Main tables

| Table | Contents | Key fields |
|---|---|---|
| [`LG_XXX_CLCARD`](../modules/03-cari.md#lg_xxx_clcard) | Customer/vendor account cards | `CODE`, `DEFINITION_`, `TAXNR` |
| [`LG_XXX_XX_CLFLINE`](../modules/03-cari.md#lg_xxx_xx_clfline) | Customer/vendor account transactions | `CLIENTREF`, `DATE_`, `MODULENR`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_ITEMS`](../modules/01-malzeme.md#lg_xxx_items) | Material cards | `CODE`, `NAME`, `CARDTYPE`, `STGRPCODE` |
| [`LG_XXX_XX_STFICHE`](../modules/01-malzeme.md#lg_xxx_xx_stfiche) | Material slip and delivery note headers | `TRCODE`, `FICHENO`, `DATE_`, `INVOICEREF` |
| [`LG_XXX_XX_STLINE`](../modules/01-malzeme.md#lg_xxx_xx_stline) | Invoice, delivery note and slip lines | `STOCKREF`, `INVOICEREF`, `STFICHEREF`, `LINETYPE`, `AMOUNT`, `PRICE`, `LINENET` |
| [`LG_XXX_XX_GNTOTST`](../modules/01-malzeme.md#lg_xxx_xx_gntotst) | Current stock by warehouse | `STOCKREF`, `INVENNO`, `ONHAND`, `RESERVED` |
| [`LG_XXX_XX_STINVTOT`](../modules/01-malzeme.md#lg_xxx_xx_stinvtot) | Daily warehouse totals | `STOCKREF`, `INVENNO`, `DATE_`, `ONHAND` |
| [`LG_XXX_XX_INVOICE`](../modules/04-fatura.md#lg_xxx_xx_invoice) | Invoice headers | `TRCODE`, `FICHENO`, `DATE_`, `CLIENTREF`, `NETTOTAL` |
| [`LG_XXX_XX_ORFICHE`](../modules/05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | Order headers | `TRCODE`, `FICHENO`, `DATE_`, `CLIENTREF`, `STATUS` |
| [`LG_XXX_XX_ORFLINE`](../modules/05-siparis-ve-talep.md#lg_xxx_xx_orfline) | Order lines | `ORDFICHEREF`, `STOCKREF`, `AMOUNT`, `SHIPPEDAMOUNT` |
| [`LG_XXX_XX_CSCARD`](../modules/08-cek-ve-senet.md#lg_xxx_xx_cscard) | Checks and promissory notes | `DOC`, `CURRSTAT`, `DUEDATE`, `AMOUNT` |
| [`LG_XXX_XX_KSLINES`](../modules/09-kasa.md#lg_xxx_xx_kslines) | Cash desk transactions | `CARDREF`, `DATE_`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_XX_BNFLINE`](../modules/10-banka.md#lg_xxx_xx_bnfline) | Bank transactions | `BNACCREF`, `DATE_`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_XX_PAYTRANS`](../modules/11-odeme.md#lg_xxx_xx_paytrans) | Payments/collections and debt closing | `CARDREF`, `DATE_`, `TOTAL`, `PAID` |
| [`LG_XXX_EMUHACC`](../modules/13-muhasebe.md#lg_xxx_emuhacc) | Chart of accounts | `CODE`, `DEFINITION_` |
| [`LG_XXX_XX_EMFLINE`](../modules/13-muhasebe.md#lg_xxx_xx_emfline) | G/L slip lines | `ACCOUNTREF`, `ACCFICHEREF`, `DATE_`, `DEBIT`, `CREDIT` |

Tables ending in `*` were not seen in a GO source; they were taken from the Tiger guide. Tables ending in `‡` were seen only in queries written for both GO and Tiger.

## Supporting tables

| Table | Contents | Key fields |
|---|---|---|
| [`LG_SLSMAN`](../modules/06-satis-ve-fiyat.md#lg_slsman) | Salespeople (shared by all companies) | `FIRMNR`, `CODE`, `DEFINITION_` |
| [`LG_XXX_SLSCLREL`](../modules/06-satis-ve-fiyat.md#lg_xxx_slsclrel) | Links between salespeople and customer/vendor accounts | `SALESMANREF`, `CLIENTREF` |
| [`LG_XXX_INVDEF`](../modules/01-malzeme.md#lg_xxx_invdef) | Stock levels of the material by warehouse | `ITEMREF`, `INVENNO`, `MINLEVEL`, `SAFELEVEL`, `MAXLEVEL` |
| [`LG_XXX_PRCLIST`](../modules/06-satis-ve-fiyat.md#lg_xxx_prclist) | Purchase and sales prices | `CARDREF`, `PTYPE`, `PRICE`, `BEGDATE`, `ENDDATE` |
| [`LG_XXX_SHIPINFO`](../modules/03-cari.md#lg_xxx_shipinfo) | Shipping addresses | `CLIENTREF`, `CODE`, `ADDR1`, `CITY` |
| [`LG_XXX_PROJECT`](../modules/19-proje.md#lg_xxx_project) | Projects | `CODE`, `NAME` |
| [`LG_XXX_VARIANT`](../modules/02-birim-ve-varyant.md#lg_xxx_variant) | Material variants ‡ | `ITEMREF`, `CODE`, `NAME` |
| [`LG_XXX_SUPPASGN`](../modules/24-tedarikci-degerlendirme.md#lg_xxx_suppasgn) | Vendors of the material ‡ | `ITEMREF`, `CLIENTREF`, `PRIORITY` |
| [`LG_XXX_XX_EINVOICEDET`](../modules/17-e-belge.md#lg_xxx_xx_einvoicedet) | e-invoice (e-Fatura) details * | `INVOICEREF` |
| [`LG_XXX_XX_EARCHIVEDET`](../modules/17-e-belge.md#lg_xxx_xx_earchivedet) | e-archive invoice ("e-Arşiv") details | `INVOICEREF` |
| [`LG_XXX_XX_APPROVAL`](../modules/20-is-akisi.md#lg_xxx_xx_approval) | Approval records * | `LOGICALREF` |
| [`LG_XXX_XX_HISTORY`](../modules/22-dokuman-ve-rapor.md#lg_xxx_xx_history) | Record change history (by period) | `DATAREF`, `TABLEID`, `MODIFTXT` |
| [`L_CAPIPERIOD`](../modules/23-sistem.md#l_capiperiod) | Company periods | `FIRMNR`, `NR`, `BEGDATE`, `ENDDATE` |
| [`L_CAPIUSER`](../modules/23-sistem.md#l_capiuser) | Users | `NR`, `NAME` |
| [`L_DAILYEXCHANGES`](../modules/21-genel-tanimlar.md#l_dailyexchanges) | Daily exchange rates ‡ | `DATE_`, `CRTYPE`, `RATES1` |

## Total views

| View | Used for | Key fields |
|---|---|---|
| [`LV_XXX_XX_GNTOTST`](../modules/25-lv-gorunumleri.md#lv_xxx_xx_gntotst) | Current warehouse stock | `STOCKREF`, `INVENNO`, `ONHAND` |
| [`LV_XXX_XX_STINVTOT`](../modules/25-lv-gorunumleri.md#lv_xxx_xx_stinvtot) | Warehouse stock by date | `STOCKREF`, `INVENNO`, `DATE_`, `ONHAND` |
| [`LV_XXX_XX_VRNTINVTOT`](../modules/25-lv-gorunumleri.md#lv_xxx_xx_vrntinvtot) | Variant stock by date | `VARIANTREF`, `INVENNO`, `ONHAND` |
| [`LV_XXX_XX_GNTOTCL`](../modules/25-lv-gorunumleri.md#lv_xxx_xx_gntotcl) | Customer/vendor account balance | `CARDREF`, `TOTTYP`, `DEBIT`, `CREDIT` |
| [`LV_XXX_XX_CLTOTFIL`](../modules/25-lv-gorunumleri.md#lv_xxx_xx_cltotfil) | Monthly customer/vendor account totals | `CARDREF`, `MONTH_`, `DEBIT`, `CREDIT` |
| [`LV_XXX_XX_EMUHTOT`](../modules/25-lv-gorunumleri.md#lv_xxx_xx_emuhtot) | Trial balance | `ACCOUNTREF`, `TOTTYPE`, `MONTH_`, `DEBIT`, `CREDIT` |
| [`LV_XXX_XX_STINVENS`](../modules/25-lv-gorunumleri.md#lv_xxx_xx_stinvens) | Monthly purchase and sales totals | `STOCKREF`, `MONTH_`, `SALES_AMOUNT`, `PURCHASES_AMOUNT` |
| [`LV_XXX_XX_SRVTOT`](../modules/25-lv-gorunumleri.md#lv_xxx_xx_srvtot) | Monthly service totals | `CARDREF`, `MONTH_`, `TOTALS_AMOUNT` |

All views: [LV views](../modules/25-lv-gorunumleri.md)

## Invoice types (`INVOICE.TRCODE`)

| Code | Invoice |
|---|---|
| 1 | Purchase |
| 2 | Retail sales return |
| 3 | Wholesale return |
| 4 | Service received |
| 5 | Proforma received |
| 6 | Purchase return |
| 7 | Retail sales |
| 8 | Wholesale |
| 9 | Service issued |
| 10 | Proforma issued |
| 13 | Price difference received |
| 14 | Price difference issued |
| 26 | Farmer receipt |

## Material slip types (`STFICHE.TRCODE`, `STLINE.TRCODE`)

| Code | Slip |
|---|---|
| 1 | Purchase delivery note |
| 2 | Retail sales return delivery note |
| 3 | Wholesale return delivery note |
| 4 | Outgoing consignment return delivery note |
| 5 | Incoming consignment delivery note |
| 6 | Purchase return delivery note |
| 7 | Retail sales delivery note |
| 8 | Wholesale delivery note |
| 9 | Outgoing consignment delivery note |
| 10 | Incoming consignment return delivery note |
| 11 | Scrap slip |
| 12 | Consumption slip |
| 13 | Receipt from production slip |
| 14 | Opening balance slip |
| 25 | Warehouse transfer slip |
| 26 | Farmer delivery note |
| 50 | Count surplus slip |
| 51 | Count shortage slip |

Production is not part of the GO 3 and GO Wings main package; code 13 comes from the list shared with Tiger.

## Line types (`STLINE.LINETYPE`)

| Code | Line |
|---|---|
| 0 | Material |
| 1 | Promotion |
| 2 | Discount |
| 3 | Expense |
| 4 | Service |
| 5 | Deposit |
| 6 | Mixed package |
| 7 | Mixed package line |
| 8 | Fixed asset |
| 9 | Additional material |
| 10 | Material class |
| 11 | Subcontracting |

## Checks and promissory notes (`CSCARD`)

`DOC`: 1 customer check, 2 customer note, 3 own check, 4 own note payable.

| `CURRSTAT` | Status |
|---|---|
| 1 | In portfolio |
| 2 | Endorsed |
| 3 | Given as collateral |
| 4 | Sent for collection |
| 5 | Protested and sent for collection |
| 6 | Returned |
| 7 | Protested |
| 8 | Collected |
| 9 | Own check |
| 10 | Own note payable |
| 11 | Bounced |
| 12 | Uncollectible |

## Orders (`ORFICHE`)

`TRCODE`: 1 received (sales) order, 2 placed (purchase) order. `STATUS`: 1 proposal, 2 cannot be shipped, 4 can be shipped.

## Price card (`PRCLIST`)

`PTYPE`: 1 purchase price, 2 sales price.

## G/L slip types (`EMFICHE.TRCODE`)

`TRCODE`: 1 opening, 2 collection, 3 payment, 4 general journal, 5 special, 6 exchange rate difference, 7 closing. The GO 3 manual adds inflation accounting and IFRS adjustment slips to these.

## Debit and credit

In customer/vendor account, cash desk and bank transactions, `SIGN` is 0 for debit and 1 for credit.
