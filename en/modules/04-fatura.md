# Invoice

[← Home](../README.md) · [Türkçe](../../moduller/04-fatura.md) · 7 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) | Invoice headers |
| [`LG_XXX_XX_INVOICEINTEL`](#lg_xxx_xx_invoiceintel) | Additional invoice information * |
| [`LG_XXX_XX_PRODUCER`](#lg_xxx_xx_producer) | Additional farmer receipt information ‡ |
| [`LG_XXX_PRODUCERPARAMS`](#lg_xxx_producerparams) | Farmer receipt deduction parameters * |
| [`LG_XXX_XX_OKCINFO`](#lg_xxx_xx_okcinfo) | Receipt information from payment recording devices (ÖKC, fiscal cash register) * |
| [`LG_XXX_XX_INSTALCARD`](#lg_xxx_xx_instalcard) | Installment cards * |
| [`LG_XXX_XX_GUARANTOR`](#lg_xxx_xx_guarantor) | Installment sale guarantors * |

## LG_XXX_XX_INVOICE

Invoice headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `GRPCODE` | smallint |  | Group code (1: Purchase invoice; 2: Sales invoice) |
| `TRCODE` | smallint |  | Invoice type (1: Purchase invoice, 2: Retail sales return invoice, 3: Wholesale return invoice, 4: Service invoice received, 5: Proforma invoice received, 6: Purchase return invoice, 7: Retail sales invoice, 8: Wholesale invoice, 9: Service invoice issued, 10: Proforma invoice issued, 13: Price difference invoice received, 14: Price difference invoice issued, 26: Farmer receipt) |
| `FICHENO` | varchar | 17 | Invoice number |
| `DATE_` | datetime |  | Date |
| `DOCODE` | varchar | 9 | Document number |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `RECVREF` | int |  | Reference of the debtor (delivery) account * |
| `CENTERREF` | int |  | Cost center reference * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `CANCELLED` | smallint |  | Canceled |
| `ACCOUNTED` | smallint |  | Posted to G/L * |
| `PAIDINCASH` | smallint |  | Paid * |
| `FROMKASA` | smallint |  | Invoice from cash desk * |
| `ENTEGSET` | smallint |  | Distribution information of discounts, expenses and promotions * |
| `VAT` | float |  | KDV ‡ |
| `ADDDISCOUNTS` | float |  | Additional discounts applied to the line |
| `TOTALDISCOUNTS` | float |  | Total discounts |
| `TOTALDISCOUNTED` | float |  | Line total of discounts |
| `ADDEXPENSES` | float |  | Additional expenses applied to the line * |
| `TOTALEXPENSES` | float |  | Total expenses |
| `DISTEXPENSE` | float |  | Cost to be distributed to materials * |
| `TOTALDEPOZITO` | float |  | Total deposit * |
| `TOTALPROMOTIONS` | float |  | Total promotions * |
| `VATINCGROSS` | float |  | Amount including VAT * |
| `TOTALVAT` | float |  | Total VAT |
| `GROSSTOTAL` | float |  | Total |
| `NETTOTAL` | float |  | Net total |
| `GENEXP1` | varchar | 51 | Slip general description |
| `GENEXP2` | varchar | 51 | Slip general description |
| `GENEXP3` | varchar | 51 | Slip general description |
| `GENEXP4` | varchar | 51 | Slip general description |
| `GENEXP5` | varchar | 51 | Slip general description |
| `INTERESTAPP` | float |  | Late charge * |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `TRNET` | float |  | Transaction currency amount |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `ONLYONEPAYLINE` | smallint |  | Single-line payment plan * |
| `KASTRANSREF` | int |  | Cash desk transaction reference * |
| `PAYDEFREF` | int |  | Payment plan reference |
| `PRINTCNT` | smallint |  | Number of times printed * |
| `GVATINC` | smallint |  | VAT (0: Included, 1: Excluded) * |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `ACCFICHEREF` | int |  | G/L slip reference ‡ |
| `ADDEXPACCREF` | int |  | Additional expenses G/L account reference * |
| `ADDEXPCENTREF` | int |  | Additional expenses cost center reference * |
| `DECPRDIFF` | smallint |  | Price difference (t: decreasing, f: increasing) * |
| `SALESMANREF` | int |  | Salesperson reference |
| `CANCELLEDACC` | smallint |  | G/L posting canceled (0: No, 1: Yes) * |
| `SHPTYPCOD` | varchar | 13 | Delivery method * |
| `SHPAGNCOD` | varchar | 13 | Carrier code * |
| `TRACKNR` | varchar | 17 | Package/parcel no. * |
| `GENEXCTYP` | smallint |  | Currency type (general) * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) * |
| `FACTORYNR` | smallint |  | Factory number * |
| `TIME_` | int |  | Time |
| `SOURCECOSTGRP` | smallint |  | Warehouse cost group * |
| `WFSTATUS` | int |  | Not in use * |
| `SHIPINFOREF` | int |  | Delivery information reference * |
| `DISTORDERREF` | int |  | Distribution order reference * |
| `SENDCNT` | smallint |  | Number sent * |
| `DLVCLIENT` | smallint |  | Delivery address customer type * |
| `COSTOFSALEFCREF` | int |  | Cost of goods sold, journal slip * |
| `OPSTAT` | smallint |  | Transaction status * |
| `DOCTRACKINGNR` | varchar | 21 | Document tracking number * |
| `TOTALADDTAX` | float |  | Additional tax total * |
| `PAYMENTTYPE` | smallint |  | Payment type * |
| `INFIDX` | float |  | Inflation index * |
| `ACCOUNTEDCNT` | smallint |  | G/L posting count * |
| `ORGLOGOID` | varchar | 25 | Data center * |
| `FROMEXIM` | smallint |  | Import/export relation * |
| `FRGTYPCOD` | varchar | 13 | Transport type code * |
| `EXIMFCTYPE` | smallint |  | Import/export slip type * |
| `FROMORDWITHPAY` | smallint |  | From an order with payment? * |
| `PROJECTREF` | int |  | Project reference |
| `WFLOWCRDREF` | int |  | Workflow card reference * |
| `STATUS` | smallint |  | Status |
| `GUID` | varchar |  | Unique record identifier; used as the ETTN (unique e-document number) in e-documents ‡ |
| `EINVOICE` | smallint |  | e-Document type (0: Paper, 1: e-invoice (e-Fatura), 2: e-archive invoice ("e-Arşiv")) † |
| `PROFILEID` | smallint |  | e-invoice (e-Fatura) scenario (1: Basic, 2: Commercial) * |
| `ESTATUS` | smallint |  | e-invoice (e-Fatura) status † |
| `GENEXP6` | varchar | 51 | Slip general description |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDDATE, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `RECVREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `KASTRANSREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `ADDEXPACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `ADDEXPCENTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) |  |
| `COSTOFSALEFCREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](20-is-akisi.md#lg_xxx_wftask) |  |

## LG_XXX_XX_INVOICEINTEL

Additional invoice information *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INVOICEREF` | int |  | Invoice reference * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `INVOICEINFO1 … INVOICEINFO10` | varchar | 51 | Invoice intelligence information (10 fields) * |
| `INTELDESC` | varchar | 51 | Additional description * |
| `LINENUM` | smallint |  | Line number * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LG_XXX_XX_PRODUCER

Additional farmer receipt information ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INVREF` | int |  | Invoice reference * |
| `STOPAJPER` | float |  | Withholding tax (%) * |
| `SSDFPER` | float |  | SSDF (%) * |
| `BORSAPER` | float |  | Commodity exchange deduction (%) * |
| `KOMISYONPER` | float |  | Commission (%) * |
| `KOMKDVPER` | float |  | Commission VAT (%) * |
| `BAGKURPER` | float |  | "Bağ-Kur" (social security for the self-employed) deduction (%) * |
| `STOPAJ` | float |  | Withholding tax * |
| `SSDF` | float |  | SSDF * |
| `BORSA` | float |  | Commodity exchange deduction * |
| `KOMISYON` | float |  | Commission * |
| `KOMKDV` | float |  | Commission VAT * |
| `BAGKUR` | float |  | "Bağ-Kur" (social security for the self-employed) deduction * |
| `STOPAJACCREF` | int |  | Withholding tax G/L account reference * |
| `SSDFACCREF` | int |  | SSDF (Defense Industry Support Fund) G/L account reference * |
| `BORSAACCREF` | int |  | Commodity exchange deduction G/L account reference * |
| `KOMISYONACCREF` | int |  | Commission G/L account reference * |
| `KOMKDVACCREF` | int |  | Commission VAT G/L account reference * |
| `BAGKURACCREF` | int |  | "Bağ-Kur" deduction G/L account reference * |
| `STOPAJCREF` | int |  | Withholding tax cost center reference * |
| `SSDFCREF` | int |  | SSDF cost center reference * |
| `BORSACREF` | int |  | Commodity exchange deduction cost center reference * |
| `KOMISYONCREF` | int |  | Commission cost center reference * |
| `KOMKDVCREF` | int |  | Commission VAT cost center reference * |
| `BAGKURCREF` | int |  | "Bağ-Kur" deduction cost center reference * |
| `KOMENTRY` | smallint |  | Commission entry * |
| `EK1PER` | float |  | Additional deduction 1 rate (%) * |
| `EK2PER` | float |  | Additional deduction 2 rate (%) * |
| `EK1` | float |  | Additional deduction 1 amount * |
| `EK2` | float |  | Additional deduction 2 amount * |
| `EK1ACCREF` | int |  | Ledger account reference for extra 1 * |
| `EK2ACCREF` | int |  | Ledger account reference for extra 2 * |
| `EK1CREF` | int |  | Cost centre reference for extra 1 * |
| `EK2CREF` | int |  | Cost centre reference for extra 2 * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOPAJACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `SSDFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `BORSAACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `KOMISYONACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `KOMKDVACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `BAGKURACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `STOPAJCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SSDFCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `BORSACREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `KOMISYONCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `KOMKDVCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `BAGKURCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `INVREF` | [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) |  |
| `EK1ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `EK2ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `EK1CREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `EK2CREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |

## LG_XXX_PRODUCERPARAMS

Farmer receipt deduction parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LINENR` | smallint |  | Line number * |
| `DIVNR` | smallint |  | Division number * |
| `WHNR` | smallint |  | Warehouse number * |
| `STOPAJPER1` | float |  | Withholding tax rate 1 * |
| `STOPAJPER2` | float |  | Withholding tax rate 2 * |
| `STOPAJPER3` | float |  | Withholding tax rate 3 * |
| `BORSAPER` | float |  | Commodity exchange deduction (%) * |
| `BAGKURPER` | float |  | "Bağ-Kur" (social security for the self-employed) deduction (%) * |
| `KOMISYONPER` | float |  | Commission (%) * |
| `KOMKDVPER` | float |  | Commission VAT (%) * |
| `SSDFPER` | float |  | SSDF (%) * |
| `EK1PER` | float |  | Additional deduction 1 rate (%) * |
| `EK2PER` | float |  | Additional deduction 2 rate (%) * |
| `EK3PER` | float |  | Additional deduction 3 rate (%) * |
| `EK4PER` | float |  | Additional deduction 4 rate (%) * |
| `EK5PER` | float |  | Additional deduction 5 rate (%) * |
| `BORSAMAXVALUE` | float |  | Upper limit of the commodity exchange deduction * |

## LG_XXX_XX_OKCINFO

Receipt information from payment recording devices (ÖKC, fiscal cash register) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INVOICEREF` | int |  | Invoice reference * |
| `FICHETYPE` | smallint |  | Slip type * |
| `FICHENUMBER` | varchar |  | Slip number * |
| `DATE_` | datetime |  | Date * |
| `TIME_` | int |  | Time * |
| `SERIALNUMBER` | varchar |  | Serial number * |
| `ZNUMBER` | varchar |  | Z report number * |
| `FIXEDVALUE` | varchar |  | Fixed value * |
| `LINENR` | smallint |  | Line number * |
| `STFREF` | int |  | Material slip reference * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) | * |
| `STFREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

## LG_XXX_XX_INSTALCARD

Installment cards *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INSTALNO` | varchar | 17 | Installment number * |
| `FICHETYPE` | smallint |  | Slip type (invoice - order) * |
| `FICHEREF` | int |  | Order slip reference - invoice reference * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `DATE_` | datetime |  | Issue date * |
| `DUEDATE` | datetime |  | Due date * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `SERINO` | varchar | 25 | Serial number * |
| `GUARANTOR1` | varchar | 51 | Guarantor 1 * |
| `GUARANTOR2` | varchar | 51 | Guarantor 2 * |
| `STAMP` | float |  | Stamp * |
| `TRCURR` | smallint |  | TC type * |
| `TRANSFER` | smallint |  | From carry-forward * |
| `WFSTATUS` | int |  | Not in use * |
| `TEXTINC` | smallint |  | Contains a detailed description * |
| `PRINTCNT` | smallint |  | Number of times printed * |
| `RETURN_` | float |  | Return amount * |
| `DEVIR` | smallint |  | Carry-forward * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | If FicheType = 0 |
| `FICHEREF` | [`LG_XXX_XX_INVOICE`](#lg_xxx_xx_invoice) | If FicheType = 1 |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LG_XXX_XX_GUARANTOR

Installment sale guarantors *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHETYPE` | smallint |  | Slip type * |
| `FICHEREF` | int |  | Guarantor reference * |
| `GUARANTORNR` | smallint |  | Installment number * |
| `GNAMESURNAME` | varchar | 51 | Installment last name * |
| `ADDR1` | varchar | 51 | Installment address 1 * |
| `ADDR2` | varchar | 51 | Installment address 2 * |
| `DISTRICT` | varchar | 51 | Neighborhood * |
| `TOWN` | varchar | 51 | District * |
| `CITY` | varchar | 21 | City * |
| `COUNTRY` | varchar | 21 | Country * |
| `POSTCODE` | varchar | 11 | Postal code * |
| `TELNRS1` | varchar | 16 | Phone number 1 * |
| `TELNRS2` | varchar | 16 | Phone number 2 * |
| `FAXNR` | varchar | 16 | Fax number * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `TAXNR` | varchar |  | Tax number * |
| `TAXOFFICE` | varchar |  | Tax office * |
| `TAXOFFCODE` | varchar |  | Tax office code * |
| `BANKBRANCHS` | varchar |  | Bank branch * |
| `BANKACCOUNTS` | varchar |  | Bank account * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
