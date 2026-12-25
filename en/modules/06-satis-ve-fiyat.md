# Prices, Sales Definitions and Campaigns

[← Home](../README.md) · [Türkçe](../../moduller/06-satis-ve-fiyat.md) · 15 tables

| Table | Description |
|---|---|
| [`LG_XXX_PRCLIST`](#lg_xxx_prclist) | Purchase and sales prices |
| [`LG_XXX_PRCLSTDIV`](#lg_xxx_prclstdiv) | Divisions where the prices are valid * |
| [`LG_XXX_PRCARDS`](#lg_xxx_prcards) | Purchase/sales promotion cards ‡ |
| [`LG_XXX_DECARDS`](#lg_xxx_decards) | Discount and expense cards |
| [`LG_XXX_ASCOND`](#lg_xxx_ascond) | Purchase/sales conditions ‡ |
| [`LG_XXX_CAMPAIGN`](#lg_xxx_campaign) | Campaign cards ‡ |
| [`LG_XXX_CMPGNLINE`](#lg_xxx_cmpgnline) | Campaign lines * |
| [`LG_XXX_SLSMAN`](#lg_xxx_slsman) | Salespeople (by company) ‡ |
| [`LG_SLSMAN`](#lg_slsman) | Salespeople (shared by all companies) |
| [`LG_XXX_SLSCLREL`](#lg_xxx_slsclrel) | Links between salespeople and customer/vendor accounts |
| [`LG_SLSCLREL`](#lg_slsclrel) | Links between salespeople and customers/vendors * |
| [`LG_XXX_TARGETS`](#lg_xxx_targets) | Salesperson targets ‡ |
| [`LG_XXX_MARKETPLACE`](#lg_xxx_marketplace) | Marketplace definitions * |
| [`L_TRADGRP`](#l_tradgrp) | Trading groups ‡ |
| [`LG_XXX_TRADGRPAYPLANCON`](#lg_xxx_tradgrpayplancon) | Links between trading groups and payment plans * |

## LG_XXX_PRCLIST

Purchase and sales prices

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Card reference |
| `CLIENTCODE` | varchar | 17 | Customer/vendor account code |
| `CLSPECODE` | varchar |  | Customer/vendor account special code |
| `PAYPLANREF` | int |  | Payment plan reference |
| `PRICE` | float |  | Unit price |
| `UOMREF` | int |  | Unit reference |
| `INCVAT` | smallint |  | VAT (0: Excluded, 1: Included) * |
| `CURRENCY` | smallint |  | Currency type |
| `PRIORITY` | smallint |  | Priority |
| `PTYPE` | smallint |  | Price type (1: Purchase price; 2: Sales price) |
| `MTRLTYPE` | smallint |  | Material type * |
| `LEADTIME` | int |  | Lead time * |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `CONDITION` | varchar | 81 | Condition * |
| `SHIPTYP` | varchar | 5 | Delivery method * |
| `SPECIALIZED` | smallint |  | Not in use * |
| `WFSTATUS` | int |  | Not in use * |
| `UNITCONVERT` | smallint |  | Unit conversion will be applied |
| `EXTACCESSFLAGS` | int |  | 1: Accessible in e-business, 2: Accessible at points of sale * |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `ORGLOGOID` | varchar | 25 | Data center * |
| `TRADINGGRP` | varchar | 17 | Trading group * |
| `BEGTIME` | int |  | Start time * |
| `ENDTIME` | int |  | End time * |
| `DEFINITION_` | varchar | 51 | Description * |
| `CODE` | varchar | 25 | Code |
| `GRPCODE` | varchar | 17 | Group code |
| `ORDERNR` | smallint |  | Sort order * |
| `GENIUSPAYTYPE` | varchar | 3 | POS payment type * |
| `PRCALTERLMT1` | - |  | Price change limit 1 (one GO query reads it as the highest discount rate) † |
| `CLSPECODE2` | varchar |  | Customer/vendor account special code 2 |
| `BRANCH` | smallint |  | Division number |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | MTRLTYPE = 2, 3 |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `CARDREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | MTRLTYPE = 1 |
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |

## LG_XXX_PRCLSTDIV

Divisions where the prices are valid *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PARENTPRCREF` | int |  | Price card reference * |
| `DIVCODES` | varchar |  | Division codes * |

## LG_XXX_PRCARDS

Purchase/sales promotion cards ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 17 | Promotion card code * |
| `DEFINITION_` | varchar | 51 | Promotion card description * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `CARDTYPE` | smallint |  | Card type (1: Purchase promotion; 2: Sales promotion) * |
| `STOCKREF` | int |  | Material card reference * |
| `MTRLTYPE` | smallint |  | Material type * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `COUNTER` | int |  | Counter * |
| `PRICE` | float |  | Price * |
| `PROMLINES1_STOCKREF` | int |  | Material card reference * |
| `PROMLINES1_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES1_PRICE` | float |  | Price * |
| `PROMLINES1_RNDVAL` | float |  | Rounding base * |
| `PROMLINES1_UOMREF` | int |  | Unit reference * |
| `PROMLINES1_SITEID` | int |  | Data center * |
| `PROMLINES1_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES2_STOCKREF` | int |  | Material card reference * |
| `PROMLINES2_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES2_PRICE` | float |  | Price * |
| `PROMLINES2_RNDVAL` | float |  | Rounding base * |
| `PROMLINES2_UOMREF` | int |  | Unit reference * |
| `PROMLINES2_SITEID` | int |  | Data center * |
| `PROMLINES2_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES3_STOCKREF` | int |  | Material card reference * |
| `PROMLINES3_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES3_PRICE` | float |  | Price * |
| `PROMLINES3_RNDVAL` | float |  | Rounding base * |
| `PROMLINES3_UOMREF` | int |  | Unit reference * |
| `PROMLINES3_SITEID` | int |  | Data center * |
| `PROMLINES3_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES4_STOCKREF` | int |  | Material card reference * |
| `PROMLINES4_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES4_PRICE` | float |  | Price * |
| `PROMLINES4_RNDVAL` | float |  | Rounding base * |
| `PROMLINES4_UOMREF` | int |  | Unit reference * |
| `PROMLINES4_SITEID` | int |  | Data center * |
| `PROMLINES4_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES5_STOCKREF` | int |  | Material card reference * |
| `PROMLINES5_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES5_PRICE` | float |  | Price * |
| `PROMLINES5_RNDVAL` | float |  | Rounding base * |
| `PROMLINES5_UOMREF` | int |  | Unit reference * |
| `PROMLINES5_SITEID` | int |  | Data center * |
| `PROMLINES5_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES6_STOCKREF` | int |  | Material card reference * |
| `PROMLINES6_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES6_PRICE` | float |  | Price * |
| `PROMLINES6_RNDVAL` | float |  | Rounding base * |
| `PROMLINES6_UOMREF` | int |  | Unit reference * |
| `PROMLINES6_SITEID` | int |  | Data center * |
| `PROMLINES6_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES7_STOCKREF` | int |  | Material card reference * |
| `PROMLINES7_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES7_PRICE` | float |  | Price * |
| `PROMLINES7_RNDVAL` | float |  | Rounding base * |
| `PROMLINES7_UOMREF` | int |  | Unit reference * |
| `PROMLINES7_SITEID` | int |  | Data center * |
| `PROMLINES7_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES8_STOCKREF` | int |  | Material card reference * |
| `PROMLINES8_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES8_PRICE` | float |  | Price * |
| `PROMLINES8_RNDVAL` | float |  | Rounding base * |
| `PROMLINES8_UOMREF` | int |  | Unit reference * |
| `PROMLINES8_SITEID` | int |  | Data center * |
| `PROMLINES8_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES9_STOCKREF` | int |  | Material card reference * |
| `PROMLINES9_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES9_PRICE` | float |  | Price * |
| `PROMLINES9_RNDVAL` | float |  | Rounding base * |
| `PROMLINES9_UOMREF` | int |  | Unit reference * |
| `PROMLINES9_SITEID` | int |  | Data center * |
| `PROMLINES9_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES10_STOCKREF` | int |  | Material card reference * |
| `PROMLINES10_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES10_PRICE` | float |  | Price * |
| `PROMLINES10_RNDVAL` | float |  | Rounding base * |
| `PROMLINES10_UOMREF` | int |  | Unit reference * |
| `PROMLINES10_SITEID` | int |  | Data center * |
| `PROMLINES10_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES11_STOCKREF` | int |  | Material card reference * |
| `PROMLINES11_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES11_PRICE` | float |  | Price * |
| `PROMLINES11_RNDVAL` | float |  | Rounding base * |
| `PROMLINES11_UOMREF` | int |  | Unit reference * |
| `PROMLINES11_SITEID` | int |  | Data center * |
| `PROMLINES11_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES12_STOCKREF` | int |  | Material card reference * |
| `PROMLINES12_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES12_PRICE` | float |  | Price * |
| `PROMLINES12_RNDVAL` | float |  | Rounding base * |
| `PROMLINES12_UOMREF` | int |  | Unit reference * |
| `PROMLINES12_SITEID` | int |  | Data center * |
| `PROMLINES12_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES13_STOCKREF` | int |  | Material card reference * |
| `PROMLINES13_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES13_PRICE` | float |  | Price * |
| `PROMLINES13_RNDVAL` | float |  | Rounding base * |
| `PROMLINES13_UOMREF` | int |  | Unit reference * |
| `PROMLINES13_SITEID` | int |  | Data center * |
| `PROMLINES13_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES14_STOCKREF` | int |  | Material card reference * |
| `PROMLINES14_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES14_PRICE` | float |  | Price * |
| `PROMLINES14_RNDVAL` | float |  | Rounding base * |
| `PROMLINES14_UOMREF` | int |  | Unit reference * |
| `PROMLINES14_SITEID` | int |  | Data center * |
| `PROMLINES14_ORGLOGICREF` | int |  | Original record reference * |
| `PROMLINES15_STOCKREF` | int |  | Material card reference * |
| `PROMLINES15_FORMULA` | varchar | 81 | Formula * |
| `PROMLINES15_PRICE` | float |  | Price * |
| `PROMLINES15_RNDVAL` | float |  | Rounding base * |
| `PROMLINES15_UOMREF` | int |  | Unit reference * |
| `PROMLINES15_SITEID` | int |  | Data center * |
| `PROMLINES15_ORGLOGICREF` | int |  | Original record reference * |
| `FICHEMODUL` | smallint |  | Slip module number * |
| `FICHETYPES1` | smallint |  | Material slip type * |
| `FICHETYPES2` | smallint |  | Purchasing slips * |
| `FICHETYPES3` | smallint |  | Sales and distribution slips * |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use * |
| `PROMLINES1_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES1_WFSTATUS` | int |  | Not in use * |
| `PROMLINES2_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES2_WFSTATUS` | int |  | Not in use * |
| `PROMLINES3_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES3_WFSTATUS` | int |  | Not in use * |
| `PROMLINES4_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES4_WFSTATUS` | int |  | Not in use * |
| `PROMLINES5_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES5_WFSTATUS` | int |  | Not in use * |
| `PROMLINES6_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES6_WFSTATUS` | int |  | Not in use * |
| `PROMLINES7_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES7_WFSTATUS` | int |  | Not in use * |
| `PROMLINES8_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES8_WFSTATUS` | int |  | Not in use * |
| `PROMLINES9_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES9_WFSTATUS` | int |  | Not in use * |
| `PROMLINES10_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES10_WFSTATUS` | int |  | Not in use * |
| `PROMLINES11_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES11_WFSTATUS` | int |  | Not in use * |
| `PROMLINES12_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES12_WFSTATUS` | int |  | Not in use * |
| `PROMLINES13_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES13_WFSTATUS` | int |  | Not in use * |
| `PROMLINES14_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES14_WFSTATUS` | int |  | Not in use * |
| `PROMLINES15_RECSTATUS` | smallint |  | Record status * |
| `PROMLINES15_WFSTATUS` | int |  | Not in use * |
| `WFSTATUS` | int |  | Not in use * |
| `ORDFCMODUL` | smallint |  | Used in orders (1: Sales order; 2: Purchase order) * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES1_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES1_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES2_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES2_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES3_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES3_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES4_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES4_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES5_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES5_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES6_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES6_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES7_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES7_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES8_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES8_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES9_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES9_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES10_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES10_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES11_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES11_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES12_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES12_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES13_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES13_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES14_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES14_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PROMLINES15_STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PROMLINES15_UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_DECARDS

Discount and expense cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDTYPE` | smallint |  | Discount / expense card type (1: Purchase discount; 2: Sales discount; 3: Purchase expense; 4: Sales expense) |
| `CODE` | varchar | 17 | Discount / expense card code |
| `DEFINITION_` | varchar | 51 | Description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `FORMULA` | varchar | 251 | Formula * |
| `RNDVAL` | float |  | Rounding base * |
| `VAT` | float |  | KDV * |
| `COUNTER` | int |  | Counter * |
| `UNITSTR` | varchar | 5 | Unit * |
| `LPRODSTAT` | smallint |  | Production status * |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use * |
| `WFSTATUS` | int |  | Not in use * |
| `GLOBALCODE` | varchar |  | Global code † |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS`

## LG_XXX_ASCOND

Purchase/sales conditions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `USETYPE` | smallint |  | Purchase / sales (1: For purchasing (slip line); 2: For purchasing (whole slip); 3: For sales (slip line); 4: For sales (whole slip)) * |
| `LINENO_` | smallint |  | Line number * |
| `CARDREF` | int |  | Card reference * |
| `LINETYPE` | smallint |  | Line type (1: Discount; 2: Expense; 3: Promotion) * |
| `ACTIVE` | smallint |  | Status (0: In use, 1: Not in use) * |
| `PRIORITY` | smallint |  | Priority * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `CICODES` | varchar | 101 | Customer/vendor account code * |
| `PAYCODES` | varchar | 101 | Payment code * |
| `STCODES` | varchar | 101 | Material code * |
| `ITEMTYPE` | smallint |  | Material card type * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_DECARDS`](#lg_xxx_decards) | LINETYPE = 1 |
| `CARDREF` | [`LG_XXX_DECARDS`](#lg_xxx_decards) | LINETYPE = 2 |
| `LOGICALREF` | [`LG_XXX_PRCARDS`](#lg_xxx_prcards) | LINETYPE = 3 |
| `STCODES` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CICODES` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `PAYCODES` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |

## LG_XXX_CAMPAIGN

Campaign cards ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ACTIVE` | smallint |  | Usage status * |
| `CARDTYPE` | smallint |  | Card type (1: Purchasing; 2: Sales) * |
| `CODE` | varchar | 25 | Code * |
| `NAME` | varchar | 51 | Description * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `BEGDATE` | datetime |  | Campaign start date * |
| `ENDDATE` | datetime |  | Campaign end date * |
| `PRIORITYGRP` | varchar | 11 | Priority group * |
| `PRIORITY` | smallint |  | Priority * |
| `DONTFIXLINES` | smallint |  | Material lines that meet the campaign conditions can be distributed * |
| `CLIENTCODE` | varchar | 17 | Customer/vendor account code * |
| `CLSPECODE` | varchar | 11 | Customer/vendor account special code * |
| `TRADINGGRP` | varchar | 17 | Trading group * |
| `PAYPLANCODE` | varchar | 17 | Payment plan code * |
| `PPGROUPCODE` | varchar | 11 | Payment plan group code * |
| `TOWNCODE` | varchar | 13 | District code * |
| `DISTRICTCODE` | varchar | 13 | Neighborhood code * |
| `CITYCODE` | varchar | 13 | City code * |
| `COUNTRYCODE` | varchar | 13 | Country code * |
| `VARIABLEDEFS1 … VARIABLEDEFS5` | varchar | 251 | Variable definition (5 fields) * |
| `WFSTATUS` | int |  | Not in use * |
| `ORGLOGOID` | varchar |  | Source data center record * |
| `DOCDOCODE` | varchar |  | Document number of the document * |
| `DOCSPECODE` | varchar |  | Document special code * |
| `DOCCYPHCODE` | varchar |  | Document authorization code * |
| `CLSPECODE2` | varchar |  | Customer/vendor account special code 2 * |
| `CLSPECODE3` | varchar |  | Customer/vendor account special code 3 * |
| `CLSPECODE4` | varchar |  | Customer/vendor account special code 4 * |
| `CLSPECODE5` | varchar |  | Customer/vendor account special code 5 * |
| `CLCYPHCODE` | varchar |  | Customer/vendor account authorization code * |
| `VARIABLEDEFS21` | varchar |  | Variable definition 21 * |
| `VARIABLEDEFS22` | varchar |  | Variable definition 22 * |
| `VARIABLEDEFS23` | varchar |  | Variable definition 23 * |
| `VARIABLEDEFS24` | varchar |  | Variable definition 24 * |
| `VARIABLEDEFS25` | varchar |  | Variable definition 25 * |
| `CLAPPLYCOUNT` | smallint |  | Number of applications per customer/vendor account * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `VARIABLEDEFS31` | varchar |  | Variable definition 31 * |
| `VARIABLEDEFS32` | varchar |  | Variable definition 32 * |
| `VARIABLEDEFS33` | varchar |  | Variable definition 33 * |
| `VARIABLEDEFS34` | varchar |  | Variable definition 34 * |
| `VARIABLEDEFS35` | varchar |  | Variable definition 35 * |
| `VARIABLEDEFS36` | varchar |  | Variable definition 36 * |
| `VARIABLEDEFS37` | varchar |  | Variable definition 37 * |
| `VARIABLEDEFS38` | varchar |  | Variable definition 38 * |
| `VARIABLEDEFS39` | varchar |  | Variable definition 39 * |
| `VARIABLEDEFS310` | varchar |  | Variable definition 310 * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_CMPGNLINE

Campaign lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CAMPCARDREF` | int |  | Campaign card reference * |
| `LINENR` | smallint |  | Line number * |
| `LINETYPE` | smallint |  | Line type (1: Discount; 2: Expense; 3: Promotion; 4: Points) * |
| `APPLYTYPE` | smallint |  | Application type (0: To the line; 1: To the whole slip) * |
| `CONDITEMCODE` | varchar | 25 | Condition material code * |
| `CONDITION` | varchar | 251 | Condition * |
| `FORMULA` | varchar | 251 | Formula * |
| `ITEMREF` | int |  | Material card reference * |
| `USREF` | int |  | Unit set reference * |
| `UOMREF` | int |  | Unit reference * |
| `PROMISCLASS` | smallint |  | Material class * |
| `LINEEXP` | varchar | 31 | Line description * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `VARIANTREF` | int |  | Variant reference * |
| `PAYDEFREF` | int |  | Payment plan reference * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CAMPCARDREF` | [`LG_XXX_CAMPAIGN`](#lg_xxx_campaign) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |

## LG_XXX_SLSMAN

Salespeople (by company) ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 25 | Salesperson code * |
| `DEFINITION_` | varchar | 51 | Salesperson description * |
| `CARDTYPE` | smallint |  | Card type * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `POSITION_` | varchar | 11 | Salesperson position code * |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use * |
| `USERID` | smallint |  | User ID * |
| `DEPTID` | smallint |  | Department ID * |
| `DIVISID` | smallint |  | Division ID * |
| `FIRMNR` | smallint |  | Company number * |
| `TYP` | smallint |  | Salesperson type * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS`

## LG_SLSMAN

Salespeople (shared by all companies)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Salesperson code |
| `DEFINITION_` | varchar | 51 | Salesperson description |
| `CARDTYPE` | smallint |  | Card type * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `POSITION_` | varchar | 11 | Salesperson position code * |
| `ACTIVE` | smallint |  | Usage status * |
| `USERID` | smallint |  | User ID * |
| `DEPTID` | smallint |  | Department ID * |
| `DIVISID` | smallint |  | Division ID * |
| `FIRMNR` | smallint |  | Company number |
| `TYP` | smallint |  | Salesperson type * |
| `TELNUMBER` | varchar |  | Phone number * |
| `EMAILADDR` | varchar |  | E-mail address * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS`

## LG_XXX_SLSCLREL

Links between salespeople and customer/vendor accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SALESMANREF` | int |  | Salesperson reference |
| `LINENO_` | smallint |  | Line number * |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `BEGDATE` | datetime |  | Visit start date * |
| `VISITDAY` | smallint |  | Visit day * |
| `VISITPERIOD` | varchar | 51 | Visit interval * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LOGICALREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) |  |
| `LOGICALREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_SLSCLREL

Links between salespeople and customers/vendors *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CSTVNDREF` | int |  | Customer / vendor reference * |
| `SALESMANREF` | int |  | Salesperson reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LOGICALREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) |  |
| `LOGICALREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) | * |

## LG_XXX_TARGETS

Salesperson targets ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 17 | Target code * |
| `DEFINITION_` | varchar | 51 | Target description * |
| `TYP` | smallint |  | Target type * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `SALESMANREF` | int |  | Salesperson reference * |
| `STCODE` | varchar | 25 | Material code * |
| `STGROUPCODE` | varchar | 17 | Material group code * |
| `TARGETSALEAMOUNT` | float |  | Target sales quantity * |
| `SALEAMOUNTLIMIT` | float |  | Sales quantity limit * |
| `NETSALEAMOUNT` | float |  | Net sales quantity * |
| `SALEDISCOUNTLIMIT` | float |  | Sales discount limit * |
| `SALEEXPENSELIMIT` | float |  | Sales expense limit * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALESMANREF` | [`LG_XXX_SLSMAN`](#lg_xxx_slsman) |  |
| `STCODE` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `STGROUPCODE` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

## LG_XXX_MARKETPLACE

Marketplace definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PAYERTYPE` | smallint |  | Payer institution type * |
| `PROVIDER` | varchar |  | Provider * |

## L_TRADGRP

Trading groups ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GCODE` | varchar |  | Trading group code * |
| `GDEF` | varchar |  | Trading group description * |

## LG_XXX_TRADGRPAYPLANCON

Links between trading groups and payment plans *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LINENR` | smallint |  | Line number * |
| `TRDGRPREF` | int |  | Trading group reference * |
| `PAYPLANREF` | int |  | Payment plan reference * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |
