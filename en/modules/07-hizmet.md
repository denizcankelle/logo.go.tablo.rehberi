# Service

[← Home](../README.md) · [Türkçe](../../moduller/07-hizmet.md) · 4 tables

| Table | Description |
|---|---|
| [`LG_XXX_SRVCARD`](#lg_xxx_srvcard) | Cards for services received and services provided |
| [`LG_XXX_SRVUNITA`](#lg_xxx_srvunita) | Units assigned to the service card |
| [`LG_XXX_XX_SRVTOT`](#lg_xxx_xx_srvtot) | Monthly purchase/sales totals of service cards (replaced by the LV_XXX_XX_SRVTOT view in newer versions; this table is no longer written to) |
| [`LG_XXX_XX_SRVNUMS`](#lg_xxx_xx_srvnums) | Totals of service cards (replaced by the LV_XXX_XX_SRVNUMS view in newer versions; this table is no longer written to) |

## LG_XXX_SRVCARD

Cards for services received and services provided

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use * |
| `CARDTYPE` | smallint |  | Card type (1: Services received, 2: Services provided) * |
| `CODE` | varchar | 17 | Service card code |
| `DEFINITION_` | varchar | 51 | Service card description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `VAT` | float |  | KDV * |
| `EXTENREF` | int |  | File extension reference * |
| `PAYMENTREF` | int |  | Payment plan reference PAYPLANS * |
| `UNITSETREF` | int |  | Unit set record reference UNITSETF * |
| `WFSTATUS` | int |  | Not in use * |
| `RETURNVAT` | float |  | Sales VAT rate * |
| `IMPORTEXPNS` | smallint |  | Import expenses * |
| `SPECODE2` | varchar |  | Special code 2 |
| `SPECODE3` | varchar |  | Special code 3 |
| `SPECODE4` | varchar |  | Special code 4 |
| `SPECODE5` | varchar |  | Special code 5 |
| `CPACODE` | varchar |  | CPA (product classification) code † |
| `CANDEDUCT` | smallint |  | Subject to VAT withholding (0: No, 1: Yes) ‡ |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |

## LG_XXX_SRVUNITA

Units assigned to the service card

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SRVREF` | int |  | Service card reference |
| `LINENR` | smallint |  | Line number * |
| `UNITLINEREF` | int |  | Unit reference * |
| `PRIORITY` | smallint |  | Priority * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SRVREF` | [`LG_XXX_SRVCARD`](#lg_xxx_srvcard) |  |
| `UNITLINEREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_XX_SRVTOT

Monthly purchase/sales totals of service cards (replaced by the LV_XXX_XX_SRVTOT view in newer versions; this table is no longer written to)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CARDREF` | int |  | Service card SRVCARD * |
| `INVENNO` | smallint |  | Warehouse number * |
| `MONTH_` | smallint |  | Month * |
| `TOTALS_AMOUNT` | float |  | Quantity of services received / provided * |
| `TOTALS_CAHAMNT` | float |  | Monthly total sales amounts (for all months) * |
| `TOTALS_CURRAMNT` | float |  | Total (RC) * |
| `TOTALS_CASHAMNT` | float |  | Total (TRL) * |
| `YEAR_` | smallint |  | Year * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_SRVCARD`](#lg_xxx_srvcard) |  |

## LG_XXX_XX_SRVNUMS

Totals of service cards (replaced by the LV_XXX_XX_SRVNUMS view in newer versions; this table is no longer written to)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CARDREF` | int |  | Service card reference * |
| `INVENNO` | smallint |  | Warehouse number * |
| `DURATION` | smallint |  | Duration * |
| `ORDERED` | float |  | Purchase order quantity * |
| `SHIPPED` | float |  | Shipped quantity * |
| `LASTTRDATE` | datetime |  | Last transaction date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_SRVCARD`](#lg_xxx_srvcard) |  |
