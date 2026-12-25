# Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/14-sabit-kiymet.md) · 8 tables

| Table | Description |
|---|---|
| [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | Fixed asset records ‡ |
| [`LG_XXX_FAYEAR`](#lg_xxx_fayear) | Annual depreciation and revaluation data of fixed assets ‡ |
| [`LG_XXX_FAYEARSTOP`](#lg_xxx_fayearstop) | Periods in which depreciation is suspended * |
| [`LG_XXX_FATRANS`](#lg_xxx_fatrans) | Fixed asset custody transactions * |
| [`LG_XXX_FAEXPENSE`](#lg_xxx_faexpense) | Expenses linked to a fixed asset * |
| [`LG_XXX_FAREGNEWVALUE`](#lg_xxx_faregnewvalue) | Fixed asset new value records * |
| [`L_FAREGEXPC`](#l_faregexpc) | Fixed asset expense codes * |
| [`L_FAREGTYPES`](#l_faregtypes) | Fixed asset types * |

## LG_XXX_FAREGIST

Fixed asset records ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `REGCODE` | varchar | 17 | Record code * |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `TRANSFER` | smallint |  | Carry-forward / new record (1: For transfer; 0: For purchase) * |
| `CRDREF` | int |  | Card reference * |
| `FICHEREF` | int |  | Transaction reference (material slip / delivery note) * |
| `DATEIN` | datetime |  | Purchase date * |
| `DATEOFDEPR` | datetime |  | Depreciation start * |
| `QUANTITY` | float |  | Quantity * |
| `TOTOUT` | float |  | Deducted quantity * |
| `INVALUE` | float |  | Acquisition cost * |
| `VATAMOUNT` | float |  | Deductible VAT * |
| `VATDUR` | smallint |  | VAT period * |
| `DEPRRATE` | float |  | Depreciation rate * |
| `DEPRDUR` | smallint |  | Depreciation duration * |
| `DEPRTYPE` | smallint |  | Depreciation type * |
| `REVFLAG` | smallint |  | Revaluation flag * |
| `REVDEPFLAG` | smallint |  | Revaluation depreciation flag * |
| `PARTDEP` | smallint |  | Partial depreciation * |
| `CANCELLED` | smallint |  | Canceled * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `INVALUEX` | float |  | Acquisition cost (RC) * |
| `EXPTOTAL` | float |  | Total expense * |
| `ACCUMDEPR` | float |  | Total depreciation * |
| `ACCUMREVAL` | float |  | Total revaluation * |
| `EXPTOTALX` | float |  | Total expense (RC) * |
| `ACCUMDEPRX` | float |  | Accumulated depreciation (reporting currency) * |
| `ACCUMREVALX` | float |  | Revaluation (RC) * |
| `DEPRTYPE2` | smallint |  | Alternative depreciation type * |
| `DEPRRATE2` | float |  | Alternative depreciation rate * |
| `DEPRDUR2` | smallint |  | Alternative depreciation duration * |
| `REVALFLAG2` | smallint |  | Alternative revaluation flag * |
| `REVDEPRFLAG2` | smallint |  | Alternative revaluation depreciation flag * |
| `BEGREVAL` | float |  | Registered fixed asset revaluation * |
| `BEGDEPR` | float |  | Registered fixed asset depreciation * |
| `BEGREVDEPR` | float |  | Registered fixed asset revaluation depreciation * |
| `BEGREVALX` | float |  | Registered fixed asset revaluation (RC) * |
| `BEGDEPRX` | float |  | Registered fixed asset depreciation (RC) * |
| `BEGREVDEPRX` | float |  | Registered fixed asset revaluation depreciation (RC) * |
| `OPVALS_BEGREVAL` | float |  | Registered fixed asset revaluation (at opening) * |
| `OPVALS_BEGDEPR` | float |  | Registered fixed asset depreciation (at opening) * |
| `OPVALS_BEGREVDEPR` | float |  | Registered fixed asset revaluation depreciation (at opening) * |
| `OPVALSX_BEGREVAL` | float |  | Registered fixed asset revaluation (at opening, RC) * |
| `OPVALSX_BEGDEPR` | float |  | Registered fixed asset depreciation (at opening, RC) * |
| `OPVALSX_BEGREVDEPR` | float |  | Registered fixed asset revaluation depreciation (at opening, RC) * |
| `DATEOFDEPR2` | int |  | Depreciation start 2 * |
| `PARTDEP2` | smallint |  | Partial depreciation 2 * |
| `DEPRTYPE3` | smallint |  | Inflation accounting depreciation type * |
| `DEPRRATE3` | float |  | Inflation accounting depreciation rate * |
| `DEPRDUR3` | smallint |  | Inflation accounting depreciation duration * |
| `PARTDEP3` | smallint |  | Inflation accounting partial depreciation * |
| `DATEOFDEPR3` | int |  | Inflation accounting depreciation date * |
| `OPVALSINF_BEGREVAL` | float |  | Inflation accounting depreciation increase * |
| `OPVALSINF_BEGDEPR` | float |  | Inflation accounting fixed asset depreciation (carry-forward) * |
| `OPVALSINF_BEGREVDEPR` | float |  | Inflation accounting fixed asset revaluation depreciation (carry-forward) * |
| `OPVALSINFX_BEGREVAL` | float |  | Inflation accounting fixed asset revaluation (carry-forward, RC) * |
| `OPVALSINFX_BEGDEPR` | float |  | Inflation accounting fixed asset depreciation (carry-forward, RC) * |
| `OPVALSINFX_BEGREVDEPR` | float |  | Inflation accounting fixed asset revaluation depreciation (carry-forward, RC) * |
| `DIFFPRICE` | float |  | Price difference * |
| `DIFFREPPRICE` | float |  | Price difference (RC) * |
| `INFIDX` | float |  | Inflation index * |
| `INVDISCINCL` | smallint |  | Investment allowance rate * |
| `INVDISCRATE` | float |  | Investment allowance rate * |
| `ANNUALDISTVAL` | smallint |  | Cost spread over years will be used * |
| `INFLBASEDVALUE` | float |  | Inflation adjustment base amount * |
| `REGDEFINITION` | varchar | 51 | Fixed asset record description * |
| `DEPRTYPE4` | smallint |  | Inflation accounting depreciation type * |
| `DEPRRATE4` | float |  | Inflation accounting depreciation rate * |
| `DEPRDUR4` | smallint |  | Inflation accounting depreciation duration * |
| `PARTDEP4` | smallint |  | Inflation accounting partial depreciation * |
| `DATEOFDEPR4` | int |  | Inflation accounting depreciation date * |
| `OPVALSINF2_BEGREVAL` | float |  | Inflation accounting depreciation increase * |
| `OPVALSINF2_BEGDEPR` | float |  | Inflation accounting fixed asset depreciation (carry-forward) * |
| `OPVALSINF2_BEGREVDEPR` | float |  | Inflation accounting fixed asset revaluation depreciation (carry-forward) * |
| `OPVALSINFX2_BEGREVAL` | float |  | Inflation accounting fixed asset revaluation (carry-forward, RC) * |
| `OPVALSINFX2_BEGDEPR` | float |  | Inflation accounting fixed asset depreciation (carry-forward, RC) * |
| `OPVALSINFX2_BEGREVDEPR` | float |  | Inflation accounting fixed asset revaluation depreciation (carry-forward, RC) * |
| `INFIDX2` | float |  | Inflation index 2 * |
| `ANNUALDISTVAL2` | smallint |  | Cost spread over years will be used * |
| `INFLBASEDVALUE2` | float |  | Inflation adjustment base amount * |
| `DATEACTIVE` | int |  | Capitalization date * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CRDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `FICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) |  |

## LG_XXX_FAYEAR

Annual depreciation and revaluation data of fixed assets ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Fixed asset annual record reference * |
| `TABLETY` | smallint |  | Table type (0: Local, 1: Foreign currency) * |
| `FREGREF` | int |  | Fixed asset record reference * |
| `YEAR_` | smallint |  | Year * |
| `DRATE` | float |  | Depreciation rate * |
| `REVRATE` | float |  | Revaluation rate * |
| `DTYPE` | smallint |  | Depreciation type (1: Normal, 2: Declining balance) * |
| `QUANOUT` | float |  | Deducted quantity * |
| `LOCFIGS_COSTOP` | float |  | Local currency start no. * |
| `LOCFIGS_EXPUSUAL` | float |  | Expenses subject to revaluation (for local currency) * |
| `LOCFIGS_EXPOUTREV` | float |  | Expenses excluded from revaluation (for local currency) * |
| `LOCFIGS_CUMEXPOR` | float |  | Expenses excluded from revaluation (for local currency) * |
| `LOCFIGS_AMOUNTOUT` | float |  | Deducted value (for local currency) * |
| `LOCFIGS_AMOUNTOUTR` | float |  | Deducted amount excluded from revaluation (for local currency) * |
| `LOCFIGS_BOOKVALOP` | float |  | Fixed asset value before revaluation (for local currency) * |
| `LOCFIGS_ACCDEPROP` | float |  | Accumulated depreciation before revaluation (for local currency) * |
| `LOCFIGS_ACCDPOUT` | float |  | Amount to be deducted from accumulated depreciation (for local currency) * |
| `LOCFIGS_BOOKVALRV` | float |  | Fixed asset value after revaluation (for local currency) * |
| `LOCFIGS_ACCDEPRRV` | float |  | Accumulated depreciation after revaluation (for local currency) * |
| `LOCFIGS_DEPRANN` | float |  | Annual depreciation amount (local currency) * |
| `LOCFIGS_ACCDEPREOY` | float |  | Year-end accumulated depreciation (for local currency) * |
| `LOCFIGS_ACCDEPRCST` | float |  | Accumulated depreciation for costing (for local currency) * |
| `CURFIGS_COSTOP` | float |  | Reporting currency start no. * |
| `CURFIGS_EXPUSUAL` | float |  | Expenses subject to revaluation (for RC) * |
| `CURFIGS_EXPOUTREV` | float |  | Expenses excluded from revaluation (for RC) * |
| `CURFIGS_CUMEXPOR` | float |  | Expenses excluded from revaluation (for reporting currency) * |
| `CURFIGS_AMOUNTOUT` | float |  | Deducted value (for RC) * |
| `CURFIGS_AMOUNTOUTR` | float |  | Deducted amount excluded from revaluation (for RC) * |
| `CURFIGS_BOOKVALOP` | float |  | Fixed asset value before revaluation (for RC) * |
| `CURFIGS_ACCDEPROP` | float |  | Accumulated depreciation before revaluation (for reporting currency) * |
| `CURFIGS_ACCDPOUT` | float |  | Amount to be deducted from accumulated depreciation (for reporting currency) * |
| `CURFIGS_BOOKVALRV` | float |  | Fixed asset value after revaluation (for RC) * |
| `CURFIGS_ACCDEPRRV` | float |  | Accumulated depreciation after revaluation (for reporting currency) * |
| `CURFIGS_DEPRANN` | float |  | Annual depreciation amount (RC) * |
| `CURFIGS_ACCDEPREOY` | float |  | Year-end accumulated depreciation (for RC) * |
| `CURFIGS_ACCDEPRCST` | float |  | Accumulated depreciation for costing (for reporting currency) * |
| `VATPOSTED` | float |  | VAT posted to G/L * |
| `DACCFLAG` | smallint |  | Depreciation G/L flag * |
| `RACCFLAG` | smallint |  | Revaluation G/L posting flag * |
| `VACCFLAG` | smallint |  | VAT G/L posting flag * |
| `CALCMON` | smallint |  | Calculated period end * |
| `ACCFICHEREF` | int |  | G/L slip reference * |
| `LOCFIGS2_PERDREVAL` | float |  | Periodic asset revaluation * |
| `LOCFIGS2_PERDACCDEPRRV` | float |  | Periodic accumulated depreciation revaluation * |
| `LOCFIGS2_PERDDEPR` | float |  | Periodic depreciation * |
| `CURFIGS2_PERDREVAL` | float |  | Periodic asset revaluation (RC) * |
| `CURFIGS2_PERDACCDEPRRV` | float |  | Periodic accumulated depreciation revaluation (RC) * |
| `CURFIGS2_PERDDEPR` | float |  | Periodic depreciation (RC) * |
| `INFIDX` | float |  | Inflation index * |
| `CLOSED` | smallint |  | Depreciation table closing * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |

## LG_XXX_FAYEARSTOP

Periods in which depreciation is suspended *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FAREGREF` | int |  | Fixed asset record reference * |
| `STARTDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `EXPLANATION` | varchar |  | Description * |
| `STOPFORACC` | smallint |  | Suspend for accounting * |
| `STOPFORTAX` | smallint |  | Suspend for tax * |
| `LINENO_` | smallint |  | Line number * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |

## LG_XXX_FATRANS

Fixed asset custody transactions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PERREF` | int |  | Employee reference * |
| `EMPGRPREF` | int |  | Employee group reference * |
| `FAREF` | int |  | Fixed asset reference * |
| `TRCODE` | smallint |  | Transaction type * |
| `FICHENO` | varchar |  | Slip number * |
| `DOCODE` | varchar |  | Document number * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `BRANCH` | smallint |  | Division * |
| `FACTORY` | smallint |  | Factory * |
| `DEPARTMENT` | smallint |  | Department * |
| `WAREHOUSE` | smallint |  | Warehouse * |
| `FADEPARTMENT` | varchar |  | Department of the fixed asset * |
| `AMOUNT` | float |  | Quantity/amount * |
| `DATE_` | datetime |  | Date * |
| `LASTTRANDATE` | datetime |  | Last transaction date * |
| `HAVEDATE` | datetime |  | Date received * |
| `PLNDUEDATE` | datetime |  | Planned due date * |
| `DUEDATE` | datetime |  | Due date * |
| `FASTATUS` | smallint |  | Fixed asset status * |
| `EXP` | varchar |  | Description * |
| `ISEMPGRP` | smallint |  | Is an employee group * |
| `FATRANSREF` | int |  | Fixed asset transaction reference * |
| `OLDAMNT` | float |  | Previous quantity * |
| `GROUPNR` | int |  | Group number * |
| `LINENR` | smallint |  | Line number * |
| `PROJECTREF` | int |  | Project reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](26-bordro.md#lh_xxx_person) | * |
| `FAREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |

## LG_XXX_FAEXPENSE

Expenses linked to a fixed asset *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FAREGISTREF` | int |  | Fixed asset record reference * |
| `FAEXPITEMREF` | int |  | Expense item reference * |
| `FAEXSTFCREF` | int |  | Material slip reference of the expense * |
| `FAEXSTLINEREF` | int |  | Material transaction reference of the expense * |
| `FAEXPTYP` | smallint |  | Expense type * |
| `FAEXPBINDDATE` | datetime |  | Date the expense was linked * |
| `FAEXPFAREGREF` | int |  | Reference of the fixed asset the expense is linked to * |
| `DEVIR` | smallint |  | Carry-forward * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_FAREGNEWVALUE

Fixed asset new value records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FAREGREF` | int |  | Fixed asset record reference * |
| `DATE_` | datetime |  | Date * |
| `NEWVALUE` | float |  | New value * |
| `LINENO_` | smallint |  | Line number * |
| `ACCFLG` | smallint |  | Posted to G/L flag * |
| `ACCFICHEREF` | int |  | G/L slip reference * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `NEWREPORTNET` | float |  | New value (RC) * |
| `DEPTABTYP` | smallint |  | Depreciation table type * |
| `LINEEXP` | varchar |  | Line description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |

## L_FAREGEXPC

Fixed asset expense codes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `RCODE` | varchar |  | Code * |
| `RDEF` | varchar |  | Description * |

## L_FAREGTYPES

Fixed asset types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `RCODE` | varchar |  | Code * |
| `RDEF` | varchar |  | Description * |
