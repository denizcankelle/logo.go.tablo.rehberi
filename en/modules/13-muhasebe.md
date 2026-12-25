# General Ledger

[← Home](../README.md) · [Türkçe](../../moduller/13-muhasebe.md) · 24 tables

| Table | Description |
|---|---|
| [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | Chart of accounts |
| [`LG_XXX_XX_EMFICHE`](#lg_xxx_xx_emfiche) | G/L slip headers |
| [`LG_XXX_XX_EMFLINE`](#lg_xxx_xx_emfline) | G/L slip lines |
| [`LG_XXX_XX_EMUHTOT`](#lg_xxx_xx_emuhtot) | Monthly totals of G/L accounts (GO 3 and GO Wings queries read them from the LV_XXX_XX_EMUHTOT view) |
| [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | Cost centers ‡ |
| [`LG_XXX_CRDACREF`](#lg_xxx_crdacref) | G/L accounts linked to cards |
| [`LG_XXX_ACCCODES`](#lg_xxx_acccodes) | G/L integration link codes ‡ |
| [`LG_XXX_ACCOUNTTEMPLATES`](#lg_xxx_accounttemplates) | G/L account templates * |
| [`LG_XXX_ACCDISTTEMP`](#lg_xxx_accdisttemp) | G/L distribution templates * |
| [`LG_XXX_ACCDISTTEMPLN`](#lg_xxx_accdisttempln) | G/L distribution template lines * |
| [`LG_XXX_XX_ACCDISTDETLN`](#lg_xxx_xx_accdistdetln) | Distribution details of G/L slip lines ‡ |
| [`LG_XXX_XX_EMFLNINFCOEF`](#lg_xxx_xx_emflninfcoef) | Inflation adjustment coefficients of G/L lines * |
| [`LG_XXX_XX_JOURNAL`](#lg_xxx_xx_journal) | Journal number tracking * |
| [`LG_XXX_FINTBLHEADER`](#lg_xxx_fintblheader) | Financial statement definitions * |
| [`LG_XXX_FINTABLEITEM`](#lg_xxx_fintableitem) | Financial statement lines * |
| [`LG_XXX_FINTBLLINEACC`](#lg_xxx_fintbllineacc) | Accounts linked to financial statement lines * |
| [`LG_XXX_XX_PREACCDISTDETLINE`](#lg_xxx_xx_preaccdistdetline) | Distribution details before G/L posting * |
| [`LG_XXX_GLCONNFILT`](#lg_xxx_glconnfilt) | G/L link code filters * |
| [`LG_XXX_REFLECT`](#lg_xxx_reflect) | Reflection definitions * |
| [`LG_XXX_REFLECTTRANS`](#lg_xxx_reflecttrans) | Reflection transactions * |
| [`LG_XXX_XX_REFLECTASGN`](#lg_xxx_xx_reflectasgn) | Links between reflections and G/L slips * |
| [`LG_XXX_EMGRPASS`](#lg_xxx_emgrpass) | Links between employees and groups ‡ |
| [`LG_XXX_EMUHACCSUBACCASGN`](#lg_xxx_emuhaccsubaccasgn) | Mapping of G/L accounts and subaccounts * |
| [`LG_XXX_COMPANSEACC`](#lg_xxx_companseacc) | Offset account mappings * |

## LG_XXX_EMUHACC

Chart of accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use * |
| `CODE` | varchar | 25 | G/L account code |
| `DEFINITION_` | varchar | 51 | Description |
| `EXTNAME` | varchar | 41 | Second description * |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `UNITS` | varchar | 5 | Unit * |
| `ADDINFOPTR` | int |  | Additional information reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `CURRDIFREF` | int |  | Exchange difference account reference * |
| `SUBACCOUNTS` | smallint |  | Number of subaccounts (internal use) * |
| `LEVEL_` | smallint |  | Level * |
| `GROUPCODE` | smallint |  | Group code |
| `ACCTYPE` | smallint |  | Account type (0: Debit, 1: Credit, 2: Debit and credit) * |
| `QUANCTRL` | smallint |  | Level control * |
| `CENTERCTRL` | smallint |  | Cost center control * |
| `EXTENREF` | int |  | File extension reference * |
| `ORGLOGICALREF` | int |  | Original record reference * |
| `WFSTATUS` | int |  | Not in use * |
| `POSTINGONLY` | smallint |  | Not in use * |
| `CATEGORY` | int |  | Not in use * |
| `FTFLAGS` | varchar | 51 | Not in use * |
| `MONETARY` | smallint |  | Monetary / non-monetary * |
| `PROJECTCTRL` | smallint |  | Project control (0=Continue; 1=Warn the user; 2=Stop the transaction) * |
| `NOTINFLATED` | smallint |  | Inflation calculation flag (0=Combine; 1=Do not combine) * |
| `CURRDIFFDEBTREF` | int |  | G/L account reference * |
| `INFDIFFACCREF` | int |  | Inflation difference account reference * |
| `SPECODE2` | varchar |  | Special code 2 |
| `SPECODE3` | varchar |  | Special code 3 |
| `SPECODE4` | varchar |  | Special code 4 |
| `SPECODE5` | varchar |  | Special code 5 |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) |  |
| `CURRDIFREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `CURRDIFFDEBTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |

## LG_XXX_XX_EMFICHE

G/L slip headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TRCODE` | smallint |  | Slip type (1: Opening, 2: Collection, 3: Payment, 4: Journal, 5: Special, 6: Exchange difference) ‡ |
| `FICHENO` | varchar | 9 | Slip number ‡ |
| `DATE_` | datetime |  | Date * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `DOCODE` | varchar | 9 | Document number * |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `MODULENO` | smallint |  | Module number (integrated modules) * |
| `SOURCEFREF` | int |  | Reference of the related slip in the related module * |
| `EXTENREF` | int |  | File extension reference * |
| `GENEXP1` | varchar | 51 | General description ‡ |
| `GENEXP2` | varchar | 51 | General description * |
| `GENEXP3` | varchar | 51 | General description * |
| `GENEXP4` | varchar | 51 | General description * |
| `JOURNALNO` | int |  | Journal entry number * |
| `TOTALACTIVE` | float |  | Total active * |
| `TOTALPASSIVE` | float |  | Not-in-use total * |
| `CANCELLED` | smallint |  | Canceled ‡ |
| `PRINTCNT` | smallint |  | Number of times printed * |
| `MODULENR` | smallint |  | Module number ‡ |
| `CANCFREF` | int |  | Not in use * |
| `EMUTOTACTIVE` | float |  | Total active (EURO) * |
| `EMUTOTPASSIVE` | float |  | Not-in-use total (EURO) * |
| `GENEXCTYP` | smallint |  | Currency type (general) * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `ORGLOGICALREF` | int |  | Original record reference * |
| `REPTOTACTIVE` | float |  | Total active (RC) * |
| `REPTOTPASSIVE` | float |  | Not-in-use total (RC) * |
| `TEXTINC` | smallint |  | Contains a detailed description * |
| `WFSTATUS` | int |  | Not in use * |
| `CROSSFREF` | int |  | Reversing entry reference * |
| `CROSSFLAG` | smallint |  | Reversal flag (0: Original; 1: Reversed) * |
| `DOCTYPE` | smallint |  | Slip cost of sales status (0: Normal; 1: Cost of sales; 2: Cost of sales differences) ‡ |
| `ORGLOGOID` | varchar | 25 | Data center * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

## LG_XXX_XX_EMFLINE

G/L slip lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number ‡ |
| `DATE_` | datetime |  | Date |
| `SIGN` | smallint |  | Debit/credit sign |
| `ACCOUNTREF` | int |  | G/L account reference |
| `ACCFICHEREF` | int |  | G/L slip reference ‡ |
| `CENTERREF` | int |  | Cost center reference ‡ |
| `TRCODE` | smallint |  | Slip type (1: Opening, 2: Collection, 3: Payment, 4: Journal, 5: Special, 6: Exchange difference) |
| `BRANCH` | smallint |  | Division ‡ |
| `KEBIRCODE` | varchar | 25 | Ledger account code * |
| `ACCOUNTCODE` | varchar | 25 | G/L account code |
| `SPECODE` | varchar | 17 | Special code * |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `LINENO_` | smallint |  | Line number * |
| `LINEEXP` | varchar | 51 | Line description ‡ |
| `CANCELLED` | smallint |  | Canceled |
| `TRCURR` | smallint |  | TC type ‡ |
| `CURRDIFFCALC` | smallint |  | Exchange difference account * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount * |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `TRNET` | float |  | Transaction currency amount ‡ |
| `AMNT` | float |  | Quantity * |
| `EXTENREF` | int |  | File extension reference * |
| `EMUDEBIT` | float |  | Debit (EURO) * |
| `EMUCREDIT` | float |  | Credit (EURO) * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `CROSSCODE` | varchar | 25 | Offset account code ‡ |
| `INFIDX` | float |  | Inflation index * |
| `NOTINFLATED` | smallint |  | Inflation flag (0=Combine; 1=Do not combine) * |
| `NOTCALCULATED` | smallint |  | Inflation calculation flag (0=Combine; 1=Do not combine) * |
| `FROMWHERE` | smallint |  | Source * |
| `OWNERACCREF` | int |  | G/L account reference * |
| `CODEREF` | int |  | Code reference † |
| `LINETYPE` | smallint |  | Line type † |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](#lg_xxx_xx_emfiche) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) |  |

## LG_XXX_XX_EMUHTOT

Monthly totals of G/L accounts (GO 3 and GO Wings queries read them from the LV_XXX_XX_EMUHTOT view)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ACCOUNTREF` | int |  | G/L account reference |
| `TRANCOUNT` | int |  | Number of transactions * |
| `TOTTYPE` | smallint |  | Total type (1: G/L total in TL, 2: G/L total in foreign currency, 3: G/L total in units, 4: Cost center total in TL, 5: Cost center total in foreign currency) |
| `MONTH_` | smallint |  | Month * |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `DEBITREM` | float |  | Debit balance * |
| `CREDITREM` | float |  | Credit balance * |
| `DEBITINFL` | float |  | Inflation debit total * |
| `CREDITINFL` | float |  | Inflation credit total * |
| `YEAR_` | smallint |  | Year |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |

## LG_XXX_EMCENTER

Cost centers ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number ‡ |
| `CODE` | varchar | 17 | Overhead code ‡ |
| `DEFINITION_` | varchar | 51 | Overhead description ‡ |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `UNITS` | varchar | 5 | Unit * |
| `ADDINFOREF` | int |  | Additional information reference * |
| `EXTENREF` | int |  | File extension reference * |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use * |
| `ORGLOGICALREF` | int |  | Original record reference * |
| `WFSTATUS` | int |  | Not in use * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

## LG_XXX_CRDACREF

G/L accounts linked to cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TRCODE` | smallint |  | Card type (1: Material; 3: Service received; 4: Service sold; 5: Customer/vendor account; 8: Cash desk transaction; 9: Purchase promotion; 10: Sales promotion; 11: Purchase discount; 12: Sales discount; 13: Purchase expense; 14: Sales expense) |
| `CARDREF` | int |  | Customer/vendor account card reference |
| `TYP` | smallint |  | Transaction type (for trCode=1: 1: Purchase, 2: Other receipt, 3: Sale, 4: Other issue, 5: Consumption, 6: Scrap, 7: Other receipt, 8: User-defined receipt, 9: User-defined issue, 10: Purchase return, 11: Sales return, 12: Purchase discount, 13: Sales discount, 14: Purchase expense, 15: Sales expense, 16: Promotion received, 17: Promotion given, 18: Promotion VAT, 19: Profit/loss on sale, 20: Depreciation and depletion shares, 21: Revaluations, 22: Deductible next year, 23: Accumulated depreciation, 24: Fixed asset expenses) (for trcode=3: 1: Services, 2: Service discounts, 3: Service expenses, 4: Service promotions, 5: Service returns) |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference * |
| `PROJECTREF` | int |  | Project reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | TRCODE=1 |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) |  |
| `CARDREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | TRCODE=3,4 |
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | TRCODE=5 |
| `CARDREF` | [`LG_XXX_KSCARD`](09-kasa.md#lg_xxx_kscard) | TRCODE=8 |
| `CARDREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) | TRCODE=9,10 |
| `CARDREF` | [`LG_XXX_DECARDS`](06-satis-ve-fiyat.md#lg_xxx_decards) | TRCODE=11,12,13,14 |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

## LG_XXX_ACCCODES

G/L integration link codes ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `MODNR` | smallint |  | Module number * |
| `GRPFILTER` | image |  | Group filter * |
| `VATRATE` | float |  | VAT rate * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `LINEEXP` | varchar | 31 | Line description * |
| `CALCFORMULA` | varchar | 64 | Calculated formula * |
| `INDEXCODE` | varchar | 25 | Index code * |
| `PREVALUE` | smallint |  | To be used as the default value * |
| `PRDIFF` | smallint |  | Prices * |
| `PROJECTREF` | int |  | Project reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |

## LG_XXX_ACCOUNTTEMPLATES

G/L account templates *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `TRCODE` | smallint |  | Transaction type * |
| `TYP` | smallint |  | Type * |
| `LASTPARTLEVEL` | smallint |  | Last breakdown level * |
| `LASTCODE` | varchar |  | Last code * |
| `USECARDCODE` | smallint |  | Use the card code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |

## LG_XXX_ACCDISTTEMP

G/L distribution templates *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `CODE` | varchar | 25 | G/L distribution template code * |
| `NAME` | varchar | 51 | G/L distribution template description * |
| `SPECODE` | varchar | 11 | G/L distribution template special code * |
| `CYPHCODE` | varchar | 11 | G/L distribution template authorization code * |
| `PRIORITY` | smallint |  | Priority * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `TEXTINC` | smallint |  | Contains a detailed description (1: Yes, 0: No) * |
| `WFSTATUS` | int |  | Not in use * |
| `BEGACCCODE` | varchar |  | Start account code * |
| `ENDACCCODE` | varchar |  | End account code * |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |

## LG_XXX_ACCDISTTEMPLN

G/L distribution template lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DISTTEMPREF` | int |  | Account distribution template LOGICALREF * |
| `CENTERREF` | int |  | Cost center reference * |
| `PROJECTREF` | int |  | Project reference * |
| `DISTFACT` | float |  | Distribution factor * |
| `LINENR` | smallint |  | Line number * |
| `LINEEXP` | varchar |  | Line description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](02-birim-ve-varyant.md#lg_xxx_disttemp) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |

## LG_XXX_XX_ACCDISTDETLN

Distribution details of G/L slip lines ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ACCFICHEREF` | int |  | EMFICHE LOGICALREF * |
| `LINENR` | smallint |  | Line number * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `PREVLINEREF` | int |  | Project reference ‡ |
| `CENTERREF` | int |  | Cost center reference * |
| `PROJECTREF` | int |  | Project reference ‡ |
| `BRANCH` | smallint |  | Division * |
| `DISTRATE` | float |  | Distribution rate ‡ |
| `CREDEBNET` | float |  | Debit/credit net amount ‡ |
| `EMUCREDEBNET` | float |  | Debit/credit net amount (EURO) * |
| `TRCURR` | smallint |  | TC type * |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `TRNET` | float |  | Transaction currency amount ‡ |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `TRCODE` | smallint |  | Slip type * |
| `DATE_` | datetime |  | Date * |
| `TSIGN` | smallint |  | Debit/credit sign * |
| `CANCELLED` | smallint |  | Canceled * |
| `WFSTATUS` | int |  | Not in use * |
| `DEPARTMENT` | smallint |  | Department * |
| `STATUS` | smallint |  | Status * |
| `MONTH_` | smallint |  | Month * |
| `YEAR_` | smallint |  | Year * |
| `DISTTEMPREF` | int |  | Distribution template reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](02-birim-ve-varyant.md#lg_xxx_disttemp) | * |

## LG_XXX_XX_EMFLNINFCOEF

Inflation adjustment coefficients of G/L lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHEREF` | int |  | Emfiche reference * |
| `INVREF` | int |  | Invoice reference * |
| `LINEREF` | int |  | Emfline reference * |
| `FICHEDATE` | datetime |  | Slip date * |
| `COEFARR0 … COEFARR13` | float |  | Inflation coefficient (14 fields) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |

## LG_XXX_XX_JOURNAL

Journal number tracking *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `BRANCHNR` | smallint |  | Division number * |
| `LSTJNDATE` | datetime |  | Last journal date * |
| `LSTJNUMBER` | int |  | Last journal number * |

## LG_XXX_FINTBLHEADER

Financial statement definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TABTYPE` | smallint |  | Statement type * |
| `TABNAME` | varchar | 81 | Statement name * |
| `ITEMSZ` | smallint |  | Not in use * |
| `TOTALTYP` | smallint |  | Total type * |
| `CURRTYP` | smallint |  | Currency type * |
| `REPLEVEL` | smallint |  | Report level * |
| `TABLEMULT` | int |  | Statement multiplier * |
| `TABLEGENEXP` | varchar | 31 | Statement description * |
| `TABLEEXP` | varchar | 81 | Statement description * |
| `WFSTATUS` | int |  | Not in use * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_FINTABLEITEM

Financial statement lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LINENO_` | smallint |  | Line number * |
| `SIDE` | smallint |  | Side (assets/liabilities) * |
| `ITEMLEVEL` | smallint |  | Account level * |
| `CALCTYPE` | smallint |  | Transaction type * |
| `REMTYPE` | smallint |  | Reverse balance * |
| `LINETYPE` | smallint |  | Line type * |
| `ITEMTYPE` | smallint |  | Item type (1: Group; 2: Account; 3: Account range; 4: Subtotal; 6: Profit/loss; 8: Page layout; 9: Formula) * |
| `TOTTYPE` | smallint |  | Account type (TagNo + 1) * |
| `ACCTYPE` | smallint |  | Account type * |
| `PRINTINREPORT` | smallint |  | Report printing * |
| `CURRTYPE` | smallint |  | Currency type * |
| `TOTALTL` | float |  | Total TL * |
| `TOTALCURR` | float |  | Total foreign currency * |
| `ITEMNAME` | varchar | 81 | Material name * |
| `ITEMCODE` | varchar | 25 | Account code * |
| `BEGCODE` | varchar | 25 | Account range start code * |
| `ENDCODE` | varchar | 25 | Account range end code * |
| `FORMULA` | varchar | 201 | Formula * |
| `RATES1` | varchar | 25 | Exchange rate 1 * |
| `RATES2` | varchar | 25 | Exchange rate 2 * |
| `RATES3` | varchar | 25 | Exchange rate 3 * |
| `RATES4` | varchar | 25 | Exchange rate 4 * |
| `TABLEREF` | int |  | Financial statement reference * |
| `TAXDECLLNREF` | int |  | Tax return line reference * |
| `FIELDNR` | smallint |  | Field number * |
| `TAXDECLTYP` | smallint |  | Tax return type * |
| `KDV1TXT` | varchar |  | VAT text 1 * |

## LG_XXX_FINTBLLINEACC

Accounts linked to financial statement lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TBLREF` | int |  | Statement reference * |
| `LNREF` | int |  | Line reference * |
| `TBLTYP` | smallint |  | Statement type * |
| `ACCOUNTREF` | int |  | G/L account reference * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |

## LG_XXX_XX_PREACCDISTDETLINE

Distribution details before G/L posting *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHEREF` | int |  | Slip reference * |
| `LINENR` | smallint |  | Line number * |
| `PREVLINEREF` | int |  | Parent material class line reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `PROJECTREF` | int |  | Project reference * |
| `DISTRATE` | float |  | Distribution rate * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `DATE_` | datetime |  | Date * |
| `TSIGN` | smallint |  | Debit/credit sign * |
| `CANCELED` | smallint |  | Canceled * |
| `WFSTATUS` | int |  | Workflow status * |
| `STATUS` | smallint |  | Status * |
| `MONTH_` | smallint |  | Month * |
| `YEAR_` | smallint |  | Year * |
| `PREVLINETYPE` | smallint |  | Previous line type * |
| `MODULNR` | smallint |  | Module number * |
| `DISTTEMPREF` | int |  | Distribution template reference * |
| `MADDTAXLNREF` | int |  | Multiple additional tax line reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](02-birim-ve-varyant.md#lg_xxx_disttemp) | * |

## LG_XXX_GLCONNFILT

G/L link code filters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CONNECTIONREF` | int |  | G/L link code reference * |
| `SELNR` | smallint |  | Filter number * |
| `SELTYPE` | smallint |  | Filter type * |
| `GRPVALUE` | varchar |  | Group value * |
| `BEGVALUE` | varchar |  | Start value * |
| `ENDVALUE` | varchar |  | End value * |

## LG_XXX_REFLECT

Reflection definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 9 | Reflection code * |
| `DEFINITION` | varchar | 51 | Reflection description * |
| `EXPACCREF` | int |  | Period profit/loss account reference * |
| `EXPACCCODE` | varchar | 25 | Period profit/loss account code * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `MODULENO` | smallint |  | Module number * |
| `BFIRSTFICHE` | smallint |  | First slip created * |
| `BSECONDFICHE` | smallint |  | Second slip created * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXPACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |

## LG_XXX_REFLECTTRANS

Reflection transactions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHEREF` | int |  | Reflection reference * |
| `LINENR` | smallint |  | Line number * |
| `PERLINENR` | smallint |  | Parent line no. * |
| `LINEREF` | int |  | Parent line reference * |
| `EXBEGACCREF` | int |  | Start expense account reference * |
| `EXBEGACCCODE` | varchar | 25 | Start expense account code * |
| `EXENDACCREF` | int |  | End expense account reference * |
| `EXENDACCCODE` | varchar | 25 | End expense account code * |
| `EXRATIO` | float |  | Outgoing account rate * |
| `YHACCREF` | int |  | Outgoing reflection account reference * |
| `YHACCCODE` | varchar | 25 | Outgoing reflection account code * |
| `YHRATIO` | float |  | Outgoing reflection account rate * |
| `INACCREF` | int |  | Reflection account reference * |
| `INACCCODE` | varchar | 25 | Reflection account code * |
| `INRATIO` | float |  | Reflection account rate * |
| `PROJECTREF` | int |  | Project reference * |
| `CENTERREF` | int |  | Cost center reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FICHEREF` | [`LG_XXX_REFLECT`](#lg_xxx_reflect) |  |
| `LINEREF` | [`LG_XXX_REFLECTTRANS`](#lg_xxx_reflecttrans) |  |
| `EXBEGACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `EXENDACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `YHACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `INACCREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](#lg_xxx_emcenter) | * |

## LG_XXX_XX_REFLECTASGN

Links between reflections and G/L slips *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `REFLECTREF` | int |  | Reflection reference * |
| `ACCFICHEREF` | int |  | G/L slip reference * |
| `FICHETYPE` | smallint |  | Slip type (1: Reflection 1; 2: Reflection 2; 3: Expense closing slip; 4: Income closing slip) * |
| `BRANCH` | smallint |  | Division * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `DEPARTMENT` | smallint |  | Department * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](#lg_xxx_xx_emfiche) | * |

## LG_XXX_EMGRPASS

Links between employees and groups ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `EMPGRPREF` | int |  | Employee group reference |
| `PRIORITY` | smallint |  | Priority |
| `EMPREF` | int |  | Employee reference |
| `DOMINSHFTGRP` | smallint |  | Shift to be used |

## LG_XXX_EMUHACCSUBACCASGN

Mapping of G/L accounts and subaccounts *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACCOUNTREF` | int |  | G/L account reference |
| `SUBACCOUNTREF` | int |  | Subaccount reference * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](#lg_xxx_emuhacc) | * |

## LG_XXX_COMPANSEACC

Offset account mappings *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Account card reference |
| `ACCOUNTREF` | int |  | Offset account reference |
| `TRNTYPE` | smallint |  | Transaction type |
| `MIRRORACC` | smallint |  | Offset account (0: No; 1: Yes) |
