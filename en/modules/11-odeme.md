# Payments and Collections

[← Home](../README.md) · [Türkçe](../../moduller/11-odeme.md) · 8 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_PAYTRANS`](#lg_xxx_xx_paytrans) | Payment/collection transactions and debt closing information |
| [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) | Payment plans |
| [`LG_XXX_PAYLINES`](#lg_xxx_paylines) | Payment plan lines |
| [`LG_XXX_REPAYPLANS`](#lg_xxx_repayplans) | Bank repayment plans * |
| [`LG_XXX_REPAYPLANSLN`](#lg_xxx_repayplansln) | Bank repayment plan lines * |
| [`LG_XXX_XX_EXCDIFFTRANS`](#lg_xxx_xx_excdifftrans) | Exchange difference transactions * |
| [`LG_XXX_DISCPAYLINES`](#lg_xxx_discpaylines) | Payment plan discount lines * |
| [`LG_XXX_XX_DISCPAYTRANS`](#lg_xxx_xx_discpaytrans) | Discounted payment transactions * |

## LG_XXX_XX_PAYTRANS

Payment/collection transactions and debt closing information

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Customer/vendor account card reference |
| `DATE_` | datetime |  | Date |
| `MODULENR` | smallint |  | Card module number (4: Invoice, 5: Customer/vendor account, 6: Check/note, 7: Bank, 10: Cash desk transaction, 61-62: Check/note - customer/vendor account transaction) |
| `SIGN` | smallint |  | Debit/credit sign |
| `FICHEREF` | int |  | Slip reference |
| `FICHELINEREF` | int |  | Slip line reference |
| `TRCODE` | smallint |  | Specified slip type |
| `TOTAL` | float |  | Total |
| `PAID` | float |  | Amount paid |
| `EARLYINTRATE` | float |  | Early payment interest * |
| `LATELYINTRATE` | float |  | Late payment interest * |
| `CROSSREF` | int |  | Closed transaction reference |
| `PAIDINCASH` | smallint |  | Paid |
| `CANCELLED` | smallint |  | Canceled |
| `PROCDATE` | datetime |  | Transaction date |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `REPORTRATE` | float |  | RC exchange rate * |
| `MODIFIED` | smallint |  | Modified (yes / no) * |
| `REMINDLEV` | smallint |  | Reminder level * |
| `REMINDSENT` | smallint |  | Reminder sent (yes/no) * |
| `CROSSCURR` | smallint |  | Closed transaction currency type * |
| `CROSSTOTAL` | float |  | Closed transaction total * |
| `DISCFLAG` | smallint |  | Discount line (yes / no) * |
| `WFSTATUS` | int |  | Not in use * |
| `CLOSINGRATE` | float |  | Debt tracking exchange rate * |
| `DISCDUEDATE` | datetime |  | Not in use * |
| `OPSTAT` | smallint |  | Transaction status * |
| `INFIDX` | float |  | Inflation index * |
| `PAYNO` | smallint |  | Payment no. * |
| `DELAYTOTAL` | float |  | Overdue amount * |
| `LASTSENDREMLEV` | int |  | Sending level * |
| `POINTTRANS` | smallint |  | Points transaction * |
| `BANKPAYDATE` | datetime |  | Repayment date (bank) * |
| `POSCOMSN` | float |  | POS service commission * |
| `POINTCOMSN` | float |  | Points commission * |
| `BANKACCREF` | int |  | Bank account reference |
| `PAYMENTTYPE` | smallint |  | Payment type (0: No action; 1: Cash; 2: Check; 3: Promissory note; 4: Credit card; 5: Store card) * |
| `CASHACCREF` | int |  | Cash desk reference * |
| `TRNET` | float |  | Net amount in transaction currency * |
| `REPAYPLANREF` | int |  | Repayment plan reference * |
| `DUEDIFFCOMSN` | float |  | Late charge * |
| `CALCTYPE` | smallint |  | Amount calculation * |
| `NETTOTAL` | float |  | Net total * |
| `REPYPLNAPPLIED` | smallint |  | Apply the repayment plan? * |
| `PAYTRCURR` | smallint |  | Offset transaction payment currency * |
| `PAYTRRATE` | float |  | Offset transaction payment exchange rate * |
| `PAYTRNET` | float |  | Offset transaction payment amount * |
| `BNTRCREATED` | smallint |  | Has the credit card wizard processed the open credit card amount? * |
| `BNFCHREF` | int |  | Bank slip reference * |
| `BNFLNREF` | int |  | Bank transaction reference * |
| `INSTALTYPE` | smallint |  | Installment type (1: Installment payment; 2: Collection) * |
| `INSTALREF` | int |  | Installment reference * |
| `MAININSTALREF` | int |  | Installment reference * |
| `APPROVENUM` | - |  | POS approval number † |
| `DEVIRPROCDATE` | datetime |  | Date of the carry-forward transaction † |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `FICHEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) |  |
| `FICHEREF` | [`LG_XXX_XX_CLFLINE`](03-cari.md#lg_xxx_xx_clfline) | MODULENR=4 and TRCODE=INVOICE.TRCODE |
| `FICHEREF` | [`LG_XXX_XX_CSROLL`](08-cek-ve-senet.md#lg_xxx_xx_csroll) | MODULENR=5 AND TRCODE=CLFLINE.TRCODE |
| `FICHEREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | MODULENR=6 AND TRCODE=CSROLL.TRCODE |
| `FICHEREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | MODULENR=7 |
| `FICHELINEREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | MODULENR=10 |
| `CROSSREF` | [`LG_XXX_XX_PAYTRANS`](#lg_xxx_xx_paytrans) | MODULENR=6 |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) |  |
| `CASHACCREF` | [`LG_XXX_KSCARD`](09-kasa.md#lg_xxx_kscard) |  |
| `REPAYPLANREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |
| `BNFCHREF` | [`LG_XXX_XX_BNFICHE`](10-banka.md#lg_xxx_xx_bnfiche) |  |
| `BNFLNREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) |  |
| `INSTALREF` | [`LG_XXX_XX_INSTALCARD`](04-fatura.md#lg_xxx_xx_instalcard) |  |
| `MAININSTALREF` | [`LG_XXX_XX_INSTALCARD`](04-fatura.md#lg_xxx_xx_instalcard) |  |

## LG_XXX_PAYPLANS

Payment plans

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 17 | Payment plan code |
| `DEFINITION_` | varchar | 51 | Payment plan description |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `EARLYINTEREST` | float |  | Early payment interest * |
| `LATEINTEREST` | float |  | Late payment * |
| `COUNTER` | int |  | Number of times printed * |
| `WRKDAYS` | smallint |  | Working days * |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use * |
| `WFSTATUS` | int |  | Not in use * |
| `PPGROUPCODE` | varchar | 11 | Payment plan group code * |
| `PPGROUPREF` | int |  | Payment plan group reference * |
| `BANKACCREF` | int |  | Bank account reference * |
| `DEFINITION2` | varchar | 51 | Description 2 * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PPGROUPREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) |  |

## LG_XXX_PAYLINES

Payment plan lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PAYPLANREF` | int |  | Payment plan reference |
| `LINENO_` | smallint |  | Line number |
| `AFTERDAYS` | smallint |  | Value to be added to the date * |
| `FORMULA` | varchar | 31 | Formula * |
| `CONDITION` | varchar | 51 | Condition * |
| `DAY_` | varchar | 8 | Day |
| `MOUNTH` | varchar | 6 | Month |
| `YEAR_` | varchar | 6 | Year |
| `RNDVALUE` | int |  | Rounding base * |
| `ABSDATE` | datetime |  | Date * |
| `DATETYPE` | smallint |  | Date type * |
| `DISCRATE` | float |  | Discount rate * |
| `PAYMENTTYPE` | smallint |  | Payment type * |
| `BANKACCREF` | int |  | Bank account reference * |
| `REPAYDEFREF` | int |  | Repayment plan reference * |
| `TRCURR` | smallint |  | TC type * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) |  |
| `REPAYDEFREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |

## LG_XXX_REPAYPLANS

Bank repayment plans *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 17 | Repayment plan code * |
| `DEFINITION_` | varchar | 51 | Repayment plan description * |
| `BANKACCREF` | int |  | Bank account reference * |
| `BEGDATE` | datetime |  | Repayment plan start date * |
| `ENDDATE` | datetime |  | Repayment plan end date * |
| `SPECODE` | varchar | 11 | Repayment plan special code * |
| `CYPHCODE` | varchar | 11 | Repayment plan authorization code * |
| `WRKDAYS` | smallint |  | Working days * |
| `ACTIVE` | smallint |  | Usage status * |
| `WFSTATUS` | int |  | Not in use * |
| `EARLYINTEREST` | float |  | Early payment interest * |
| `LATEINTEREST` | float |  | Late payment interest * |
| `DEFAULTFLG` | smallint |  | Default * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_REPAYPLANSLN

Bank repayment plan lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `REPAYPLANREF` | int |  | Repayment plan reference * |
| `LINENO_` | smallint |  | Repayment plan line number * |
| `FORMULA` | varchar | 31 | Repayment plan formula * |
| `CONDITION` | varchar | 51 | Repayment plan condition * |
| `DAY` | varchar | 8 | Repayment plan day * |
| `MONTH` | varchar | 6 | Repayment plan month * |
| `YEAR` | varchar | 6 | Repayment plan year * |
| `RNDVALUE` | float |  | Repayment plan rounding base * |
| `DISCRATE` | float |  | Repayment plan discount rate * |
| `POSCOMSN` | float |  | Repayment plan service commission * |
| `POINTCOMSN` | float |  | Repayment plan points commission * |
| `DUEDIFFCOMSN` | float |  | Repayment plan late charge * |
| `CALCTYPE` | smallint |  | Amount calculation * |
| `REPAYDAY` | varchar | 8 | Repayment day * |
| `REPAYMONTH` | varchar | 6 | Repayment month * |
| `FORMULA1` | varchar |  | Formula 1 * |
| `FORMULA2` | varchar |  | Formula 2 * |
| `FORMULA3` | varchar |  | Formula 3 * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REPAYPLANREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) | * |

## LG_XXX_XX_EXCDIFFTRANS

Exchange difference transactions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHEREF` | int |  | Slip reference * |
| `MODNR` | smallint |  | Module number * |
| `TRCODE` | smallint |  | Transaction type * |
| `CLOSEDMODNR` | smallint |  | Closed module number * |
| `CLOSEDTRCODE` | smallint |  | Closed transaction type * |
| `CLOSEDSOURCEFREF` | int |  | Closed source slip reference * |
| `CLOSINGMODNR` | smallint |  | Closing module number * |
| `CLOSINGTRCODE` | smallint |  | Closing transaction type * |
| `CLOSINGSOURCEFREF` | int |  | Closing source slip reference * |
| `DEBIT` | float |  | Debit * |
| `CREDIT` | float |  | Credit * |
| `CCURRENCY` | smallint |  | Foreign currency * |

## LG_XXX_DISCPAYLINES

Payment plan discount lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PAYPLANREF` | int |  | Payment plan logical reference |
| `PAYLINEREF` | int |  | Payment line logical reference |
| `DAY_` | varchar | 8 | Day |
| `DISCRATE` | float |  | Discount rate |
| `WFSTATUS` | int |  | Not in use |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](#lg_xxx_payplans) |  |
| `PAYLINEREF` | [`LG_XXX_PAYLINES`](#lg_xxx_paylines) |  |

## LG_XXX_XX_DISCPAYTRANS

Discounted payment transactions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PAYTRANREF` | int |  | KSLINES LOGICALREF |
| `CARDREF` | int |  | KSCARD LOGICALREF |
| `TRCODE` | smallint |  | Transaction type (11, 12: Customer/vendor account; 21, 22: Bank; 31-39: Invoice; 61-64: Check/note; 71-74: Cash desk) |
| `MODULENR` | smallint |  | Card module number (10: Cash desk) |
| `TSIGN` | smallint |  | Debit/credit sign |
| `FICHEREF` | int |  | Slip reference |
| `FICHELINEREF` | int |  | Slip line reference |
| `DISCRATE` | float |  | Discount rate |
| `DISCDUEDATE` | datetime |  | Validity date |
| `WFSTATUS` | int |  | Not in use |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYTRANREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) |  |
| `CARDREF` | [`LG_XXX_KSCARD`](09-kasa.md#lg_xxx_kscard) |  |
| `FICHEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | MODULENR=4 and TRCODE=INVOICE.TRCODE |
| `FICHEREF` | [`LG_XXX_XX_CLFLINE`](03-cari.md#lg_xxx_xx_clfline) | MODULENR=5 AND TRCODE=CLFLINE.TRCODE |
| `FICHEREF` | [`LG_XXX_XX_CSROLL`](08-cek-ve-senet.md#lg_xxx_xx_csroll) | MODULENR=6 AND TRCODE=CSROLL.TRCODE |
| `FICHEREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | MODULENR=7 |
| `FICHEREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | MODULENR=10 |
| `FICHELINEREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | MODULENR=6 |
