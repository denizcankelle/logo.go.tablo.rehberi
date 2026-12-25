# Collateral

[← Home](../README.md) · [Türkçe](../../moduller/12-teminat.md) · 4 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_COLLATRLCARD`](#lg_xxx_xx_collatrlcard) | Collateral cards * |
| [`LG_XXX_XX_COLLATRLROLL`](#lg_xxx_xx_collatrlroll) | Collateral slips * |
| [`LG_XXX_XX_COLLATRLTRAN`](#lg_xxx_xx_collatrltran) | Collateral transactions * |
| [`LG_XXX_XX_COLLCOMMPAYTR`](#lg_xxx_xx_collcommpaytr) | Collateral commission payments * |

## LG_XXX_XX_COLLATRLCARD

Collateral cards *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DOC` | smallint |  | Check / note type * |
| `CURRSTAT` | smallint |  | Current status * |
| `PORTFOYNO` | varchar |  | Portfolio number * |
| `PERIODIC` | smallint |  | Fixed-term * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `DOCODE` | varchar |  | Document number * |
| `COLLATRLTYPE` | smallint |  | Collateral type * |
| `COLLUSETYPE` | smallint |  | Collateral usage type * |
| `PROJECTREF` | int |  | Project reference * |
| `BANKREF` | int |  | Bank reference * |
| `BANKPROCTYPE` | smallint |  | Bank transaction type * |
| `CLCARDREF` | int |  | Customer/vendor account reference * |
| `CLBANKNAME` | varchar |  | Customer/vendor account bank name * |
| `CLBANKBRANCH` | varchar |  | Customer/vendor account bank branch * |
| `CLBANKACCNO` | varchar |  | Customer/vendor account bank account no. * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `AMOUNT` | float |  | Quantity/amount * |
| `TRCURR` | smallint |  | TC type * |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `TRNET` | float |  | Transaction currency amount * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount * |
| `COMMTYPE` | smallint |  | Commission type * |
| `COMMRATE` | float |  | Commission rate * |
| `COMMAMOUNT` | float |  | Commission amount * |
| `BSMV` | float |  | BSMV * |
| `STAMPTAX` | float |  | Stamp tax * |
| `CANCELLED` | smallint |  | Canceled * |
| `RISKFACTOR` | float |  | Risk coefficient * |
| `DEFINITION_` | varchar |  | Description * |
| `OWING` | varchar |  | Debtor - check/note * |
| `SERINO` | varchar |  | Serial number * |
| `MUHABIR` | varchar |  | Correspondent * |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `CITY` | varchar |  | City * |
| `KEFIL` | varchar |  | Guarantor * |
| `STAMPAMOUNT` | float |  | Stamp tax amount * |
| `COMPAYOWNER` | smallint |  | Party paying the commission * |
| `COMPAYBANKREF` | int |  | Commission payment bank reference * |
| `MORTGTYPE` | varchar |  | Mortgage type * |
| `MORTGRANK` | varchar |  | Mortgage degree * |
| `MORTGYEVMINO` | varchar |  | Mortgage journal number * |
| `MORTGCILTNO` | varchar |  | Volume number * |
| `MORTGPAGENO` | varchar |  | Page number * |
| `MORTGLINENO` | varchar |  | Sequence number * |
| `MORTGDATE` | datetime |  | Mortgage date * |
| `MORTGPAFTANO` | varchar |  | Map sheet number * |
| `MORTGADANO` | varchar |  | Block (ada) number * |
| `MORTGPARSELNO` | varchar |  | Parcel number * |
| `MORTGAREA` | varchar |  | Surface area * |
| `MORTGBUILDAMNT` | varchar |  | Number of mortgaged buildings * |
| `MORTGBLOCKNO` | varchar |  | Building block number * |
| `MORTGLAYERNO` | varchar |  | Floor number * |
| `MORTGINDPARTNO` | varchar |  | Independent unit number * |
| `MORTGADDR1` | varchar |  | Mortgage address 1 * |
| `MORTGADDR2` | varchar |  | Mortgage address 2 * |
| `REPAYPLANREF` | int |  | Repayment plan reference * |
| `DEVIR` | smallint |  | Carry-forward * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `PRINTCNT` | smallint |  | Print count * |
| `PRINTDATE` | datetime |  | Print date * |
| `EXCSTAMPTAX` | smallint |  | Exempt from stamp tax * |
| `BSMVTAX` | smallint |  | BSMV (banking and insurance transactions tax) applies * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `BANKREF` | [`LG_XXX_BNCARD`](10-banka.md#lg_xxx_bncard) | * |
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `REPAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |

## LG_XXX_XX_COLLATRLROLL

Collateral slips *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CLCARDREF` | int |  | Customer/vendor account reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `ROLLNO` | varchar |  | Slip number * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `DATE_` | datetime |  | Date * |
| `TRCODE` | smallint |  | Transaction type * |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `PROCTYPE` | smallint |  | Transaction type * |
| `ACCOUNTED` | smallint |  | Posted to G/L * |
| `DOCCNT` | smallint |  | Number of checks/notes on the slip * |
| `PRINTCNT` | smallint |  | Print count * |
| `TOTAL` | float |  | Total * |
| `TRCURR` | smallint |  | TC type * |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `TRNET` | float |  | Transaction currency amount * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount * |
| `GENEXP1` | varchar |  | General description 1 * |
| `GENEXP2` | varchar |  | General description 2 * |
| `GENEXP3` | varchar |  | General description 3 * |
| `GENEXP4` | varchar |  | General description 4 * |
| `GENEXP5` | varchar |  | General description 5 * |
| `GENEXP6` | varchar |  | General description 6 * |
| `ACCFICHEREF` | int |  | G/L slip reference * |
| `ACCREF` | int |  | G/L account reference * |
| `CANCELLED` | smallint |  | Canceled * |
| `CANCELLEDACC` | smallint |  | G/L posting has been canceled * |
| `TRADINGGRP` | varchar |  | Trading group * |
| `GENEXCTYP` | smallint |  | Currency type (general) * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `WFSTATUS` | int |  | Workflow status * |
| `PROJECTREF` | int |  | Project reference * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `PRINTDATE` | datetime |  | Print date * |
| `APPROVE` | smallint |  | Lock/approval status * |
| `APPROVEDATE` | datetime |  | Lock/approval date * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |

## LG_XXX_XX_COLLATRLTRAN

Collateral transactions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DATE_` | datetime |  | Date * |
| `COLLCARDREF` | int |  | Collateral card reference * |
| `COLLROLLREF` | int |  | Collateral slip reference * |
| `TRCODE` | smallint |  | Transaction type * |
| `PROCTYPE` | smallint |  | Transaction type * |
| `ACCOUNTED` | smallint |  | Posted to G/L * |
| `STATUS` | smallint |  | Status * |
| `CLCARDREF` | int |  | Customer/vendor account reference * |
| `BANKREF` | int |  | Bank reference * |
| `STATNO` | smallint |  | Status number * |
| `LINENO_` | smallint |  | Line number * |
| `ACCREF` | int |  | G/L account reference * |
| `COSTREF` | int |  | Cost center reference * |
| `CRSACCREF` | int |  | G/L account reference of the closed account * |
| `CRSCOSTREF` | int |  | Cost center reference of the closed account * |
| `CANCELLED` | smallint |  | Canceled * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `BANKREF` | [`LG_XXX_BNCARD`](10-banka.md#lg_xxx_bncard) | * |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

## LG_XXX_XX_COLLCOMMPAYTR

Collateral commission payments *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `COLLATCARDREF` | int |  | Collateral card reference * |
| `COLLATROLLREF` | int |  | Collateral slip reference * |
| `COLLATTRNREF` | int |  | Collateral transaction reference * |
| `PERNR` | smallint |  | Period number * |
| `TRANSTYPE` | smallint |  | Transaction type * |
| `PARENTREF` | int |  | Parent record reference * |
| `DUEDATE` | datetime |  | Due date * |
| `OPRDATE` | datetime |  | Operation date * |
| `LINENR` | smallint |  | Line number * |
| `COMMISSIONTOTAL` | float |  | Commission total * |
| `BSMVTOTAL` | float |  | BSMV (banking and insurance transactions tax) amount * |
| `STAMPTAXTOTAL` | float |  | Stamp tax total * |
| `BNFCHREF` | int |  | Bank slip reference * |
| `MODIFIED` | smallint |  | Modified * |
| `BNACCREF` | int |  | Bank account reference * |
| `TRRATECR` | float |  | Loan exchange rate * |
| `TRRATEACC` | float |  | G/L exchange rate * |
| `EARLYINTRATE` | float |  | Early payment interest * |
| `EARLYINTTOT` | float |  | Early payment interest amount * |
| `LATEINTRATE` | float |  | Late payment interest rate * |
| `LATEINTTOT` | float |  | Late payment interest amount * |
| `ORGLOGICALREF` | int |  | Original record reference * |
| `WFSTATUS` | int |  | Workflow status * |
| `DEVIR` | smallint |  | Carry-forward * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COLLATCARDREF` | [`LG_XXX_XX_COLLATRLCARD`](#lg_xxx_xx_collatrlcard) | * |
| `COLLATROLLREF` | [`LG_XXX_XX_COLLATRLROLL`](#lg_xxx_xx_collatrlroll) | * |
| `COLLATTRNREF` | [`LG_XXX_XX_COLLATRLTRAN`](#lg_xxx_xx_collatrltran) | * |
| `BNFCHREF` | [`LG_XXX_XX_BNFICHE`](10-banka.md#lg_xxx_xx_bnfiche) | * |
| `BNACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
