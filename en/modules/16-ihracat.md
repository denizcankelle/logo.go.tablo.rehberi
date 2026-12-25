# Exports

[← Home](../README.md) · [Türkçe](../../moduller/16-ihracat.md) · 8 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | Import/export operation slips * |
| [`LG_XXX_XX_INVEXIMLINES`](#lg_xxx_xx_inveximlines) | Import/export invoice line information * |
| [`LG_XXX_EXIMBUSTYP`](#lg_xxx_eximbustyp) | Foreign trade business types * |
| [`L_CUSTOM`](#l_custom) | Customs offices * |
| [`L_FREEZONE`](#l_freezone) | Free zones * |
| [`L_FRGTYPES`](#l_frgtypes) | Transport types * |
| [`L_GTIP_CODE`](#l_gtip_code) | GTIP codes (Turkish customs tariff numbers) * |
| [`L_GTIP_DEF`](#l_gtip_def) | GTIP code descriptions * |

## LG_XXX_XX_INVEXIMINFO

Import/export operation slips *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `EXIMGRPTYPE` | smallint |  | 1: Import 2: Export * |
| `EXIMFCTYPE` | smallint |  | 1: Import transaction slip 2: Export transaction slip 3: Export to free zone slip * |
| `EXIMFILECODE` | varchar | 25 | File code * |
| `EXIMFILENAME` | varchar | 51 | File name * |
| `INVOICEREF` | int |  | Invoice reference * |
| `NOTIFYCLREF` | int |  | Customer/vendor account * |
| `CONSULTCLREF` | int |  | Customer/vendor account * |
| `FREIGHTCLREF` | int |  | Customer/vendor account * |
| `COUNTRYTYPE` | smallint |  | Destination/origin country type (1: EU member, 2: ECSC member, 3: EFTA member, 4: Pan-European cumulation of origin, 5: Other) * |
| `COUNTRYREF` | int |  | Country reference * |
| `FREEZONEREF` | int |  | Free zone reference * |
| `PAYTYPEREF` | int |  | Payment type reference * |
| `BRBANKREF` | int |  | Intermediary bank reference * |
| `CUSTOMREF` | int |  | Customs office reference * |
| `CUSTDOCNO` | varchar | 25 | Customs declaration no. (GÇB export / GGB import) * |
| `CUSTDOCDATE` | datetime |  | Customs declaration date (GGB import / GÇB export) * |
| `VEHICLENO` | varchar | 25 | Vehicle number * |
| `RESULTDATE` | datetime |  | Date of actual export (intaç) * |
| `SHPTYPREF` | int |  | Delivery method reference * |
| `SHPAGNREF` | int |  | Carrier company reference * |
| `CURRCREREF` | int |  | Export loan reference * |
| `CURRCREPAR` | float |  | Currency parity * |
| `TOTFREIGHT` | float |  | Freight * |
| `TOTINSURANCE` | float |  | Insurance * |
| `EXPRACCREF` | int |  | G/L accounts * |
| `EXPRCNTRREF` | int |  | Cost center reference * |
| `REGTYPREF` | int |  | Regime type reference * |
| `BANKREFNR` | varchar | 25 | Bank reference number * |
| `PCKCODESREF` | int |  | Package code reference * |
| `CAPEUNIT` | float |  | Number of packages * |
| `FILELINENR` | smallint |  | File line number * |
| `EXPRAACCREF` | int |  | Expense reflection account reference * |
| `EXPRACNTRREF` | int |  | Expense reflection cost center reference * |
| `RESULTDATE0` | datetime |  | Result date * |
| `CLOSEDDATE` | datetime |  | Closing date * |
| `FILEREFNR` | varchar |  | File reference number * |
| `TRNSEXPDSTTYPE` | smallint |  | Freight expense distribution type * |
| `GCBETGB` | smallint |  | GÇB/ETGB (customs export declaration / e-commerce customs declaration) document type * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `EXPRCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXPRACNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_INVEXIMLINES

Import/export invoice line information *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INVOICEREF` | int |  | Invoice reference * |
| `STTRANSREF` | int |  | Material transaction reference * |
| `DIIBLINEREF` | int |  | DIIB (inward processing permit) line reference * |
| `EXIMCREDITREF` | int |  | Export loan reference * |
| `PRODCLREF` | int |  | Customer/vendor account reference * |
| `CUSTOMREF` | int |  | Customs office reference * |
| `CUSTDOCNO` | varchar | 25 | GGB (customs import declaration) form number * |
| `CUSTDOCDATE` | datetime |  | GGB (customs import declaration) form date * |
| `EXIMCREPAR` | float |  | Eximbank parity * |
| `DIIBPAR` | float |  | DIIB (inward processing permit) parity * |
| `COUNTRYTYPE` | smallint |  | Destination/origin country type (1: EU member, 2: ECSC member, 3: EFTA member, 4: Pan-European cumulation of origin, 5: Other) * |
| `COUNTRYREF` | int |  | Country reference * |
| `PRESTATDOCNO` | varchar | 25 | Pre-status document no. * |
| `FZONEOUTDOCNO` | varchar | 25 | Free zone document code * |
| `ORIGINCNTRREF` | int |  | Country of origin reference * |
| `CIFTOTAL` | float |  | CIF amount * |
| `TMPALINEREF` | int |  | DIIB (inward processing permit) line reference * |
| `TMPAPAR` | float |  | Temporary admission parity * |
| `TMPAREF` | int |  | Temporary admission reference * |
| `LINEFREIGHT` | float |  | Line freight * |
| `LINEINSURANCE` | float |  | Line insurance * |
| `TAXRATE1 … TAXRATE5` | float |  | Tax rate * (5 fields) * |
| `TRACKNR` | varchar |  | Package/parcel no. * |
| `PCKCODESREF` | int |  | Package code reference * |
| `CAPEUNIT` | float |  | Number of packages * |
| `GTIPCODE` | varchar |  | GTIP code (Turkish customs tariff number) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |

## LG_XXX_EXIMBUSTYP

Foreign trade business types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 25 | Import/export business code * |
| `DEFINITION_` | varchar | 51 | Import/export business description * |

## L_CUSTOM

Customs offices *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CNTRNR` | int |  | Country number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `EDICODE` | varchar |  | EDI code * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_FREEZONE

Free zones *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CNTRNR` | int |  | Country number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `EDICODE` | varchar |  | EDI code * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_FRGTYPES

Transport types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `NAME2` | varchar |  | Description 2 * |

## L_GTIP_CODE

GTIP codes (Turkish customs tariff numbers) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `LEVEL_` | smallint |  | Level * |
| `CODEEMPTY` | smallint |  | Code is empty * |
| `SELECTABLE` | smallint |  | Selectable * |
| `TAXRATE1 … TAXRATE5` | float |  | Tax rate * (5 fields) * |

## L_GTIP_DEF

GTIP code descriptions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GTIPREF` | int |  | GTIP code reference * |
| `INDEX_` | int |  | Sequence * |
| `DESCRIPTION` | varchar |  | Description * |
