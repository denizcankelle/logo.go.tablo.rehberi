# Checks and Promissory Notes

[← Home](../README.md) · [Türkçe](../../moduller/08-cek-ve-senet.md) · 4 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_CSCARD`](#lg_xxx_xx_cscard) | Check and promissory note cards |
| [`LG_XXX_XX_CSROLL`](#lg_xxx_xx_csroll) | Check/note slips |
| [`LG_XXX_XX_CSTRANS`](#lg_xxx_xx_cstrans) | Check/note transactions |
| [`LG_XXX_XX_CSPAYMENT`](#lg_xxx_xx_cspayment) | Partial collections and payments of checks/notes * |

## LG_XXX_XX_CSCARD

Check and promissory note cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DOC` | smallint |  | Check/note type (1: Customer check, 2: Customer note, 3: Own check, 4: Own note payable) |
| `CURRSTAT` | smallint |  | Current status (1: In portfolio, 2: Endorsed, 3: Given as collateral, 4: Sent for collection, 5: Protested and sent for collection, 6: Returned, 7: Protested, 8: Collected, 9: Own check, 10: Own note payable, 11: Bounced, 12: Uncollectible) |
| `OURBANKREF` | int |  | Bank check * |
| `PORTFOYNO` | varchar | 9 | Portfolio number |
| `SERINO` | varchar | 25 | Check number |
| `BANKNAME` | varchar | 21 | Bank name |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `CITY` | varchar | 15 | City (place of payment) |
| `OWING` | varchar | 31 | Debtor - check/note |
| `KEFIL` | varchar | 31 | Guarantor * |
| `MUHABIR` | varchar | 11 | Correspondent * |
| `BRANCH` | smallint |  | Branch * |
| `DUEDATE` | datetime |  | Due date |
| `SETDATE` | datetime |  | Issue date |
| `STAMP` | float |  | Stamp * |
| `AMOUNT` | float |  | Amount |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `TRNET` | float |  | Transaction currency amount |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount * |
| `RISKUPDATE` | smallint |  | To be deducted from risk * |
| `DEVIR` | smallint |  | Carry-forward |
| `INUSE` | smallint |  | In use * |
| `EXTENREF` | int |  | File extension reference * |
| `COLLREPRATE` | float |  | RC exchange rate at collection * |
| `COLLTRRATE` | float |  | Transaction currency exchange rate at collection * |
| `CANCELLED` | smallint |  | Canceled (0: No, 1: Yes) * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) * |
| `WFSTATUS` | int |  | Not in use * |
| `BNBRANCHNO` | varchar | 17 | Bank branch number * |
| `BNACCOUNTNO` | varchar | 17 | Bank account number * |
| `DEPTADDR1` | varchar | 51 | Debtor address 1 * |
| `DEPTADDR2` | varchar | 51 | Debtor address 2 * |
| `DEPTCITY` | varchar | 21 | Debtor - city name * |
| `DEPTCITYCODE` | varchar | 13 | Debtor - city code * |
| `DEPTCOUNTRY` | varchar | 21 | Debtor - country name * |
| `DEPTCOUNTRYCODE` | varchar | 13 | Debtor - country code * |
| `DEPTPOSTCODE` | varchar | 11 | Debtor - postal code * |
| `DEPTTELNRS1` | varchar | 16 | Debtor - phone number 1 * |
| `DEPTTELNRS2` | varchar | 16 | Debtor - phone number 2 * |
| `DEPTFAXNR` | varchar | 16 | Debtor - fax number * |
| `DEPTTOWN` | varchar | 51 | Debtor - district name * |
| `DEPTTOWNCODE` | varchar | 13 | Debtor - district code * |
| `DEPTDISTRICT` | varchar | 51 | Debtor - neighborhood name * |
| `DEPTDISTRICTCODE` | varchar | 13 | Debtor - neighborhood code * |
| `OPSTAT` | smallint |  | Transaction status * |
| `PRINTCNT` | smallint |  | Number of printed copies * |
| `NEWSERINO` | varchar | 31 | New serial no. * |
| `PROJECTREF` | int |  | Project reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDDATE, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OURBANKREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

## LG_XXX_XX_CSROLL

