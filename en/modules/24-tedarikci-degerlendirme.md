# Vendors and Vendor Evaluation

[← Home](../README.md) · [Türkçe](../../moduller/24-tedarikci-degerlendirme.md) · 11 tables

| Table | Description |
|---|---|
| [`LG_XXX_SUPPASGN`](#lg_xxx_suppasgn) | Vendor/customer links of the material ‡ |
| [`LG_XXX_SUPPEVALCR`](#lg_xxx_suppevalcr) | Vendor evaluation criteria * |
| [`LG_XXX_SUPPEVALCRLN`](#lg_xxx_suppevalcrln) | Evaluation criterion lines * |
| [`LG_XXX_SPEVALLNSCORE`](#lg_xxx_spevallnscore) | Criterion score ranges * |
| [`LG_XXX_SUPPCRSET`](#lg_xxx_suppcrset) | Evaluation criteria sets * |
| [`LG_XXX_SUPPCRSETLN`](#lg_xxx_suppcrsetln) | Criteria set lines * |
| [`LG_XXX_SUPPCRSETSUB`](#lg_xxx_suppcrsetsub) | Criteria set sublines * |
| [`LG_XXX_SUPPEVALFICHE`](#lg_xxx_suppevalfiche) | Vendor evaluation slips * |
| [`LG_XXX_SUPPEVALTRANS`](#lg_xxx_suppevaltrans) | Vendor evaluation results * |
| [`LG_XXX_SUPPEVALTRSET`](#lg_xxx_suppevaltrset) | Evaluation results by criterion * |
| [`LG_XXX_SUPPEVALTRSUB`](#lg_xxx_suppevaltrsub) | Evaluation results by subcriterion * |

## LG_XXX_SUPPASGN

Vendor/customer links of the material ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ITEMREF` | int |  | Material card reference * |
| `SUPPLYTYPE` | smallint |  | Type (1: Customer, 2: Vendor) * |
| `PRIORITY` | smallint |  | Priority * |
| `LINENR` | smallint |  | Line number * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `CLCARDTYPE` | smallint |  | Customer/vendor account type (0: Customer, 1: Vendor, 2: Customer and vendor) * |
| `KKKCHECK` | smallint |  | When quality control is not performed (0: Continue, 1: Warn the user, 2: Stop the transaction) * |
| `LEADTIME` | smallint |  | Delivery/supply time * |
| `MAXQUANTITY` | float |  | Maximum quantity * |
| `MINQUANTITY` | float |  | Minimum quantity * |
| `BEGDATE` | datetime |  | Start date * |
| `SPECIALIZED` | smallint |  | Customized (0: No, 1: Yes) * |
| `ICUSTSUPCODE` | varchar | 25 | Customer / vendor code * |
| `TRADINGGRP` | varchar | 17 | Trading group * |
| `ICUSTSUPNAME` | varchar | 51 | Customer / vendor description * |
| `QTYDEPLEADTIME` | float |  | Quantity-dependent delivery/supply time * |
| `PACKETREF` | int |  | Material reference * |
| `PACKAGINGAMNT` | float |  | Packing amount * |
| `PACKAGINGUOMREF` | int |  | Unit set logical reference * |
| `PACKETUSETYPE` | smallint |  | Package usage type * |
| `ORDPERC` | float |  | Customer/vendor account order rate (%) * |
| `ORDFREQ` | smallint |  | Customer/vendor account order interval (days) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LG_XXX_SUPPEVALCR

Vendor evaluation criteria *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `WFSTATUS` | int |  | Workflow status * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `DEFAULT_` | smallint |  | Default * |
| `CRTYPE` | smallint |  | Type * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_SUPPEVALCRLN

Evaluation criterion lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SPEVALCRREF` | int |  | Evaluation criterion reference * |
| `LINENO_` | smallint |  | Line number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `WFSTATUS` | int |  | Workflow status * |
| `CRTYPE` | smallint |  | Type * |
| `FORMULA` | varchar |  | Formula * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_SPEVALLNSCORE

Criterion score ranges *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SPEVALCRREF` | int |  | Evaluation criterion reference * |
| `SPEVALCRLNREF` | int |  | Evaluation criterion line reference * |
| `VALUETYPE` | smallint |  | Value type * |
| `VALUE_` | float |  | Value * |
| `SCORE` | float |  | Points * |
| `VALUEDESC` | varchar |  | Value description * |
| `LINENO_` | smallint |  | Line number * |
| `WFSTATUS` | int |  | Workflow status * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_SUPPCRSET

Evaluation criteria sets *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `CLIENTCODE` | varchar |  | Customer/vendor account code * |
| `CLSPECODE` | varchar |  | Customer/vendor account special code * |
| `CLSPECODE1` | varchar |  | Customer/vendor account special code 1 * |
| `CLSPECODE2` | varchar |  | Customer/vendor account special code 2 * |
| `CLSPECODE3` | varchar |  | Customer/vendor account special code 3 * |
| `CLSPECODE4` | varchar |  | Customer/vendor account special code 4 * |
| `TRADINGGRP` | varchar |  | Trading group * |
| `CITYCODE` | varchar |  | City code * |
| `TOWNCODE` | varchar |  | District code * |
| `DISTRICTCODE` | varchar |  | Neighborhood code * |
| `COUNTRYCODE` | varchar |  | Country code * |
| `WFSTATUS` | int |  | Workflow status * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_SUPPCRSETLN

Criteria set lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SPEVALCRSETREF` | int |  | Evaluation criteria set reference * |
| `SPEVALCRREF` | int |  | Evaluation criterion reference * |
| `LINENO_` | smallint |  | Line number * |
| `WEIGHT` | float |  | Weight * |
| `WFSTATUS` | int |  | Workflow status * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_SUPPCRSETSUB

Criteria set sublines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SPEVALCRSETREF` | int |  | Evaluation criteria set reference * |
| `SPEVALCRSETLNREF` | int |  | Criteria set line reference * |
| `SPEVALCRREF` | int |  | Evaluation criterion reference * |
| `SPEVALCRLNREF` | int |  | Evaluation criterion line reference * |
| `LINENO_` | smallint |  | Line number * |
| `WEIGHT` | float |  | Weight * |
| `WFSTATUS` | int |  | Workflow status * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_SUPPEVALFICHE

Vendor evaluation slips *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHENO` | varchar |  | Slip number * |
| `DATE_` | datetime |  | Date * |
| `TIME_` | int |  | Time * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `ITEMDEPEND` | smallint |  | Material-dependent * |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) * |
| `WFSTATUS` | int |  | Workflow status * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `EXPLANATION` | varchar |  | Description * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_SUPPEVALTRANS

Vendor evaluation results *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SPEVALFICHEREF` | int |  | Evaluation slip reference * |
| `FICHENO` | varchar |  | Slip number * |
| `DATE_` | datetime |  | Date * |
| `TIME_` | int |  | Time * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `ITEMREF` | int |  | Material card reference * |
| `VARIANTREF` | int |  | Variant reference * |
| `SPEVALCRSETREF` | int |  | Evaluation criteria set reference * |
| `SCORE` | float |  | Points * |
| `WFSTATUS` | int |  | Workflow status * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_SUPPEVALTRSET

Evaluation results by criterion *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SPEVALFICHEREF` | int |  | Evaluation slip reference * |
| `SPEVALTRANSREF` | int |  | Evaluation transaction reference * |
| `SPEVALCRSETREF` | int |  | Evaluation criteria set reference * |
| `SPEVALCRREF` | int |  | Evaluation criterion reference * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `ITEMREF` | int |  | Material card reference * |
| `VARIANTREF` | int |  | Variant reference * |
| `LINENO_` | smallint |  | Line number * |
| `WEIGHT` | float |  | Weight * |
| `SCORE` | float |  | Points * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_SUPPEVALTRSUB

Evaluation results by subcriterion *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SPEVALFICHEREF` | int |  | Evaluation slip reference * |
| `SPEVALTRANSREF` | int |  | Evaluation transaction reference * |
| `SPEVALTRSETREF` | int |  | Evaluation set transaction reference * |
| `SPEVALCRSETREF` | int |  | Evaluation criteria set reference * |
| `SPEVALCRSETLNREF` | int |  | Criteria set line reference * |
| `SPEVALCRREF` | int |  | Evaluation criterion reference * |
| `SPEVALCRLNREF` | int |  | Evaluation criterion line reference * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `ITEMREF` | int |  | Material card reference * |
| `VARIANTREF` | int |  | Variant reference * |
| `LINENO_` | smallint |  | Line number * |
| `WEIGHT` | float |  | Weight * |
| `SCORE` | float |  | Points * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
