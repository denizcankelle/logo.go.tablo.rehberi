# General Definitions

[← Home](../README.md) · [Türkçe](../../moduller/21-genel-tanimlar.md) · 19 tables

| Table | Description |
|---|---|
| [`LG_XXX_SPECODES`](#lg_xxx_specodes) | Special codes and authorization codes |
| [`LG_XXX_LNGEXCSETS`](#lg_xxx_lngexcsets) | Record descriptions in other languages ‡ |
| [`L_COUNTRY`](#l_country) | Countries ‡ |
| [`L_CITY`](#l_city) | Cities ‡ |
| [`L_TOWN`](#l_town) | Districts ‡ |
| [`L_DISTRICT`](#l_district) | Neighborhoods * |
| [`L_POSTCODE`](#l_postcode) | Postal codes ‡ |
| [`L_CURRENCYLIST`](#l_currencylist) | Currency types |
| [`L_DAILYEXCHANGES`](#l_dailyexchanges) | Daily exchange rates ‡ |
| [`LG_EXCHANGE`](#lg_exchange) | Company exchange rates * |
| [`L_LDOCNUM`](#l_ldocnum) | Document numbering templates |
| [`L_SHPAGENT`](#l_shpagent) | Carrier (shipping) companies |
| [`L_SHPTYPES`](#l_shptypes) | Delivery methods ‡ |
| [`L_CURRENCYPARS`](#l_currencypars) | Currency parameters * |
| [`L_PRICEINDEX`](#l_priceindex) | Price index values * |
| [`L_PRICEINDEXTYP`](#l_priceindextyp) | Price index types * |
| [`LG_XXX_AVGCURRS`](#lg_xxx_avgcurrs) | Period average exchange rates * |
| [`L_PAYTYPES`](#l_paytypes) | Payment types * |
| [`L_CONSCODES`](#l_conscodes) | Consulate codes * |

## LG_XXX_SPECODES

Special codes and authorization codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODETYPE` | smallint |  | Code type (1: Special code, 2: Authorization code, 4: Sales target material code, 5: Salesperson position code) |
| `SPECODETYPE` | smallint |  | Special code types (1: Material card; 2: Material slip; 3: Material slip line; 4: Service received cards; 5: Service provided cards; 6: Purchase discount cards; 7: Purchase expense cards; 8: Sales discount cards; 9: Sales expense cards; 10: Purchase promotion cards; 11: Sales promotion cards; 14: Sales orders; 15: Purchase orders; 16: Sales order slip lines; 17: Purchase order slip lines; 18: Purchase delivery notes; 19: Sales delivery notes; 20: Purchase delivery note lines; 21: Sales delivery note lines; 22: Purchase invoices; 23: Sales invoices) |
| `SPECODE` | varchar | 17 | Special code |
| `DEFINITION_` | varchar | 41 | Description |
| `COLOR` | smallint |  | Color * |
| `WINCOLOR` | int |  | Window color * |
| `SPETYP1` | - |  | The code is defined for special code field 1 of the card (0: No, 1: Yes) † |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_LNGEXCSETS

Record descriptions in other languages ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DOCID` | int |  | Record type (1: Material, 2: Customer/vendor account, 3: Bank, 4: G/L) * |
| `DOCREF` | int |  | Record reference * |
| `FIELDID` | int |  | Field type (1: Material description, 2: Customer/vendor account title, 3: Bank name, 4: G/L account description) * |
| `LANGID` | smallint |  | Selected language * |
| `FIELDCONT` | varchar |  | Description * |

## L_COUNTRY

Countries ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Country code * |
| `NAME` | varchar |  | Name of the country * |
| `COUNTRYNR` | int |  | Country number * |
| `STATESTR` | varchar |  | Field reserved for the state * |

## L_CITY

Cities ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `COUNTRY` | int |  | Country * |
| `NAME` | varchar |  | Name of the city * |

## L_TOWN

Districts ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CTYREF` | int |  | City reference * |
| `CNTRNR` | int |  | Country number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `NAME2` | varchar |  | Description 2 * |
| `NETFLAG` | varchar |  | Network flag * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_DISTRICT

Neighborhoods *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TOWNNR` | int |  | District number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `NAME2` | varchar |  | Description 2 * |
| `NETFLAG` | varchar |  | Network flag * |
| `POSTCODE` | varchar |  | Postal code * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_POSTCODE

Postal codes ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `COUNTRY` | int |  | Country * |
| `CITY` | int |  | City * |
| `POSTCODE` | varchar |  | Postal code * |

## L_CURRENCYLIST

Currency types

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FIRMNR` | smallint |  | Company number |
| `CURTYPE` | smallint |  | Currency type number † |
| `CURCODE` | varchar |  | Currency code † |
| `CURNAME` | varchar |  | Currency name † |
| `COEF` | smallint |  | Coefficient * |
| `SUBDIGITS` | smallint |  | Number of decimal places * |
| `SUBNAME` | varchar |  | Fractional unit name * |
| `DIVFLAG` | smallint |  | Convert by dividing * |
| `EMUCURR` | smallint |  | Eurozone currency * |
| `EURORATE` | float |  | Euro exchange rate * |
| `SUBLIMIT` | smallint |  | Decimal limit * |
| `CURSYMBOL` | varchar |  | Currency symbol ‡ |
| `ROUNDMTD` | smallint |  | Rounding method * |
| `TRIEXCH` | smallint |  | Cross (triangular) rate * |
| `CURINUSE` | smallint |  | Currency in use * |
| `GLOBALID` | varchar |  | Global identifier * |

## L_DAILYEXCHANGES

Daily exchange rates ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Physical address * |
| `DATE_` | datetime |  | Date * |
| `CRTYPE` | smallint |  | Currency type ‡ |
| `RATES1` | float |  | Rate 1 ‡ |
| `RATES2` | float |  | Rate 2 * |
| `RATES3` | float |  | Rate 3 * |
| `RATES4` | float |  | Rate 4 * |
| `EDATE` | datetime |  | Date (date type) ‡ |

## LG_EXCHANGE

Company exchange rates *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record reference * |
| `DATE_` | datetime |  | Date * |
| `CRTYPE` | smallint |  | Type * |
| `RATES1` | float |  | Exchange rate 1 * |
| `RATES2` | float |  | Exchange rate 2 * |
| `RATES3` | float |  | Exchange rate 3 * |
| `RATES4` | float |  | Exchange rate 4 * |
| `EDATE` | datetime |  | End date * |
| `GLOBALID` | varchar |  | Global identifier * |
| `APPROVE` | smallint |  | Lock/approval status * |
| `APPROVEDATE` | datetime |  | Lock/approval date * |

## L_LDOCNUM

Document numbering templates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DOCIDEN` | int |  | Document no. * |
| `APPMODULE` | int |  | Module no. * |
| `FIRMID` | int |  | Company no. * |
| `DIVISID` | int |  | Department no. * |
| `WHID` | int |  | Warehouse no. * |
| `FACTID` | int |  | Factory no. * |
| `GROUPID` | int |  | Groups that can use the template * |
| `ROLEID` | int |  | Roles that can use the template * |
| `USERID` | int |  | Users who can use the template * |
| `FIRSTNUM` | varchar |  | Start number * |
| `LASTNUM` | varchar |  | End number * |
| `EFFSDATE` | datetime |  | Assignment start date * |
| `EFFEDATE` | datetime |  | Assignment end date * |
| `NUMFORM` | smallint |  | Number format numeric/text * |
| `LASTASGND` | varchar |  | Last document number assigned * |
| `SEGMENTS1_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS1_SEGEND` | varchar |  | Range end * |
| `SEGMENTS1_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS1_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS1_FILLCH` | smallint |  | Space character * |
| `SEGMENTS1_SEGFORM` | smallint |  | Sort order * |
| `SEGMENTS1_INCREM` | smallint |  | Incremental * |
| `SEGMENTS1_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS1_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS1_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS2_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS2_SEGEND` | varchar |  | Range end * |
| `SEGMENTS2_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS2_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS2_FILLCH` | smallint |  | Space character * |
| `SEGMENTS2_SEGFORM` | smallint |  | Sort order * |
| `SEGMENTS2_INCREM` | smallint |  | Incremental * |
| `SEGMENTS2_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS2_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS2_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS3_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS3_SEGEND` | varchar |  | Range end * |
| `SEGMENTS3_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS3_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS3_FILLCH` | smallint |  | Space character * |
| `SEGMENTS3_SEGFORM` | smallint |  | Format * |
| `SEGMENTS3_INCREM` | smallint |  | Incremental * |
| `SEGMENTS3_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS3_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS3_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS4_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS4_SEGEND` | varchar |  | Range end * |
| `SEGMENTS4_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS4_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS4_FILLCH` | smallint |  | Space character * |
| `SEGMENTS4_SEGFORM` | smallint |  | Format * |
| `SEGMENTS4_INCREM` | smallint |  | Incremental * |
| `SEGMENTS4_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS4_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS4_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS5_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS5_SEGEND` | varchar |  | Range end * |
| `SEGMENTS5_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS5_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS5_FILLCH` | smallint |  | Space character * |
| `SEGMENTS5_SEGFORM` | smallint |  | Format * |
| `SEGMENTS5_INCREM` | smallint |  | Incremental * |
| `SEGMENTS5_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS5_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS5_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS6_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS6_SEGEND` | varchar |  | Range end * |
| `SEGMENTS6_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS6_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS6_FILLCH` | smallint |  | Space character * |
| `SEGMENTS6_SEGFORM` | smallint |  | Format * |
| `SEGMENTS6_INCREM` | smallint |  | Incremental * |
| `SEGMENTS6_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS6_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS6_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS7_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS7_SEGEND` | varchar |  | Range end * |
| `SEGMENTS7_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS7_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS7_FILLCH` | smallint |  | Space character * |
| `SEGMENTS7_SEGFORM` | smallint |  | Format * |
| `SEGMENTS7_INCREM` | smallint |  | Incremental * |
| `SEGMENTS7_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS7_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS7_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS8_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS8_SEGEND` | varchar |  | Range end * |
| `SEGMENTS8_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS8_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS8_FILLCH` | smallint |  | Space character * |
| `SEGMENTS8_SEGFORM` | smallint |  | Format * |
| `SEGMENTS8_INCREM` | smallint |  | Incremental * |
| `SEGMENTS8_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS8_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS8_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS9_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS9_SEGEND` | varchar |  | Range end * |
| `SEGMENTS9_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS9_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS9_FILLCH` | smallint |  | Space character * |
| `SEGMENTS9_SEGFORM` | smallint |  | Format * |
| `SEGMENTS9_INCREM` | smallint |  | Incremental * |
| `SEGMENTS9_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS9_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS9_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS10_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS10_SEGEND` | varchar |  | Range end * |
| `SEGMENTS10_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS10_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS10_FILLCH` | smallint |  | Space character * |
| `SEGMENTS10_SEGFORM` | smallint |  | Format * |
| `SEGMENTS10_INCREM` | smallint |  | Incremental * |
| `SEGMENTS10_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS10_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS10_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS11_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS11_SEGEND` | varchar |  | Range end * |
| `SEGMENTS11_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS11_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS11_FILLCH` | smallint |  | Space character * |
| `SEGMENTS11_SEGFORM` | smallint |  | Format * |
| `SEGMENTS11_INCREM` | smallint |  | Incremental * |
| `SEGMENTS11_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS11_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS11_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS12_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS12_SEGEND` | varchar |  | Range end * |
| `SEGMENTS12_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS12_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS12_FILLCH` | smallint |  | Space character * |
| `SEGMENTS12_SEGFORM` | smallint |  | Format * |
| `SEGMENTS12_INCREM` | smallint |  | Incremental * |
| `SEGMENTS12_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS12_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS12_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS13_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS13_SEGEND` | varchar |  | Range end * |
| `SEGMENTS13_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS13_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS13_FILLCH` | smallint |  | Space character * |
| `SEGMENTS13_SEGFORM` | smallint |  | Format * |
| `SEGMENTS13_INCREM` | smallint |  | Incremental * |
| `SEGMENTS13_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS13_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS13_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS14_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS14_SEGEND` | varchar |  | Range end * |
| `SEGMENTS14_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS14_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS14_FILLCH` | smallint |  | Space character * |
| `SEGMENTS14_SEGFORM` | smallint |  | Format * |
| `SEGMENTS14_INCREM` | smallint |  | Incremental * |
| `SEGMENTS14_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS14_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS14_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS15_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS15_SEGEND` | varchar |  | Range end * |
| `SEGMENTS15_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS15_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS15_FILLCH` | smallint |  | Space character * |
| `SEGMENTS15_SEGFORM` | smallint |  | Format * |
| `SEGMENTS15_INCREM` | smallint |  | Incremental * |
| `SEGMENTS15_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS15_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS15_RESVD2` | int |  | Reserved field 2 * |
| `SEGMENTS16_SEGSTART` | varchar |  | Range start * |
| `SEGMENTS16_SEGEND` | varchar |  | Range end * |
| `SEGMENTS16_SEGLEN` | smallint |  | Number of characters * |
| `SEGMENTS16_SEGATTRB` | smallint |  | Property * |
| `SEGMENTS16_FILLCH` | smallint |  | Space character * |
| `SEGMENTS16_SEGFORM` | smallint |  | Format * |
| `SEGMENTS16_INCREM` | smallint |  | Incremental * |
| `SEGMENTS16_TXTLANG` | smallint |  | Language setting * |
| `SEGMENTS16_RESVD1` | int |  | Reserved field 1 * |
| `SEGMENTS16_RESVD2` | int |  | Reserved field 2 * |

## L_SHPAGENT

Carrier (shipping) companies

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number ‡ |
| `CODE` | varchar |  | Shipping company code |
| `TITLE` | varchar |  | Shipping company title ‡ |
| `EMAIL` | varchar |  | E-mail address * |
| `WEBADDR` | varchar |  | Website address * |
| `TRACKINGFORM` | varchar |  | Tracking form * |

## L_SHPTYPES

Delivery methods ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `SCODE` | varchar |  | Shipping type code * |
| `SDEF` | varchar |  | Shipping type description * |

## L_CURRENCYPARS

Currency parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FIRMNR` | smallint |  | Company number * |
| `EXCTYPHEADS1` | varchar |  | Exchange rate type title 1 * |
| `EXCTYPHEADS2` | varchar |  | Exchange rate type title 2 * |
| `EXCTYPHEADS3` | varchar |  | Exchange rate type title 3 * |
| `EXCTYPHEADS4` | varchar |  | Exchange rate type title 4 * |
| `USEEXCTYPE` | smallint |  | Exchange rate type to be used * |
| `PTOLERPERC` | smallint |  | Positive tolerance percentage * |
| `NTOLERPERC` | smallint |  | Negative tolerance percentage * |
| `CHKTOLER` | smallint |  | Tolerance control * |
| `CHKTOLEREXC` | smallint |  | Tolerance control on the exchange rate * |
| `CHKTOLERTRN` | smallint |  | Tolerance control on the transaction * |
| `MONFRAC` | smallint |  | Currency decimal places * |
| `USEEXCTYPEITM` | smallint |  | Exchange rate type used for materials * |
| `USEEXCTYPEPRCH` | smallint |  | Exchange rate type used in purchasing * |
| `USEEXCTYPESALE` | smallint |  | Exchange rate type used in sales * |
| `USEEXCTYPECL` | smallint |  | Exchange rate type used for customer/vendor accounts * |
| `USEEXCTYPECS` | smallint |  | Exchange rate type used for checks/notes * |
| `USEEXCTYPEBN` | smallint |  | Exchange rate type used for banks * |
| `USEEXCTYPECASH` | smallint |  | Exchange rate type used for cash desks * |
| `USEEXCTYPEIMPORT` | smallint |  | Exchange rate type used in imports * |
| `USEEXCTYPEEXPORT` | smallint |  | Exchange rate type used in exports * |
| `CHSEXCCOL3` | smallint |  | Selected exchange rate column 3 * |
| `CHSEXCCOL4` | smallint |  | Selected exchange rate column 4 * |
| `CHSEXCCOL1` | smallint |  | Selected exchange rate column 1 * |
| `CHSEXCCOL2` | smallint |  | Selected exchange rate column 2 * |
| `CHKCURRTRNS` | smallint |  | Foreign currency transaction control * |

## L_PRICEINDEX

Price index values *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `IDXTYPREF` | int |  | Index type reference * |
| `IDXDATE` | datetime |  | Index date * |
| `PRICEIDX` | float |  | Price index * |

## L_PRICEINDEXTYP

Price index types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TYPID` | smallint |  | Type ID * |
| `TYPNAME` | varchar |  | Type name * |

## LG_XXX_AVGCURRS

Period average exchange rates *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CURRTYPE` | smallint |  | Currency type |
| `PERIODREF` | int |  | Period reference |
| `AVGCURRVAL` | float |  | Average currency value |

## L_PAYTYPES

Payment types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `NAME2` | varchar |  | Description 2 |

## L_CONSCODES

Consulate codes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDTYPE` | smallint |  | Card type |
| `CODE` | varchar |  | Code |
| `DEFINITION_` | varchar |  | Description |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`
