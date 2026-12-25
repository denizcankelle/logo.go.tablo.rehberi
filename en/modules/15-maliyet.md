# Cost

[← Home](../README.md) · [Türkçe](../../moduller/15-maliyet.md) · 5 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_PRDCOST`](#lg_xxx_xx_prdcost) | Cost period closing records ‡ |
| [`LG_XXX_XX_COSTDISTFC`](#lg_xxx_xx_costdistfc) | Cost distribution slips * |
| [`LG_XXX_XX_COSTDISTLN`](#lg_xxx_xx_costdistln) | Cost distribution lines * |
| [`LG_XXX_XX_COSTDISTPEG`](#lg_xxx_xx_costdistpeg) | Transaction links of distributed costs * |
| [`LG_XXX_XX_STLNINFCOEF`](#lg_xxx_xx_stlninfcoef) | Inflation adjustment coefficients of material transactions * |

## LG_XXX_XX_PRDCOST

Cost period closing records ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PRDENDDATE` | datetime |  | Period closing date * |
| `PRDENDTIME` | int |  | Period closing date * |
| `PRDCOSTTYPE` | smallint |  | Cost type * |
| `ITEMREF` | int |  | Material card reference * |
| `LINENR` | smallint |  | Line number * |
| `INVENCOSTTYPE` | smallint |  | Source type * |
| `INVENCOSTGRPNR` | smallint |  | Warehouse cost group * |
| `INVENCOSTWSREF` | int |  | Workstation reference * |
| `STTRANSREF` | int |  | Material transaction reference * |
| `TOTAMNT` | float |  | Total quantity * |
| `TOTVAL` | float |  | Total value * |
| `TOTCURR` | float |  | RC value * |
| `TOTDIFFVAL` | float |  | Price difference quantity * |
| `TOTDIFFCURR` | float |  | RC price difference amount * |
| `MAINUNITREF` | int |  | Main unit reference * |
| `TOTATAXVAL` | float |  | Additional tax total * |
| `TOTATAXCURR` | float |  | Additional tax total (reporting currency) * |
| `TOTINF` | float |  | Total inflation value * |
| `TOTDIFFINF` | float |  | Total price difference index value * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) |  |
| `MAINUNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_XX_COSTDISTFC

Cost distribution slips *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHENO` | varchar |  | Slip number * |
| `DATE_` | datetime |  | Date * |
| `FTIME` | int |  | Time * |
| `DOCODE` | varchar |  | Document number * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `ACCOUNTED` | smallint |  | Posted to G/L * |
| `ACCFICHEREF` | int |  | G/L slip reference * |
| `ACCOUNTEDCNT` | smallint |  | G/L posting count * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `WFSTATUS` | int |  | Workflow status * |
| `APPROVE` | smallint |  | Lock/approval status * |
| `APPROVEDATE` | datetime |  | Lock/approval date * |
| `TRCODE` | smallint |  | Transaction type * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `PARENTFCTYPE` | smallint |  | Parent slip type * |
| `PARENTFCREF` | int |  | Parent slip reference * |
| `PROJECTREF` | int |  | Project reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |

## LG_XXX_XX_COSTDISTLN

Cost distribution lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SRVREF` | int |  | Service card reference * |
| `DATE_` | datetime |  | Date * |
| `FTIME` | int |  | Time * |
| `COSTDISTFCREF` | int |  | Cost distribution slip reference * |
| `SRVFICHEREF` | int |  | Service slip reference * |
| `SRVTRANSREF` | int |  | Material transaction reference * |
| `LINENR` | smallint |  | Line number * |
| `SRVDISTTYPE` | smallint |  | Distribution type (1: Material value, 2: Material quantity, 3: Weight) * |
| `DISTTOTAL` | float |  | Total to be distributed * |
| `SRVACCREF` | int |  | G/L account reference * |
| `SRVCENTERREF` | int |  | Cost center reference * |
| `WFSTATUS` | int |  | Workflow status * |
| `TRCODE` | smallint |  | Transaction type * |
| `DISTTOTALUFRS` | float |  | Total distributed (IFRS) * |
| `FICHETYPE` | smallint |  | Slip type * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SRVCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_COSTDISTPEG

Transaction links of distributed costs *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `COSTDISTFCREF` | int |  | Cost distribution slip reference * |
| `COSTDISTLNREF` | int |  | Cost distribution line reference * |
| `SRVFICHEREF` | int |  | Service slip reference * |
| `SRVTRANSREF` | int |  | Material transaction reference * |
| `INVOICEREF` | int |  | Invoice reference * |
| `STFICHEREF` | int |  | Material slip reference * |
| `STTRANSREF` | int |  | Material transaction reference * |
| `PARENTSTTRREF` | int |  | Parent material transaction reference * |
| `EXIMWHFCREF` | int |  | Import/export warehouse slip reference * |
| `EXIMWHLNREF` | int |  | Import/export warehouse transaction reference * |
| `LINENR` | smallint |  | Line number * |
| `ITEMREF` | int |  | Material card reference * |
| `TOTALAMNT` | float |  | Quantity * |
| `UNITPRICE` | float |  | Unit price * |
| `UNITRPPRICE` | float |  | Unit price (RC) * |
| `ADDEXPENSE` | float |  | Distributed expense * |
| `ADDRPEXPENSE` | float |  | Distributed expense (RC) * |
| `ISDISTRIBUTED` | smallint |  | 0: Costs will not be distributed, 1: Costs will be distributed * |
| `DISTRATE` | float |  | Distribution rate * |
| `DISTTOTAL` | float |  | Total to be distributed * |
| `STACCREF` | int |  | G/L account reference * |
| `STCENTERREF` | int |  | Cost center reference * |
| `WFSTATUS` | int |  | Workflow status * |
| `RECVSTTRANSREF` | int |  | Reference of the material transaction receiving the distribution * |
| `VARIANTREF` | int |  | Variant reference * |
| `TRCODE` | smallint |  | Transaction type * |
| `ADDEXPENSEUFRS` | float |  | Distributed expense (IFRS) * |
| `ADDRPEXPENSEUFRS` | float |  | Distributed expense (IFRS, RC) * |
| `DISTTOTALUFRS` | float |  | Total distributed (IFRS) * |
| `PRDCOSTTRREF` | int |  | Production cost transaction reference * |
| `TRANTYPE` | smallint |  | Type * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `STCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_STLNINFCOEF

Inflation adjustment coefficients of material transactions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHEREF` | int |  | Not in use * |
| `INVREF` | int |  | Not in use * |
| `LINEREF` | int |  | Not in use * |
| `FICHEDATE` | datetime |  | Not in use * |
| `COEFARR0 … COEFARR13` | float |  | Not in use (14 fields) * |
