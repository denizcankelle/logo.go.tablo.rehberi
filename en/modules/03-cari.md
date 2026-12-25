# Customer/vendor account

[← Home](../README.md) · [Türkçe](../../moduller/03-cari.md) · 11 tables

| Table | Description |
|---|---|
| [`LG_XXX_CLCARD`](#lg_xxx_clcard) | Customer/vendor account cards |
| [`LG_XXX_XX_CLFICHE`](#lg_xxx_xx_clfiche) | Headers of customer/vendor account slips |
| [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) | Customer/vendor account transactions |
| [`LG_XXX_XX_CLTOTFIL`](#lg_xxx_xx_cltotfil) | Monthly debit/credit totals of customer/vendor accounts (replaced by the LV_XXX_XX_CLTOTFIL view in newer versions; this table is no longer written to) |
| [`LG_XXX_XX_GNTOTCL`](#lg_xxx_xx_gntotcl) | Overall totals of customer/vendor accounts (replaced by the LV_XXX_XX_GNTOTCL view in newer versions; this table is no longer written to) |
| [`LG_XXX_XX_CLRNUMS`](#lg_xxx_xx_clrnums) | Customer/vendor risk information and totals |
| [`LG_XXX_CLINTEL`](#lg_xxx_clintel) | Customer/vendor credit intelligence ‡ |
| [`LG_XXX_SHIPINFO`](#lg_xxx_shipinfo) | Shipping addresses of the customer/vendor account |
| [`LG_XXX_TRGPAR`](#lg_xxx_trgpar) | Customer risk parameters ‡ |
| [`LG_XXX_XX_CLCOLLATRLRISK`](#lg_xxx_xx_clcollatrlrisk) | Collateral risk totals of the customer/vendor account * |
| [`LG_XXX_XX_REMINDHIST`](#lg_xxx_xx_remindhist) | History of reminders sent to customers/vendors * |

## LG_XXX_CLCARD

Customer/vendor account cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | Status (0: In use, 1: Not in use) |
| `CARDTYPE` | smallint |  | Card type (1: Customer, 2: Vendor, 3: Customer and vendor) |
| `CODE` | varchar | 17 | Customer/vendor account code |
| `DEFINITION_` | varchar | 51 | Customer/vendor account title |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Address line 2 |
| `CITY` | varchar | 21 | City name |
| `COUNTRY` | varchar | 21 | Country name ‡ |
| `POSTCODE` | varchar | 11 | Postal code ‡ |
| `TELNRS1` | varchar | 16 | Phone number 1 |
| `TELNRS2` | varchar | 16 | Phone number 2 |
| `FAXNR` | varchar | 16 | Fax number ‡ |
| `TAXNR` | varchar | 16 | Tax number |
| `TAXOFFICE` | varchar | 16 | Tax office |
| `INCHARGE` | varchar | 21 | Contact person |
| `DISCRATE` | float |  | Discount percentage * |
| `EXTENREF` | int |  | File extension reference * |
| `PAYMENTREF` | int |  | Payment plan reference |
| `EMAILADDR` | varchar | 31 | E-mail address |
| `WEBADDR` | varchar | 41 | Website address |
| `WARNMETHOD` | smallint |  | Reminder method * |
| `WARNEMAILADDR` | varchar | 31 | E-mail address (reminder) * |
| `WARNFAXNR` | varchar | 16 | Fax number * |
| `CLANGUAGE` | smallint |  | Language * |
| `VATNR` | varchar | 33 | VAT number * |
| `BLOCKED` | smallint |  | Blocked status. The source says 0: yes, 1: no; this may be reversed, please verify * |
| `BANKBRANCHS1 … BANKBRANCHS7` | varchar | 17 | Bank branch number (7 fields) * |
| `BANKACCOUNTS1 … BANKACCOUNTS7` | varchar | 17 | Bank account number (7 fields) * |
| `DELIVERYMETHOD` | varchar | 13 | Delivery method * |
| `DELIVERYFIRM` | varchar | 13 | Carrier * |
| `CCURRENCY` | smallint |  | Currency type ‡ |
| `TEXTINC` | smallint |  | Has a detailed description (0: No, 1: Yes) * |
| `EDINO` | varchar | 25 | Data transfer no. |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `PAYMENTPROC` | smallint |  | Debt tracking (0: foreign currency (1: mixed)) * |
| `CRATEDIFFPROC` | smallint |  | Unclear * |
| `WFSTATUS` | int |  | Not in use * |
| `PPGROUPCODE` | varchar | 11 | Payment plan group code * |
| `PPGROUPREF` | int |  | Payment plan group reference * |
| `TAXOFFCODE` | varchar | 17 | Tax office code * |
| `TOWNCODE` | varchar | 13 | District code * |
| `TOWN` | varchar | 51 | District name |
| `DISTRICTCODE` | varchar | 13 | Neighborhood code * |
| `DISTRICT` | varchar | 51 | Neighborhood name |
| `CITYCODE` | varchar | 13 | City code * |
| `COUNTRYCODE` | varchar | 13 | Country code * |
| `ORDSENDMETHOD` | smallint |  | Order form sending method * |
| `ORDSENDEMAILADDR` | varchar | 31 | Order form sending (e-mail address) * |
| `ORDSENDFAXNR` | varchar | 16 | Order form sending (fax number) * |
| `DSPSENDMETHOD` | smallint |  | Delivery note form sending method * |
| `DSPSENDEMAILADDR` | varchar | 31 | Delivery note form sending (e-mail address) * |
| `DSPSENDFAXNR` | varchar | 16 | Delivery note form sending (fax number) * |
| `INVSENDMETHOD` | smallint |  | Invoice sending method * |
| `INVSENDEMAILADDR` | varchar | 31 | Invoice sending (e-mail) * |
| `INVSENDFAXNR` | varchar | 16 | Invoice sending (fax) * |
| `SUBSCRIBERSTAT` | smallint |  | Subscriber status * |
| `SUBSCRIBEREXT` | varchar | 17 | Additional subscriber information * |
| `AUTOPAIDBANK` | varchar | 25 | Automatic payment bank code * |
| `PAYMENTTYPE` | smallint |  | Payment type * |
| `LASTSENDREMLEV` | int |  | Reminder level * |
| `EXTACCESSFLAGS` | int |  | 1: Accessible in e-business, 2: Accessible at points of sale * |
| `ORDSENDFORMAT` | smallint |  | Order form sending format * |
| `DSPSENDFORMAT` | smallint |  | Delivery note form sending format * |
| `INVSENDFORMAT` | smallint |  | Invoice sending format * |
| `REMSENDFORMAT` | smallint |  | Reminder form sending format * |
| `STORECREDITCARDNO` | varchar | 17 | Store credit card no. * |
| `CLORDFREQ` | smallint |  | Order frequency (days) * |
| `ORDDAY` | smallint |  | Order days * |
| `LOGOID` | varchar | 25 | Logo ID * |
| `LIDCONFIRMED` | smallint |  | Should the Logo ID be approved? (Yes / No) * |
| `EXPREGNO` | varchar | 25 | Export association plate number * |
| `EXPDOCNO` | varchar | 25 | Export document number * |
| `EXPBUSTYPREF` | int |  | Export port permit * |
| `INVPRINTCNT` | smallint |  | Invoice print count * |
| `PIECEORDINFLICT` | smallint |  | Partial order delivery * |
| `COLLECTINVOICING` | smallint |  | Collective invoicing * |
| `EBUSDATASENDTYPE` | smallint |  | E-business data sending information * |
| `INISTATUSFLAGS` | int |  | Default value for bank slips and sales invoices * |
| `SLSORDERSTATUS` | smallint |  | Sets the status given to order transactions received from the customer/vendor through LDX. * |
| `SLSORDERPRICE` | smallint |  | Sets the status given to order transactions received from the customer/vendor through LDX. * |
| `LTRSENDMETHOD` | smallint |  | Letter sending method * |
| `LTRSENDEMAILADDR` | varchar | 31 | E-mail address * |
| `LTRSENDFAXNR` | varchar | 16 | Fax number * |
| `LTRSENDFORMAT` | smallint |  | Letter sending format * |
| `IMAGEINC` | smallint |  | Image * |
| `CELLPHONE` | varchar |  | Mobile phone no. |
| `SAMEITEMCODEUSE` | smallint |  | The same material codes will be used * |
| `STATECODE` | varchar | 13 | State code * |
| `STATENAME` | varchar | 41 | State name * |
| `WFLOWCRDREF` | int |  | Workflow card reference * |
| `SPECODE2` | varchar |  | Special code 2 |
| `SPECODE3` | varchar |  | Special code 3 |
| `SPECODE4` | varchar |  | Special code 4 |
| `SPECODE5` | varchar |  | Special code 5 |
| `NAME` | varchar |  | First name (sole proprietorship) ‡ |
| `SURNAME` | varchar |  | Last name (sole proprietorship) ‡ |
| `TCKNO` | varchar |  | Turkish national ID number |
| `ISPERSCOMP` | smallint |  | Sole proprietorship (0: No, 1: Yes; if yes, TCKNO is used instead of the tax number) * |
| `ACCEPTEINV` | smallint |  | Registered e-invoice (e-Fatura) user (0: No, 1: Yes) * |
| `EMAILADDR2` | varchar |  | E-mail address 2 * |
| `EMAILADDR3` | varchar |  | E-mail address 3 * |
| `LONGITUDE` | varchar |  | Longitude * |
| `LATITUTE` | varchar |  | Latitude (the field name is spelled this way in the database too) * |
| `TELCODES1` | varchar |  | Area code of phone number 1 |
| `DBSLIMIT1 … DBSLIMIT7` | - |  | Bank DBS (direct debit system) limits † |
| `DBSTOTAL1 … DBSTOTAL7` | - |  | Bank DBS (direct debit system) totals † |
| `FAXCODE` | varchar |  | Fax area code ‡ |
| `DEFINITION2` | varchar | 51 | Customer/vendor account title 2 ‡ |
| `BANKNAMES1 … BANKNAMES2` | - |  | Bank names ‡ |
| `BANKIBANS1 … BANKIBANS2` | - |  | Bank IBANs ‡ |
| `BANKBICS1 … BANKBICS2` | - |  | Bank BIC (SWIFT) codes ‡ |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `PPGROUPREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](20-is-akisi.md#lg_xxx_wftask) |  |

## LG_XXX_XX_CLFICHE

Headers of customer/vendor account slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar | 17 | Slip number |
| `DATE_` | datetime |  | Date |
| `DOCODE` | varchar | 33 | Document number * |
| `TRCODE` | smallint |  | Transaction type (1: Cash collection, 2: Debt payment, 3: Debit memo, 4: Credit memo, 5: Transfer slip, 6: Exchange difference slip, 12: Special slip, 14: Opening slip, 41: Late charge invoice issued, 42: Late charge invoice received) |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `BRANCH` | smallint |  | Division |
| `GENEXP1` | varchar | 51 | Description |
| `GENEXP2` | varchar | 51 | Description |
| `GENEXP3` | varchar | 51 | Description |
| `GENEXP4` | varchar | 51 | Description |
| `REPDEBIT` | float |  | Debit (RC) |
| `REPCREDIT` | float |  | Credit (RC) |
| `ACCOUNTED` | smallint |  | Posted to the ledger? |
| `INVOREF` | int |  | Customer/vendor account transaction reference * |
| `CASHACCREF` | int |  | Cash desk G/L account reference * |
| `CASHCENREF` | int |  | Cash desk cost center reference * |
| `PRINTCNT` | smallint |  | Number of times printed |
| `CANCELLED` | smallint |  | Canceled (0: No, 1: Yes) |
| `CANCELLEDACC` | smallint |  | G/L posting canceled (0: No, 1: Yes) |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `GENEXCTYP` | smallint |  | Currency type (general) |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `WFSTATUS` | int |  | Not in use |
| `CLCARDREF` | int |  | Customer card reference * |
| `BANKACCREF` | int |  | Bank account reference * |
| `BNACCREF` | int |  | G/L account reference * |
| `BNCENTERREF` | int |  | Cost center reference * |
| `TRADINGGRP` | varchar | 17 | Trading group * |
| `POSCOMMACCREF` | int |  | G/L account reference * |
| `POSCOMMCENREF` | int |  | Cost center reference * |
| `POINTCOMMACCREF` | int |  | G/L account reference * |
| `POINTCOMMCENREF` | int |  | Cost center reference * |
| `PROJECTREF` | int |  | Project reference |
| `SPECODE` | varchar | 11 | Special code |
| `DEPARMENT` | smallint |  | Department (the field name is spelled this way in the database) |
| `MODULENR` | smallint |  | Module number |
| `SOURCEFREF` | int |  | Source slip reference |
| `SIGN` | - |  | Debit/credit sign (0: Debit, 1: Credit) † |
| `DEBITTOT` | float |  | Debit total |
| `CREDITTOT` | float |  | Credit total |
| `GENEXP5` | varchar | 51 | General description 5 |
| `GENEXP6` | varchar | 51 | General description 6 |
| `CRCARDWZD` | smallint |  | Created with the credit card wizard † |
| `BNACCOUNTREF` | int |  | Bank account reference † |
| `TRANGRPNO` | varchar | 10 | Transaction group number † |
| `COLLATROLLREF` | int |  | Collateral slip reference † |
| `COLLATTRNREF` | int |  | Collateral transaction reference † |
| `BNCRREF` | int |  | Bank loan reference † |
| `ORGLOGOID` | varchar | 25 | Logo ID the record came from † |
| `REFLECTED` | - |  | Reflected flag † |
| `REFLACCFICHEREF` | - |  | Reflection G/L slip reference † |
| `CANCELLEDREFLACC` | - |  | Reflection G/L slip canceled † |
| `APPROVE` | smallint |  | Lock/approval status † |
| `APPROVEDATE` | datetime |  | Lock/approval date † |
| `COLLATCARDREF` | int |  | Collateral card reference † |
| `SALESMANREF` | int |  | Salesperson reference |
| `GUID` | varchar | 37 | Unique record identifier (GUID) † |
| `CRCARDWZDPER` | - |  | Period information of the credit card wizard † |
| `LEASINGREF` | int |  | Leasing record reference † |
| `OFFERREF` | int |  | Quotation reference † |
| `CRCARDFCREF` | - |  | Credit card slip reference † |
| `FROMCREDITCLOSE` | smallint |  | Created from loan closing † |
| `FROMCURDIFFPROC` | - |  | Created by the exchange rate difference process † |
| `PRINTDATE` | datetime |  | Print date † |
| `FTIME` | int |  | Slip time (encoded number) † |
| `FROMCRSTRUCT` | - |  | Created by credit restructuring † |
| `STATUS` | smallint |  | Slip status † |
| `PARTIALCSPAYREF` | int |  | Partial check/note payment reference † |
| `EXIMVAT` | smallint |  | Foreign trade VAT flag † |
| `GIBACCFICHEREF` | int |  | GIB (Revenue Administration) Defter Beyan slip reference † |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDDATE, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOREF` | [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) |  |
| `CASHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CASHCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `BNACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `POSCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `POINTCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `COLLATROLLREF` | [`LG_XXX_XX_COLLATRLROLL`](12-teminat.md#lg_xxx_xx_collatrlroll) | * |
| `COLLATTRNREF` | [`LG_XXX_XX_COLLATRLTRAN`](12-teminat.md#lg_xxx_xx_collatrltran) | * |
| `BNCRREF` | [`LG_XXX_BNCREDITCARD`](10-banka.md#lg_xxx_bncreditcard) | * |
| `REFLACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `COLLATCARDREF` | [`LG_XXX_XX_COLLATRLCARD`](12-teminat.md#lg_xxx_xx_collatrlcard) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |

## LG_XXX_XX_CLFLINE

Customer/vendor account transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `CLACCREF` | int |  | G/L account reference of the customer/vendor account |
| `CLCENTERREF` | int |  | Cost center reference of the customer/vendor account |
| `CASHCENTERREF` | int |  | Cash desk cost center reference |
| `CASHACCOUNTREF` | int |  | Cash desk G/L account reference |
| `VIRMANREF` | int |  | Transfer line reference |
| `SOURCEFREF` | int |  | Slip reference in the specified module |
| `DATE_` | datetime |  | Date |
| `DEPARTMENT` | smallint |  | Department |
| `BRANCH` | smallint |  | Division |
| `MODULENR` | smallint |  | Module number (4: Invoice, 5: Customer/vendor account, 6: Checks/notes, 7: Bank, 10: Cash desk) |
| `TRCODE` | smallint |  | Transaction type (01: Cash collection, 02: Cash payment, 03: Debit memo, 04: Credit memo, 05: Transfer, 06: Exchange difference, 12: Special transaction, 20: Incoming bank transfers, 21: Outgoing bank transfers, 31: Purchase invoice, 32: Retail sales return invoice, 33: Wholesale return invoice, 34: Service invoice received, 35: Proforma invoice received, 36: Purchase return invoice, 37: Retail sales invoice, 38: Wholesale invoice, 39: Service invoice issued, 40: Proforma invoice issued, 41: Late charge invoice issued, 42: Late charge invoice received, 43: Price difference invoice received, 44: Price difference invoice issued, 56: Farmer receipt, 61: Check receipt, 62: Promissory note receipt, 63: Check issue to customer/vendor, 64: Promissory note issue to customer/vendor) |
| `LINENR` | smallint |  | Transaction type: transfer |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `TRANNO` | varchar | 17 | Transaction number |
| `DOCODE` | varchar | 33 | Document number |
| `LINEEXP` | varchar | 251 | Transaction description |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `SIGN` | smallint |  | Debit/credit sign (0: Debit, 1: Credit) |
| `AMOUNT` | float |  | Amount |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `TRNET` | float |  | Transaction currency amount |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `EXTENREF` | int |  | File extension reference |
| `PAYDEFREF` | int |  | Payment plan reference |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `PRINTCNT` | smallint |  | Number of times printed |
| `CANCELLED` | smallint |  | Canceled |
| `TRGFLAG` | smallint |  | Trigger flag (0: Trigger is used; 1: Trigger is not used) |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `ONLYONEPAYLINE` | smallint |  | Single-line payment plan |
| `DISCFLAG` | smallint |  | Discount line flag |
| `DISCRATE` | float |  | Discount rate |
| `VATRATE` | float |  | VAT rate |
| `CASHAMOUNT` | float |  | Cash (discounted) |
| `DISCACCREF` | int |  | Discount G/L account reference |
| `DISCCENREF` | int |  | Discount cost center reference |
| `VATRACCREF` | int |  | VAT G/L account reference |
| `VATRCENREF` | int |  | VAT cost center reference |
| `PAYMENTREF` | int |  | Payment plan reference |
| `VATAMOUNT` | float |  | VAT amount |
| `INFIDX` | float |  | Inflation index |
| `POSCOMMACCREF` | int |  | G/L account reference |
| `POSCOMMCENREF` | int |  | Cost center reference |
| `POINTCOMMACCREF` | int |  | G/L account reference |
| `POINTCOMMCENREF` | int |  | Cost center reference |
| `CHEQINFO` | varchar | 121 | Check information |
| `CREDITCNO` | varchar | 25 | Description 2 |
| `CLPRJREF` | int |  | Project reference |
| `STATUS` | smallint |  | Slip status † |
| `EXIMFILEREF` | int |  | Foreign trade operation slip (INVEXIMINFO) reference † |
| `EXIMPROCNR` | smallint |  | Foreign trade transaction number † |
| `MONTH_` | smallint |  | Month |
| `YEAR_` | smallint |  | Year |
| `FUNDSHARERAT` | float |  | Fund share rate † |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk (0: Does not affect, 1: Affects) † |
| `GRPFIRMTRANS` | smallint |  | Group company transaction † |
| `REFLVATACCREF` | int |  | Reflected VAT G/L account reference † |
| `REFLVATOTHACCREF` | int |  | Reflected VAT offset G/L account reference † |
| `AFFECTRISK` | smallint |  | Affects risk † |
| `BATCHNR` | int |  | POS batch number (numeric) † |
| `APPROVENR` | int |  | POS approval number (numeric) † |
| `BATCHNUM` | varchar | 17 | POS batch number † |
| `APPROVENUM` | varchar | 17 | POS approval number † |
| `EUVATSTATUS` | int |  | EU VAT status † |
| `ORGLOGOID` | varchar | 25 | Logo ID the record came from † |
| `EXIMTYPE` | smallint |  | Foreign trade type † |
| `EIDISTFLNNR` | smallint |  | Distribution file line number † |
| `EISRVDSTTYP` | smallint |  | Service distribution type † |
| `EXIMDISTTYP` | smallint |  | Foreign trade distribution type † |
| `SALESMANREF` | int |  | Salesperson reference |
| `BANKACCREF` | int |  | Bank account reference |
| `BNACCREF` | int |  | Bank G/L account reference † |
| `BNCENTERREF` | int |  | Bank cost center reference † |
| `DEVIRPROCDATE` | datetime |  | Transaction date of the carried-forward record † |
| `DOCDATE` | datetime |  | Document date † |
| `INSTALREF` | int |  | Installment reference † |
| `DEVIR` | smallint |  | Carry-forward record flag † |
| `DEVIRMODULENR` | int |  | Module number of the carried-forward record † |
| `FTIME` | int |  | Slip time (encoded number) † |
| `OFFERREF` | int |  | Quotation reference † |
| `RETCCFCREF` | int |  | Reference of the returned credit card slip † |
| `EMFLINEREF` | int |  | G/L line reference † |
| `FROMEXCHDIFF` | smallint |  | Created by an exchange rate difference † |
| `CANDEDUCT` | smallint |  | Subject to VAT withholding † |
| `DEDUCTIONPART1` | smallint |  | Numerator of the VAT withholding rate † |
| `DEDUCTIONPART2` | smallint |  | Denominator of the VAT withholding rate † |
| `UNDERDEDUCTLIMIT` | smallint |  | Below the VAT withholding limit † |
| `VATDEDUCTRATE` | float |  | VAT withholding rate † |
| `VATDEDUCTACCREF` | int |  | VAT withholding G/L account reference † |
| `VATDEDUCTOTHACCREF` | int |  | VAT withholding offset G/L account reference † |
| `VATDEDUCTCENREF` | int |  | VAT withholding cost center reference † |
| `VATDEDUCTOTHCENREF` | int |  | VAT withholding offset cost center reference † |
| `CANTCREDEDUCT` | smallint |  | VAT withholding cannot be applied † |
| `GUID` | varchar | 37 | Unique record identifier (GUID) † |
| `PAIDINCASH` | smallint |  | Paid in cash † |
| `BRUTAMOUNT` | float |  | Gross amount † |
| `NETAMOUNT` | float |  | Net amount † |
| `BRUTAMOUNTTR` | float |  | Gross amount (transaction currency) † |
| `NETAMOUNTTR` | float |  | Net amount (transaction currency) † |
| `BRUTAMOUNTREP` | float |  | Gross amount (reporting currency) † |
| `NETAMOUNTREP` | float |  | Net amount (reporting currency) † |
| `BNLNTRCURR` | smallint |  | Transaction currency type of the bank line † |
| `BNLNTRRATE` | float |  | Transaction currency exchange rate of the bank line † |
| `BNLNTRNET` | float |  | Transaction currency amount of the bank line † |
| `PRINTDATE` | datetime |  | Print date † |
| `INCDEDUCTAMNT` | smallint |  | Withholding amount included † |
| `AFFECTCOST` | smallint |  | Affects cost † |
| `FOREXIM` | smallint |  | Foreign trade transaction flag † |
| `EXIMFILECODECLF` | varchar | 25 | Foreign trade file code † |
| `SPECODE2` | varchar | 41 | Special code 2 |
| `SERVREASONDEF` | varchar | 251 | Service reason description † |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, CAPIBLOCK_CREADEDDATE, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SOURCEFREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | TRCODE=3 AND MODULENR=61 |
| `SOURCEFREF` | [`LG_XXX_XX_CLFICHE`](#lg_xxx_xx_clfiche) | (TRCODE=01, 02, 03, 04, 05,06,12,14) AND MODULENR=5 |
| `SOURCEFREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | (TRCODE=31,32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44,56) AND MODULENR=4 |
| `CLACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CLCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CASHCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CASHACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |
| `SOURCEFREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | (TRCODE = 20 , 21)  MODULENR = 7 |
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `DISCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `DISCCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `VATRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATRCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `VIRMANREF` | [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) |  |
| `SOURCEFREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | MODULENR=10 |
| `POSCOMMACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `POINTCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `POINTCOMMACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CLPRJREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `POSCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXIMFILEREF` | [`LG_XXX_XX_INVEXIMINFO`](16-ihracat.md#lg_xxx_xx_inveximinfo) | * |
| `REFLVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLVATOTHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `BNACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |
| `VATDEDUCTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATDEDUCTOTHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATDEDUCTCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VATDEDUCTOTHCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_CLTOTFIL

Monthly debit/credit totals of customer/vendor accounts (replaced by the LV_XXX_XX_CLTOTFIL view in newer versions; this table is no longer written to)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CARDREF` | int |  | Customer card reference ‡ |
| `TOTTYP` | smallint |  | Customer/vendor account total type ‡ |
| `MONTH_` | smallint |  | Month * |
| `DEBIT` | float |  | Debit ‡ |
| `CREDIT` | float |  | Credit ‡ |
| `YEAR_` | smallint |  | Year * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

## LG_XXX_XX_GNTOTCL

Overall totals of customer/vendor accounts (replaced by the LV_XXX_XX_GNTOTCL view in newer versions; this table is no longer written to)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CARDREF` | int |  | Customer card reference ‡ |
| `TOTTYP` | smallint |  | Customer/vendor account total type ‡ |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |

## LG_XXX_XX_CLRNUMS

Customer/vendor risk information and totals

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CLCARDREF` | int |  | Customer/vendor account reference |
| `RISKTYPE` | smallint |  | Risk type * |
| `RISKOVER` | smallint |  | Risk control * |
| `PS` | float |  | Protested promissory notes * |
| `KC` | float |  | Bounced checks * |
| `RISKTOTAL` | float |  | Risk total * |
| `DESPRISKTOTAL` | float |  | Delivery note risk total * |
| `RISKLIMIT` | float |  | Risk limit * |
| `RISKBALANCED` | float |  | Shipped (adjusted) risk * |
| `CEKRISKFACTOR` | float |  | Check risk factor * |
| `SENETRISKFACTOR` | float |  | Promissory note risk factor * |
| `CEK0_DEBIT` | float |  | Check (debit) * |
| `CEK0_CREDIT` | float |  | Check (credit) * |
| `CEK1_DEBIT` | float |  | Check (debit) * |
| `CEK1_CREDIT` | float |  | Check (credit) * |
| `SENET0_DEBIT` | float |  | Promissory note - debit * |
| `SENET0_CREDIT` | float |  | Promissory note - credit * |
| `SENET1_DEBIT` | float |  | Promissory note - debit * |
| `SENET1_CREDIT` | float |  | Promissory note - credit * |
| `CEKCURR0_DEBIT` | float |  | Check (debit) * |
| `CEKCURR0_CREDIT` | float |  | Check (credit) * |
| `CEKCURR1_DEBIT` | float |  | Check (debit) * |
| `CEKCURR1_CREDIT` | float |  | Check (credit) * |
| `SENETCURR0_DEBIT` | float |  | Promissory note - debit * |
| `SENETCURR0_CREDIT` | float |  | Promissory note - credit * |
| `SENETCURR1_DEBIT` | float |  | Promissory note - debit * |
| `SENETCURR1_CREDIT` | float |  | Promissory note - credit * |
| `ORDRISKOVER` | smallint |  | Order risk limit exceeded * |
| `DESPRISKOVER` | smallint |  | Delivery note risk limit exceeded * |
| `USEREPRISK` | smallint |  | To be used in risk tracking * |
| `REPRISKTOTAL` | float |  | RC risk total * |
| `REPDESPRISKTOTAL` | float |  | RC delivery note risk total * |
| `REPRISKLIMIT` | float |  | RC risk limit * |
| `REPRISKBALANCED` | float |  | RC adjusted risk * |
| `REPPS` | float |  | RC protested promissory notes * |
| `REPKC` | float |  | RC bounced checks * |
| `ORDRISKTOTAL` | float |  | Order risk total * |
| `ORDRISKTOTALSUGG` | float |  | Order risk limit (suggested) * |
| `REPORDRISKTOTAL` | float |  | RC order risk total * |
| `REPORDRISKTOTALSUGG` | float |  | RC order risk total (suggested) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

## LG_XXX_CLINTEL

Customer/vendor credit intelligence ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `LINENUM` | smallint |  | Line number * |
| `INTELLINE` | varchar | 51 | Credit intelligence line * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

## LG_XXX_SHIPINFO

Shipping addresses of the customer/vendor account

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `CODE` | varchar | 25 | Code ‡ |
| `NAME` | varchar | 51 | Description ‡ |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Address line 2 |
| `CITY` | varchar | 21 | City name |
| `COUNTRY` | varchar | 21 | Country name ‡ |
| `POSTCODE` | varchar | 11 | Postal code ‡ |
| `TELNRS1` | varchar | 16 | Phone number 1 ‡ |
| `TELNRS2` | varchar | 16 | Phone number 2 * |
| `FAXNR` | varchar | 16 | Fax number ‡ |
| `TRADINGGRP` | varchar | 17 | Trading group * |
| `VATNR` | varchar | 33 | VAT number * |
| `TAXNR` | varchar | 16 | Tax number ‡ |
| `TAXOFFICE` | varchar | 16 | Tax office ‡ |
| `TOWNCODE` | varchar | 13 | District code * |
| `TOWN` | varchar | 51 | District name |
| `DISTRICTCODE` | varchar | 13 | Neighborhood code * |
| `DISTRICT` | varchar | 51 | Neighborhood name ‡ |
| `CITYCODE` | varchar | 13 | City code * |
| `COUNTRYCODE` | varchar | 13 | Country code * |
| `ACTIVE` | smallint |  | Usage status * |
| `TEXTINC` | smallint |  | Contains a detailed description * |
| `EMAILADDR` | varchar |  | E-mail address ‡ |
| `INCHANGE` | varchar |  | Contact person * |
| `TELCODES1` | varchar |  | Phone area code 1 ‡ |
| `TELCODES2` | varchar |  | Phone area code 2 * |
| `FAXCODE` | varchar |  | Fax area code ‡ |
| `LONGITUDE` | varchar |  | Longitude * |
| `LATITUTE` | varchar |  | Latitude * |
| `CITYID` | varchar |  | City ID * |
| `TOWNID` | varchar |  | District ID * |
| `SHIPBEGTIME1` | int |  | Shipping start time 1 * |
| `SHIPBEGTIME2` | int |  | Shipping start time 2 * |
| `SHIPBEGTIME3` | int |  | Shipping start time 3 * |
| `SHIPENDTIME1` | int |  | Shipping end time 1 * |
| `SHIPENDTIME2` | int |  | Shipping end time 2 * |
| `SHIPENDTIME3` | int |  | Shipping end time 3 * |
| `POSTLABELCODE` | varchar |  | Mailbox label (PK, the receiver's e-invoice alias) * |
| `SENDERLABELCODE` | varchar |  | Sender unit label (GB, the sender's e-invoice alias) * |
| `TITLE` | varchar |  | Title ‡ |
| `DEFAULTFLG` | smallint |  | Default * |
| `POSTCODELEDESP` | varchar |  | e-delivery note ("e-İrsaliye") mailbox label * |
| `SENDERCODELEDESP` | varchar |  | e-delivery note ("e-İrsaliye") sender unit label * |
| `ISPERSCOMP` | smallint |  | Sole proprietorship * |
| `TCKNO` | varchar |  | Turkish national ID number * |
| `SNAME` | varchar |  | Person's first name ‡ |
| `SSURNAME` | varchar |  | Person's last name ‡ |
| `GUID` | varchar |  | Unique record identifier (GUID) * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

## LG_XXX_TRGPAR

Customer risk parameters ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `RISKTYPE` | smallint |  | Risk total (balance - delivery note) * |
| `RISKOVER` | smallint |  | Warn when the customer's general risk limit is exceeded * |
| `ORDRISKOVER` | smallint |  | Warn when the customer's order risk limit is exceeded * |
| `DESPRISKOVER` | smallint |  | Warn when the customer's delivery note risk limit is exceeded * |
| `USEREPRISK` | smallint |  | Risk tracking (local currency or RC) * |
| `PRETURNEFFECTORDER` | smallint |  | Return transaction affects the order (purchasing) * |
| `SRETURNEFFECTORDER` | smallint |  | Return transaction affects the order (sales) * |

## LG_XXX_XX_CLCOLLATRLRISK

Collateral risk totals of the customer/vendor account *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CLCARDREF` | int |  | Customer/vendor account reference * |
| `RISKTYPE` | smallint |  | Risk total (balance - delivery note) * |
| `RISKOVER` | smallint |  | Warn when the customer's general risk limit is exceeded * |
| `ORDRISKOVER` | smallint |  | Warn when the customer's order risk limit is exceeded * |
| `DESPRISKOVER` | smallint |  | Warn when the customer's delivery note risk limit is exceeded * |
| `USEREPRISK` | smallint |  | Risk tracking (local currency or RC) * |
| `PCOLLATRLTOTAL` | float |  | Total collateral received * |
| `REPPCOLLATRLTOTAL` | float |  | Total collateral received (RC) * |
| `SCOLLATRLTOTAL` | float |  | Total collateral given * |
| `REPSCOLLATRLTOTAL` | float |  | Total collateral given (RC) * |
| `RISKTOTAL` | float |  | Risk total * |
| `REPRISKTOTAL` | float |  | RC risk total * |
| `DESPRISKTOTAL` | float |  | Delivery note risk total * |
| `REPDESPRISKTOTAL` | float |  | RC delivery note risk total * |
| `RISKLIMIT` | float |  | Risk limit * |
| `REPRISKLIMIT` | float |  | RC risk limit * |
| `RISKBALANCED` | float |  | Shipped (adjusted) risk * |
| `REPRISKBALANCED` | float |  | RC adjusted risk * |
| `ORDRISKTOTAL` | float |  | Order risk total * |
| `REPORDRISKTOTAL` | float |  | RC order risk total * |
| `ORDRISKTOTALSUGG` | float |  | Order risk total (suggested) * |
| `REPORDRISKTOTALSUGG` | float |  | RC order risk total (suggested) * |
| `RISKFACTOR` | float |  | Risk coefficient * |
| `SEPARATECSRISKTOTAL` | smallint |  | Track check/note risk separately * |
| `CSRISKOVER` | smallint |  | Check/note risk limit exceeded * |
| `CSRISKTOTAL` | float |  | Check/note risk total * |
| `REPCSRISKTOTAL` | float |  | Check/note risk total (RC) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) | * |

## LG_XXX_XX_REMINDHIST

History of reminders sent to customers/vendors *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `SENTDATE` | datetime |  | Reminder sending date * |
| `REMLEVEL` | smallint |  | Reminder sending level * |
| `DEBIT` | float |  | Customer/vendor account debit * |
| `CREDIT` | float |  | Customer/vendor account credit * |
| `PAYTRANSDATE` | datetime |  | Payment transaction date * |
| `PAYTRANSTOTAL` | float |  | Payment transaction total * |
| `FICHEREF` | int |  | Material slip reference * |
| `PAYTRANSREF` | int |  | Payment/collection transaction reference * |
| `PAYPLANREF` | int |  | Payment plan reference * |
| `PAYTRCURR` | smallint |  | Payment currency type * |
| `CANCELLED` | smallint |  | Canceled * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |
| `FICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) |  |
| `PAYTRANSREF` | [`LG_XXX_XX_PAYTRANS`](11-odeme.md#lg_xxx_xx_paytrans) |  |
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
