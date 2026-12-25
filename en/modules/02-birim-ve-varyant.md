# Units, Barcodes and Variants

[← Home](../README.md) · [Türkçe](../../moduller/02-birim-ve-varyant.md) · 14 tables

| Table | Description |
|---|---|
| [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) | Unit sets |
| [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) | Units in a unit set |
| [`LG_XXX_UNITSETC`](#lg_xxx_unitsetc) | Conversion factors between unit sets ‡ |
| [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) | Units, dimensions and usage areas assigned to the material |
| [`LG_XXX_UNITBARCODE`](#lg_xxx_unitbarcode) | Barcodes of material units |
| [`LG_XXX_BARCODETMP`](#lg_xxx_barcodetmp) | Barcode templates * |
| [`LG_XXX_VARIANT`](#lg_xxx_variant) | Material variants ‡ |
| [`LG_XXX_VRNTCHARASGN`](#lg_xxx_vrntcharasgn) | Characteristic values assigned to a variant * |
| [`LG_XXX_XX_GNTOTVRNT`](#lg_xxx_xx_gntotvrnt) | General totals of variants by warehouse * |
| [`LG_XXX_XX_VRNTINVENS`](#lg_xxx_xx_vrntinvens) | Monthly purchase/sales totals of variants (replaced by the LV_XXX_XX_VRNTINVENS view in newer versions; this table is no longer written to) |
| [`LG_XXX_XX_VRNTINVTOT`](#lg_xxx_xx_vrntinvtot) | Daily warehouse totals of variants (replaced by the LV_XXX_XX_VRNTINVTOT view in newer versions; this table is no longer written to) |
| [`LG_XXX_VRNTGENERICINF`](#lg_xxx_vrntgenericinf) | Additional variant information * |
| [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) | Distribution templates ‡ |
| [`LG_XXX_DISTLINE`](#lg_xxx_distline) | Distribution template lines ‡ |

## LG_XXX_UNITSETF

Unit sets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Unit set code |
| `NAME` | varchar | 51 | Unit set description |
| `CARDTYPE` | smallint |  | Record type (1: Length measures, 2: Area measures, 3: Volume measures, 4: Weight measures, 5: User-defined measures) * |
| `SPECITEM` | smallint |  | Specific to the material/service card (0: No, 1: Yes) * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `WFSTATUS` | int |  | Not in use * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS`

## LG_XXX_UNITSETL

Units in a unit set

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 11 | Unit code |
| `NAME` | varchar | 51 | Unit description |
| `UNITSETREF` | int |  | Unit set reference |
| `LINENR` | smallint |  | Line number * |
| `MAINUNIT` | smallint |  | Main unit (0: No, 1: Yes) |
| `CONVFACT1` | float |  | Conversion factor |
| `CONVFACT2` | float |  | Conversion factor |
| `WIDTH` | float |  | Width * |
| `LENGTH` | float |  | Length * |
| `HEIGHT` | float |  | Height * |
| `AREA` | float |  | Area * |
| `VOLUME_` | float |  | Volume * |
| `WEIGHT` | float |  | Weight * |
| `WIDTHREF` | int |  | Width unit reference * |
| `LENGTHREF` | int |  | Length unit reference * |
| `HEIGHTREF` | int |  | Height unit reference * |
| `AREAREF` | int |  | Area unit reference * |
| `VOLUMEREF` | int |  | Unit volume reference * |
| `WEIGHTREF` | int |  | Weight unit reference * |
| `DIVUNIT` | smallint |  | Divisible (0: No, 1: Yes) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UNITSETREF` | [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) |  |
| `WIDTHREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `LENGTHREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `HEIGHTREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `AREAREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `VOLUMEREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `WEIGHTREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |

## LG_XXX_UNITSETC

Conversion factors between unit sets ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PARENTUSREF` | int |  | Main unit reference * |
| `CHILDUSREF` | int |  | Sub-unit reference * |
| `CONVFACT1` | float |  | Conversion factor * |
| `CONVFACT2` | float |  | Conversion factor * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARENTUSREF` | [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) |  |
| `CHILDUSREF` | [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) |  |

## LG_XXX_ITMUNITA

Units, dimensions and usage areas assigned to the material

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference (ITEMS) |
| `LINENR` | smallint |  | Line number |
| `UNITLINEREF` | int |  | Unit reference (UNITSETL) |
| `BARCODE` | varchar | 25 | Barcode * |
| `MTRLCLAS` | smallint |  | Material management usage * |
| `PURCHCLAS` | smallint |  | Purchasing usage * |
| `SALESCLAS` | smallint |  | Sales and distribution usage * |
| `MTRLPRIORITY` | smallint |  | Material management priority * |
| `PURCHPRIORTY` | smallint |  | Purchase priority * |
| `SALESPRIORITY` | smallint |  | Sales and distribution priority * |
| `WIDTH` | float |  | Width * |
| `LENGTH` | float |  | Length * |
| `HEIGHT` | float |  | Height * |
| `AREA` | float |  | Area * |
| `VOLUME_` | float |  | Volume * |
| `WEIGHT` | float |  | Weight * |
| `WIDTHREF` | int |  | Width unit reference * |
| `LENGTHREF` | int |  | Length unit reference * |
| `HEIGHTREF` | int |  | Height unit reference * |
| `AREAREF` | int |  | Area unit reference * |
| `VOLUMEREF` | int |  | Unit volume reference * |
| `WEIGHTREF` | int |  | Weight unit reference * |
| `GROSSVOLUME` | float |  | Gross volume * |
| `GROSSWEIGHT` | float |  | Gross weight |
| `GROSSVOLREF` | int |  | Gross volume unit reference * |
| `GROSSWGHTREF` | int |  | Gross weight unit reference * |
| `CONVFACT1` | float |  | Conversion factor |
| `CONVFACT2` | float |  | Conversion factor |
| `EXTACCESSFLAGS` | int |  | 1: Valid in e-business, 2: Valid at points of sale * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UNITLINEREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |
| `LENGTHREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `WIDTHREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `HEIGHTREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `AREAREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `VOLUMEREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `WEIGHTREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `GROSSVOLREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |
| `GROSSWGHTREF` | [`LG_XXX_ITMUNITA`](#lg_xxx_itmunita) |  |

## LG_XXX_UNITBARCODE

Barcodes of material units

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ITMUNITAREF` | int |  | Material unit reference † |
| `ITEMREF` | int |  | Material card reference |
| `VARIANTREF` | int |  | Variant reference * |
| `UNITLINEREF` | int |  | Unit reference (UNITSETL) |
| `LINENR` | smallint |  | Line number |
| `BARCODE` | varchar |  | Barcode |
| `TYP` | smallint |  | Type * |
| `WBARCODESHIFT` | smallint |  | Scale barcode shift * |
| `GLOBALID` | varchar |  | Global identifier * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |

## LG_XXX_BARCODETMP

Barcode templates *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `DEFINITION_` | varchar |  | Description * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `BARCODETYPE` | smallint |  | Barcode type * |
| `CONTROLDIGIT` | smallint |  | Check digit * |
| `TMPREF` | int |  | Template reference * |
| `UNITSETLNNR` | int |  | Unit set line number * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_VARIANT

Material variants ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number ‡ |
| `ITEMREF` | int |  | Material card reference * |
| `CARDTYPE` | smallint |  | Card type * |
| `CODE` | varchar |  | Code ‡ |
| `NAME` | varchar |  | Name/description ‡ |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `UNITSETREF` | int |  | Unit set reference * |
| `QCCSETREF` | int |  | Quality control criteria set reference * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `USEDINPERIODS` | smallint |  | Used in other periods * |
| `ORGLOGOID` | varchar |  | Source data center record * |
| `CREATEDIN` | smallint |  | Where it was created * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `NAME2` | varchar |  | Description 2 * |
| `SPECODE2` | varchar |  | Special code 2 * |
| `SPECODE3` | varchar |  | Special code 3 * |
| `SPECODE4` | varchar |  | Special code 4 * |
| `SPECODE5` | varchar |  | Special code 5 * |
| `STGRPCODE` | varchar |  | Material group code * |
| `PRODUCERCODE` | varchar |  | Manufacturer code * |
| `IMAGEINC` | smallint |  | Has an image * |
| `GTIPCODE` | varchar |  | GTIP code (Turkish customs tariff number) * |
| `PORDAMNTTOLERANCE` | float |  | Purchase order quantity tolerance * |
| `SORDAMNTTOLERANCE` | float |  | Sales order quantity tolerance * |
| `IMAGE2INC` | smallint |  | Has a second image * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `UNITSETREF` | [`LG_XXX_UNITSETF`](#lg_xxx_unitsetf) | * |

## LG_XXX_VRNTCHARASGN

Characteristic values assigned to a variant *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ITEMREF` | int |  | Material card reference * |
| `VARIANTREF` | int |  | Variant reference * |
| `CHARCODEREF` | int |  | Characteristic code reference * |
| `CHARVALREF` | int |  | Characteristic value reference * |
| `LINENR` | smallint |  | Line number * |
| `ORGLOGOID` | varchar |  | Source data center record * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |
| `CHARCODEREF` | [`LG_XXX_CHARCODE`](01-malzeme.md#lg_xxx_charcode) | * |

## LG_XXX_XX_GNTOTVRNT

General totals of variants by warehouse *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `STOCKREF` | int |  | Material card reference * |
| `INVENNO` | smallint |  | Warehouse number * |
| `PLNPRODIN` | float |  | Planned (receipts from production) * |
| `PLNPRODOUT` | float |  | Planned consumption/scrap * |
| `PLNOTHERIN` | float |  | Planned (other receipts) * |
| `PLNOTHEROUT` | float |  | Planned (other issues) * |
| `PLNWHOUSEIN` | float |  | Planned (receipts from warehouse) * |
| `PLNWHOUSEOUT` | float |  | Planned (issues from warehouse) * |
| `TEMPIN` | float |  | Consignment receipts * |
| `TEMPOUT` | float |  | Consignment issues * |
| `RESERVED` | float |  | Reserved quantity * |
| `ACTPORDER` | float |  | Purchase orders placed * |
| `RECEIVED` | float |  | Purchase orders received * |
| `ACTPRODIN` | float |  | Actual receipts from production * |
| `ACTOTHERIN` | float |  | Actual other receipts * |
| `ACTSORDER` | float |  | Sales orders received * |
| `SHIPPED` | float |  | Sales orders shipped * |
| `ACTWASTE` | float |  | Actual consumption/scrap * |
| `ACTOTHEROUT` | float |  | Actual other issues * |
| `TRANSFERRED` | float |  | Opening balance amount * |
| `AVGVALUE` | float |  | Average value * |
| `AVGCURRVAL` | float |  | Average value (reporting currency) * |
| `PURAMNT` | float |  | Purchase quantity * |
| `PURCASH` | float |  | Purchase amount * |
| `PURCURR` | float |  | Purchase amount (RC) * |
| `SALAMNT` | float |  | Sales quantity * |
| `SALCASH` | float |  | Sales amount * |
| `SALCURR` | float |  | Sales amount (RC) * |
| `LASTTRDATE` | datetime |  | Last transaction date * |
| `ONHAND` | float |  | On hand * |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts * |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues * |
| `COUNTADD` | float |  | Count surplus * |
| `COUNTDEC` | float |  | Count shortage * |
| `DISTRESERVED` | float |  | Distribution reserved quantity * |
| `ONVEHICLE` | float |  | In distribution * |
| `VARIANTREF` | int |  | Variant reference * |
| `PLNRSRVPRODIN` | float |  | Planned reservation (receipt from production) * |
| `PLNRSRVPRODOUT` | float |  | Planned reservation (issue to production) * |
| `PLNRSRVWHOUSEIN` | float |  | Planned reservation (warehouse receipt) * |
| `PLNRSRVWHOUSEOUT` | float |  | Planned reservation (warehouse issue) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |

## LG_XXX_XX_VRNTINVENS

Monthly purchase/sales totals of variants (replaced by the LV_XXX_XX_VRNTINVENS view in newer versions; this table is no longer written to)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `STOCKREF` | int |  | Material card reference * |
| `INVENNO` | smallint |  | Warehouse number * |
| `MONTH_` | smallint |  | Month * |
| `SALES_AMOUNT` | float |  | Sales quantity * |
| `SALES_CASHAMNT` | float |  | Sales amount * |
| `SALES_CURRAMNT` | float |  | Sales amount (RC) * |
| `SALES_VATAMNT` | float |  | Sales VAT amount * |
| `SALES_DISCAMNT` | float |  | Sales discount amount * |
| `SALES_RETAMNT` | float |  | Sales return quantity * |
| `PURCHASES_AMOUNT` | float |  | Purchase quantity * |
| `PURCHASES_CASHAMNT` | float |  | Purchase amount * |
| `PURCHASES_CURRAMNT` | float |  | Purchase amount (RC) * |
| `PURCHASES_VATAMNT` | float |  | Purchase VAT amount * |
| `PURCHASES_DISCAMNT` | float |  | Purchase discount amount * |
| `PURCHASES_RETAMNT` | float |  | Purchase return quantity * |
| `YEAR_` | smallint |  | Year * |
| `VARIANTREF` | int |  | Variant reference * |
| `MTRLINC` | smallint |  | Contains the material * |
| `VIRTUALINVEN` | smallint |  | Virtual warehouse * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |

## LG_XXX_XX_VRNTINVTOT

Daily warehouse totals of variants (replaced by the LV_XXX_XX_VRNTINVTOT view in newer versions; this table is no longer written to)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `STOCKREF` | int |  | Material card reference |
| `INVENNO` | smallint |  | Warehouse number |
| `DATE_` | datetime |  | Date * |
| `PLNPRODIN` | float |  | Planned (receipts from production) * |
| `PLNPRODOUT` | float |  | Planned consumption/scrap * |
| `PLNOTHERIN` | float |  | Planned (other receipts) * |
| `PLNOTHEROUT` | float |  | Planned (other issues) * |
| `PLNWHOUSEIN` | float |  | Planned (receipts from warehouse) * |
| `PLNWHOUSEOUT` | float |  | Planned (issues from warehouse) * |
| `TEMPIN` | float |  | Consignment receipts * |
| `TEMPOUT` | float |  | Consignment issues * |
| `RESERVED` | float |  | Reserved quantity * |
| `ACTPORDER` | float |  | Purchase orders placed * |
| `RECEIVED` | float |  | Purchase orders received * |
| `ACTPRODIN` | float |  | Actual receipts from production * |
| `ACTOTHERIN` | float |  | Actual other receipts * |
| `ACTSORDER` | float |  | Sales orders received * |
| `SHIPPED` | float |  | Sales orders shipped * |
| `ACTWASTE` | float |  | Actual consumption/scrap * |
| `ACTOTHEROUT` | float |  | Actual other issues * |
| `TRANSFERRED` | float |  | Opening balance amount * |
| `AVGVALUE` | float |  | Average value * |
| `AVGCURRVAL` | float |  | Average value (reporting currency) * |
| `PURAMNT` | float |  | Purchase quantity * |
| `PURCASH` | float |  | Purchase amount * |
| `PURCURR` | float |  | Purchase amount (RC) * |
| `SALAMNT` | float |  | Sales quantity * |
| `SALCASH` | float |  | Sales amount * |
| `SALCURR` | float |  | Sales amount (RC) * |
| `LASTTRDATE` | datetime |  | Last transaction date * |
| `ONHAND` | float |  | On hand |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts * |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues * |
| `COUNTADD` | float |  | Count surplus * |
| `COUNTDEC` | float |  | Count shortage * |
| `DISTRESERVED` | float |  | Distribution reserved quantity * |
| `ONVEHICLE` | float |  | In distribution * |
| `VARIANTREF` | int |  | Variant reference |
| `INVENCOSTGRP` | smallint |  | Warehouse cost group * |
| `MEETPLANIN` | float |  | Fulfill from planned receipts * |
| `PLNRSRVPRODIN` | float |  | Planned reservation (receipt from production) * |
| `PLNRSRVPRODOUT` | float |  | Planned reservation (issue to production) * |
| `PLNRSRVWHOUSEIN` | float |  | Planned reservation (warehouse receipt) * |
| `PLNRSRVWHOUSEOUT` | float |  | Planned reservation (warehouse issue) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](#lg_xxx_variant) | * |

## LG_XXX_VRNTGENERICINF

Additional variant information *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TYP` | smallint |  | Type * |
| `CARDREF` | int |  | Card reference * |
| `ITEMREF` | int |  | Material card reference * |
| `LDATA` | image |  | Binary data content * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |

## LG_XXX_DISTTEMP

Distribution templates ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 25 | Distribution template code * |
| `NAME` | varchar | 51 | Distribution template description * |
| `ITEMREF` | int |  | Material card reference * |
| `UOMREF` | int |  | Unit reference * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](#lg_xxx_unitsetl) |  |

## LG_XXX_DISTLINE

Distribution template lines ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DISTTEMPREF` | int |  | Distribution template reference * |
| `ITEMREF` | int |  | Material card reference * |
| `DISTFACT` | float |  | Distribution factor * |
| `LINENO_` | smallint |  | Line number * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