Check/note slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Bank account reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `ROLLNO` | varchar | 9 | Slip number * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `DATE_` | datetime |  | Date * |
| `TRCODE` | smallint |  | Transaction type (1: Check receipt, 2: Note receipt, 3: Check issue (to customer/vendor), 4: Note issue (to customer/vendor), 5: Check issue (bank collection), 6: Note issue (bank collection), 7: Check issue (bank collateral), 8: Note issue (bank collateral), 9: Transaction slip (customer check), 10: Transaction slip (customer note), 11: Transaction slip (own check), 12: Transaction slip (own note payable)) |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `DESTBRANCH` | smallint |  | Destination division * |
| `DESTDEPARTMENT` | smallint |  | Destination department * |
| `CARDMD` | smallint |  | Card module number (1: 4 Customer/vendor account (5); 5: 8 Bank account (7)) * |
| `PROCTYPE` | smallint |  | Transaction slip type * |
| `ONEPAYLINE` | smallint |  | (Average) single-line payment * |
| `FROMCASH` | smallint |  | From cash desk * |
| `ACCOUNTED` | smallint |  | Posted to G/L * |
| `AVERAGEAGE` | int |  | Average age * |
| `DOCCNT` | smallint |  | Number of checks/notes on the slip * |
| `PRINTCNT` | smallint |  | Number of times printed * |
| `TOTAL` | float |  | Amount * |
| `TRCURR` | smallint |  | TC type * |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `TRNET` | float |  | Transaction amount * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount * |
| `GENEXP1` | varchar | 51 | Description * |
| `GENEXP2` | varchar | 51 | Description * |
| `GENEXP3` | varchar | 51 | Description * |
| `GENEXP4` | varchar | 51 | Description * |
| `ACCFICHEREF` | int |  | G/L slip reference * |
| `CASHTRANSREF` | int |  | Cash desk transaction reference * |
| `ACCREF` | int |  | G/L account reference * |
| `CANCELLED` | smallint |  | Canceled * |
| `CANCELLEDACC` | smallint |  | G/L posting canceled (0: No, 1: Yes) * |
| `TRADINGGRP` | varchar | 17 | Trading group * |
| `GENEXCTYP` | smallint |  | Currency type (general) * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) * |
| `WFSTATUS` | int |  | Not in use * |
| `OPSTAT` | smallint |  | Transaction status * |
| `INFIDX` | float |  | Inflation index * |
| `PROJECTREF` | int |  | Project reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDDATE, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | TRCODE=01, 02, 03, 04, 09, 10, 11, 12 |
| `CARDREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | TRCODE=05, 06, 07, 08, |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `CASHTRANSREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) |  |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

## LG_XXX_XX_CSTRANS

Check/note transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATE_` | datetime |  | Date |
| `CSREF` | int |  | Check / note card reference |
| `ROLLREF` | int |  | Slip reference * |
| `TRCODE` | smallint |  | Transaction type * |
| `ACCOUNTED` | smallint |  | Posted to G/L * |
| `DEVIR` | smallint |  | Carry-forward * |
| `STATUS` | smallint |  | Status (1: In portfolio, 2: Endorsed, 3: Given as collateral, 4: Sent for collection, 5: Protested and sent for collection, 6: Returned, 7: Protested, 8: Collected, 9: Own check, 10: Own note payable, 11: Bounced, 12: Uncollectible) |
| `CARDMD` | smallint |  | Card module number (1: 4 Customer/vendor account (5); 5: 8 Bank account (7)) * |
| `CARDREF` | int |  | Card reference |
| `STATNO` | smallint |  | Status number * |
| `LINENO_` | smallint |  | Line number within the slip * |
| `ACCREF` | int |  | G/L account reference * |
| `COSTREF` | int |  | Cost center reference * |
| `CRSACCREF` | int |  | G/L account reference of the closed account * |
| `CRSCOSTREF` | int |  | Cost center reference of the closed account * |
| `FROMCASH` | smallint |  | From cash desk * |
| `CANCELLED` | smallint |  | Canceled * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `OPSTAT` | smallint |  | Transaction status * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CSREF` | [`LG_XXX_XX_CSCARD`](#lg_xxx_xx_cscard) |  |
| `ROLLREF` | [`LG_XXX_XX_CSROLL`](#lg_xxx_xx_csroll) |  |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `COSTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CRSCOSTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | TRCODE=01, 02, 03, 04, 09, 10, 11, 12 |
| `CARDREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | TRCODE=05, 06, 07, 08, |

## LG_XXX_XX_CSPAYMENT

Partial collections and payments of checks/notes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PAYTYPE` | smallint |  | Payment type * |
| `BNACCREF` | int |  | Bank account reference * |
| `CSHACCREF` | int |  | Cash desk reference * |
| `CASHTRNSREF` | int |  | Cash desk transaction reference * |
| `BNFCREF` | int |  | Bank slip reference * |
| `CLFCREF` | int |  | Customer/vendor account slip reference * |
| `CSREF` | int |  | Check / note card reference * |
| `DATE_` | datetime |  | Date * |
| `AMOUNT` | float |  | Quantity/amount * |
| `DUEDIFFAMNT` | float |  | Late charge amount * |
| `TRCURR` | smallint |  | TC type * |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `TRNET` | float |  | Transaction currency amount * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount * |
| `DEVIR` | smallint |  | Carry-forward * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BNACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
