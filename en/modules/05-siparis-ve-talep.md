# Orders, Requisitions and Quotations

[← Home](../README.md) · [Türkçe](../../moduller/05-siparis-ve-talep.md) · 8 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) | Order slip headers |
| [`LG_XXX_XX_ORFLINE`](#lg_xxx_xx_orfline) | Order slip lines |
| [`LG_XXX_XX_ORDPEGGING`](#lg_xxx_xx_ordpegging) | Purchase order fulfillment links |
| [`LG_XXX_XX_DEMANDFICHE`](#lg_xxx_xx_demandfiche) | Demand slips * |
| [`LG_XXX_XX_DEMANDLINE`](#lg_xxx_xx_demandline) | Demand slip lines * |
| [`LG_XXX_XX_DEMANDPEGGING`](#lg_xxx_xx_demandpegging) | Demand fulfillment links * |
| [`LG_XXX_PURCHOFFER`](#lg_xxx_purchoffer) | Purchase quotations and contracts |
| [`LG_XXX_PURCHOFFERLN`](#lg_xxx_purchofferln) | Purchase quotation/contract lines * |

## LG_XXX_XX_ORFICHE

Order slip headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TRCODE` | smallint |  | Slip type (1: Sales orders received; 2: Purchase orders placed) |
| `FICHENO` | varchar | 9 | Slip number |
| `DATE_` | datetime |  | Date |
| `DOCODE` | varchar | 9 | Document number |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `RECVREF` | int |  | Receiving customer account reference ‡ |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `UPDCURR` | smallint |  | Pricing currency is updated when transferred to a delivery note or invoice * |
| `ADDDISCOUNTS` | float |  | Additional discounts |
| `TOTALDISCOUNTS` | float |  | Total discounts |
| `TOTALDISCOUNTED` | float |  | Line total of discounts |
| `ADDEXPENSES` | float |  | Additional expenses * |
| `TOTALEXPENSES` | float |  | Total expenses * |
| `TOTALPROMOTIONS` | float |  | Total promotions * |
| `TOTALVAT` | float |  | Total VAT |
| `GROSSTOTAL` | float |  | Total |
| `NETTOTAL` | float |  | Net total |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount |
| `GENEXP1` | varchar | 51 | Slip general description |
| `GENEXP2` | varchar | 51 | Slip general description |
| `GENEXP3` | varchar | 51 | Slip general description |
| `GENEXP4` | varchar | 51 | Slip general description |
| `GENEXP5` | varchar | 51 | Slip general description |
| `EXTENREF` | int |  | File extension reference * |
| `PAYDEFREF` | int |  | Payment plan reference |
| `PRINTCNT` | smallint |  | Number of times printed * |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `STATUS` | smallint |  | Approval status (1: Proposal, 2: Cannot be shipped, 4: Can be shipped) |
| `SALESMANREF` | int |  | Salesperson reference ‡ |
| `SHPTYPCOD` | varchar | 13 | Delivery method * |
| `SHPAGNCOD` | varchar | 13 | Carrier code ‡ |
| `GENEXCTYP` | smallint |  | Currency type (general) * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `TRADINGGRP` | varchar | 17 | Trading group * |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) * |
| `FACTORYNR` | smallint |  | Factory number * |
| `TIME_` | int |  | Time |
| `SOURCECOSTGRP` | smallint |  | Source warehouse cost group * |
| `WFSTATUS` | int |  | Not in use * |
| `SHIPINFOREF` | int |  | Delivery information reference |
| `CUSTORDNO` | varchar | 25 | Customer order slip number * |
| `SENDCNT` | smallint |  | Number sent * |
| `DLVCLIENT` | smallint |  | Delivery address customer type * |
| `DOCTRACKINGNR` | varchar | 21 | Document tracking number * |
| `CANCELLED` | smallint |  | Canceled |
| `ORGLOGOID` | varchar | 25 | Data center * |
| `OFFERREF` | int |  | Quotation logical reference * |
| `OFFALTREF` | int |  | Quotation alternative logical reference * |
| `TYP` | smallint |  | Value (0: Order) * |
| `ALTNR` | smallint |  | Not in use * |
| `ADVANCEPAYM` | float |  | Not in use * |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate ‡ |
| `TRNET` | float |  | Transaction currency amount * |
| `PAYMENTTYPE` | smallint |  | Payment type * |
| `ONLYONEPAYLINE` | smallint |  | Single-line payment transaction * |
| `OPSTAT` | smallint |  | Transaction status * |
| `WITHPAYTRANS` | smallint |  | With / without payment? * |
| `PROJECTREF` | int |  | Project reference * |
| `WFLOWCRDREF` | int |  | Workflow card reference * |
| `UPDTRCURR` | smallint |  | Updated transaction currency * |
| `GENEXP6` | varchar | 51 | Slip general description |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDDATE, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `RECVREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `EXTENREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](20-is-akisi.md#lg_xxx_wftask) |  |

## LG_XXX_XX_ORFLINE

Order slip lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STOCKREF` | int |  | Material card reference |
| `ORDFICHEREF` | int |  | Order slip reference |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `LINETYPE` | smallint |  | Line type (0: Material line; 1: Promotion; 2: Discount; 3: Expense; 4: Service; 5: Deposit; 6: Mixed package line; 7: Mixed package detail; 8: Fixed asset line) |
| `PREVLINEREF` | int |  | Parent material class line reference * |
| `PREVLINENO` | smallint |  | Parent material class line number * |
| `DETLINE` | int |  | Material class detail line (0: No, 1: Yes) |
| `LINENO_` | smallint |  | Line number |
| `TRCODE` | smallint |  | Slip type (1: Sales orders received; 2: Purchase orders placed) |
| `DATE_` | datetime |  | Date |
| `GLOBTRANS` | smallint |  | Discount / expense and promotion lines (0: Line; 1: General) * |
| `CALCTYPE` | smallint |  | Calculation type (0: Percentage %; 1: Function f(x); 2: Amount in TL) * |
| `CENTERREF` | int |  | Cost center reference * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `VATACCREF` | int |  | VAT G/L account reference * |
| `VATCENTERREF` | int |  | VAT cost center reference * |
| `PRACCREF` | int |  | Promotion G/L account reference * |
| `PRCENTERREF` | int |  | Promotion cost center reference * |
| `PRVATACCREF` | int |  | Promotion VAT G/L account number * |
| `PRVATCENREF` | int |  | Promotion VAT cost center reference * |
| `PROMREF` | int |  | Promotion card reference * |
| `SPECODE` | varchar | 17 | Special code * |
| `DELVRYCODE` | varchar | 5 | Delivery code * |
| `AMOUNT` | float |  | Quantity |
| `PRICE` | float |  | Price |
| `TOTAL` | float |  | Total |
| `SHIPPEDAMOUNT` | float |  | Shipped quantity |
| `DISCPER` | float |  | Discount percentage * |
| `DISTCOST` | float |  | Cost distributed to the line (mixed package) * |
| `DISTDISC` | float |  | Discount distributed to the line (mixed package) ‡ |
| `DISTEXP` | float |  | Expense distributed to the line (mixed package) * |
| `DISTPROM` | float |  | Promotion distributed to the line (mixed package) * |
| `VAT` | float |  | KDV |
| `VATAMNT` | float |  | Net VAT amount |
| `VATMATRAH` | float |  | VAT base |
| `LINEEXP` | varchar | 31 | Line description |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `UINFO1` | float |  | Conversion factor |
| `UINFO2` | float |  | Conversion factor |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) * |
| `VATINC` | smallint |  | VAT included / excluded * |
| `CLOSED` | smallint |  | Order closed |
| `DORESERVE` | smallint |  | Material will be reserved |
| `INUSE` | smallint |  | In use * |
| `DUEDATE` | datetime |  | Delivery date |
| `PRCURR` | smallint |  | Pricing currency exchange rate |
| `PRPRICE` | float |  | Price (pricing currency) * |
| `REPORTRATE` | float |  | Reporting currency exchange rate * |
| `BILLEDITEM` | int |  | Material to be invoiced * |
| `PAYDEFREF` | int |  | Payment plan reference * |
| `EXTENREF` | int |  | File extension reference * |
| `CPSTFLAG` | smallint |  | Mixed package line * |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `SOURCECOSTGRP` | smallint |  | Warehouse cost group * |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `LINENET` | float |  | Net line total |
| `SALESMANREF` | int |  | Salesperson reference * |
| `STATUS` | smallint |  | Approval status (1: Proposal, 2: Cannot be shipped, 4: Can be shipped) |
| `DREF` | smallint |  | Line distribution template record reference * |
| `TRGFLAG` | smallint |  | Trigger flag (0: Trigger is used; 1: Trigger is not used) * |
| `FACTORYNR` | smallint |  | Factory number * |
| `TIME_` | int |  | Time |
| `WFSTATUS` | int |  | Not in use * |
| `NETDISCFLAG` | smallint |  | Net discount line and amount flag * |
| `NETDISCPERC` | float |  | Net discount rate (%) * |
| `NETDISCAMNT` | float |  | Net discount amount * |
| `CONDITIONREF` | int |  | Purchase/sales condition reference * |
| `DISTRESERVED` | float |  | Distribution reserved quantity * |
| `ONVEHICLE` | float |  | In distribution * |
| `CAMPAIGNREFS1 … CAMPAIGNREFS5` | int |  | Campaign card reference † (5 fields) * |
| `POINTCAMPREF` | int |  | Campaign points reference * |
| `CAMPPOINT` | float |  | Campaign points * |
| `PROMCLASITEMREF` | int |  | Promotion class reference (from the campaign) * |
| `REASONFORNOTSHP` | smallint |  | Reason it cannot be shipped * |
| `CMPGLINEREF` | int |  | Campaign line reference * |
| `PRRATE` | float |  | Pricing currency exchange rate |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |
| `CANCELLED` | smallint |  | Canceled |
| `DEMPEGGEDAMNT` | float |  | Quantity used in demand fulfillment * |
| `TEXTINC` | smallint |  | Contains a detailed description * |
| `OFFERREF` | int |  | Quotation reference |
| `ORDERPARAM` | smallint |  | Not in use * |
| `ITEMASGREF` | int |  | Not in use * |
| `EXIMAMOUNT` | float |  | Import/export quantity * |
| `OFFTRANSREF` | int |  | Quotation transaction logical reference * |
| `ORDEREDAMOUNT` | float |  | Ordered quantity * |
| `ORGLOGOID` | varchar | 25 | Data center * |
| `TRCURR` | smallint |  | TC type * |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `WITHPAYTRANS` | smallint |  | With / without payment? * |
| `PROJECTREF` | int |  | Project reference * |
| `VARIANTREF` | int |  | Material variant reference |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | LINETYPE = 0, 5, 6, 7 |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROMREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `DREF` | [`LG_XXX_DISTTEMP`](02-birim-ve-varyant.md#lg_xxx_disttemp) |  |
| `PREVLINEREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PREVLINENO` | [`LG_XXX_XX_ORFLINE`](#lg_xxx_xx_orfline) |  |
| `STOCKREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) | LINETYPE = 1 |
| `STOCKREF` | [`LG_XXX_DECARDS`](06-satis-ve-fiyat.md#lg_xxx_decards) | LINETYPE = 2, 3 |
| `STOCKREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | LINETYPE = 4 |
| `STOCKREF` | [`LG_XXX_FAREGIST`](14-sabit-kiymet.md#lg_xxx_faregist) | LINETYPE = 8 |
| `CAMPAIGNREFS1` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS2` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS3` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS4` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS5` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `POINTCAMPREF` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `PROMCLASITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CMPGLINEREF` | [`LG_XXX_CMPGNLINE`](06-satis-ve-fiyat.md#lg_xxx_cmpgnline) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_ORDPEGGING

Purchase order fulfillment links

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PURORDLNREF` | int |  | Purchase order line reference * |
| `PURORDFREF` | int |  | Purchase order slip reference * |
| `PARENTTYPE` | smallint |  | Demand/source type (0=Manual 1=MPS 2=MRP 4=Sales orders) * |
| `PARENTREF` | int |  | Sales order reference |
| `ITEMALTER` | smallint |  | Use of alternative materials * |
| `ITEMREF` | int |  | Alternative material reference * |
| `UNITREF` | int |  | Alternative unit reference * |
| `MAINITEMREF` | int |  | Material reference * |
| `MAINUNITREF` | int |  | Unit reference * |
| `MEETAMNT` | float |  | Alternative related quantity * |
| `MAINMEETAMNT` | float |  | Related quantity |
| `SUPPLIERREF` | int |  | Purchase order vendor account reference * |
| `CUSTREF` | int |  | Sales order customer account reference * |
| `LINETYPE` | smallint |  | Line type * |
| `DETLINE` | smallint |  | Detail line * |
| `PREVLINEREF` | int |  | Demand determination reference * |
| `PREVLINENO` | smallint |  | Parent material class line number * |
| `LINENO_` | smallint |  | Line number * |
| `VARIANTREF` | int |  | Variant reference * |
| `MAINVARIANTREF` | int |  | Main variant reference * |
| `SALEORDFREF` | int |  | Sales order slip reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `MAINITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `MAINUNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `MAINVARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_DEMANDFICHE

Demand slips *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHENO` | varchar | 17 | Slip number * |
| `DATE_` | datetime |  | Date * |
| `TIME_` | int |  | Time * |
| `DOCODE` | varchar | 9 | Document number * |
| `STATUS` | smallint |  | Status * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `SOURCEINDEX` | smallint |  | Source warehouse number * |
| `BRANCH` | smallint |  | Branch * |
| `DEPARTMENT` | smallint |  | Department * |
| `FACTORYNR` | smallint |  | Factory number * |
| `WFSTATUS` | int |  | Not in use * |
| `DEMANDTYPE` | smallint |  | Demand type * |
| `DEMANDREF` | int |  | MRPHEAD reference * |
| `PRINTCNT` | smallint |  | Number of times printed * |
| `TEXTINC` | smallint |  | Contains a detailed description * |
| `USERNO` | smallint |  | User number * |
| `WFLOWCRDREF` | int |  | Workflow card reference * |
| `PROJECTREF` | int |  | Project reference * |
| `PERREF` | int |  | Employee reference * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `PRINTDATE` | datetime |  | Print date * |
| `NOTIFYCRDREF` | int |  | Reference of the customer/vendor account to notify * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](20-is-akisi.md#lg_xxx_wftask) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `PERREF` | [`LH_XXX_PERSON`](26-bordro.md#lh_xxx_person) | * |
| `NOTIFYCRDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_XXX_XX_DEMANDLINE

Demand slip lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DEMANDFICHEREF` | int |  | Demand slip reference * |
| `ITEMREF` | int |  | Material reference * |
| `CLIENTREF` | int |  | Customer card reference * |
| `AMOUNT` | float |  | Amount * |
| `MEETAMNT` | float |  | Shipped quantity * |
| `CANCAMOUNT` | float |  | Cancelled quantity * |
| `UOMREF` | int |  | Unit set logical reference * |
| `USREF` | int |  | Unit set logical reference * |
| `UINFO1 … UINFO8` | float |  | Conversion factor (8 fields) * |
| `MEETTYPE` | smallint |  | Fulfillment method (0=Purchase order; 1=Production order; 2=Warehouse transfer slip) * |
| `PROCUREDATE` | datetime |  | Procurement date * |
| `SOURCEINDEX` | smallint |  | Source warehouse number * |
| `BRANCH` | smallint |  | Branch * |
| `DEPARTMENT` | smallint |  | Department * |
| `FACTORYNR` | smallint |  | Factory number * |
| `BOMMASTERREF` | int |  | Product BOM reference * |
| `BOMREVREF` | int |  | Product BOM revision reference * |
| `SPECODE` | varchar | 17 | Special code * |
| `LINEEXP` | varchar | 51 | Line description * |
| `STATUS` | smallint |  | Status * |
| `WFSTATUS` | int |  | Not in use * |
| `PAYDEFREF` | int |  | Payment plan logical reference * |
| `LINETYPE` | smallint |  | Line type * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `CPSTFLAG` | smallint |  | Mixed package line * |
| `DETLINE` | smallint |  | Detail line * |
| `PREVLINEREF` | int |  | Material reference * |
| `PREVLINENO` | smallint |  | Parent material class line number * |
| `LINENO_` | smallint |  | Line number * |
| `USERNAME` | varchar | 25 | User name * |
| `FICHEDATE` | datetime |  | Slip date * |
| `MRPLINEREF` | int |  | MRPLINEREF reference * |
| `MRPHEADREF` | int |  | MRPHEADREF reference * |
| `ALTITEMUSE` | smallint |  | Use of alternative materials * |
| `MRPHEADTYPE` | smallint |  | Demand/proposal planning type (1=MPS 2=MRP) * |
| `ORDPEGUSE` | smallint |  | Purchase order links * |
| `ORDPEGAMOUNT` | float |  | Purchase order link quantity * |
| `PRICE` | float |  | Unit price * |
| `PROCURETIME` | int |  | Procurement date * |
| `INVUSEPARAM` | smallint |  | 0: All warehouses are checked, 1: Selected warehouses are checked * |
| `PRODORDREF` | int |  | Production order reference * |
| `POLINEREF` | int |  | Production order line reference * |
| `DISPLINEREF` | int |  | Work order reference * |
| `PLNSTFCREF` | int |  | Material slip reference * |
| `PLNSTLREF` | int |  | Material transaction reference * |
| `PLNFICHEPER` | smallint |  | Planned slip period * |
| `REALSRCINDEX` | smallint |  | Demand line source warehouse * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `PROJECTREF` | int |  | Project reference * |
| `CRSACCOUNTREF` | int |  | Offset account reference * |
| `CRSCENTERREF` | int |  | Offset cost center reference * |
| `CRSPROJECTREF` | int |  | Offset project reference * |
| `PRCURR` | smallint |  | Pricing currency type * |
| `PRPRICE` | float |  | Price (pricing currency) * |
| `VARIANTREF` | int |  | Variant reference * |
| `MEETWITHSTOCK` | smallint |  | Fulfill from stock * |
| `FICHETYPE` | smallint |  | Slip type * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `PRODORDTYP` | smallint |  | Production order type * |
| `BOMTYPE` | smallint |  | BOM type * |
| `PRCLISTREF` | int |  | Purchase/sales price card reference * |
| `FRCLINEREF` | int |  | Forecast line reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `CRSCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `PRCLISTREF` | [`LG_XXX_PRCLIST`](06-satis-ve-fiyat.md#lg_xxx_prclist) | * |

## LG_XXX_XX_DEMANDPEGGING

Demand fulfillment links *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DEMANDLINEREF` | int |  | Demand line reference * |
| `DEMANDFICHEREF` | int |  | Demand slip reference * |
| `PARENTTYPE` | smallint |  | Demand/source type (0=Manual 1=MPS 2=MRP) * |
| `PARENTREF` | int |  | MRPHEAD (subtype = 1 ==>) * |
| `CHILDTYPE` | smallint |  | Demand fulfillment type (0=Purchase order; 1=Production order; 2=Warehouse transfer slip; 3=Fulfilled from stock) * |
| `CHILDREF` | int |  | Linked child line reference * |
| `ITEMALTER` | smallint |  | Alternative material supply * |
| `ITEMREF` | int |  | Material reference * |
| `UNITREF` | int |  | Unit set logical reference * |
| `MAINITEMREF` | int |  | Material reference * |
| `MAINUNITREF` | int |  | Unit set logical reference * |
| `MEETAMNT` | float |  | Fulfillment quantity * |
| `MAINMEETAMNT` | float |  | Shipped main material quantity * |
| `ORDPERIOD` | int |  | Period number * |
| `CLIENTREF` | int |  | Customer card reference * |
| `BOMMASTERREF` | int |  | Product BOM reference * |
| `BOMREVREF` | int |  | Product BOM revision reference * |
| `LINETYPE` | smallint |  | Line type * |
| `DETLINE` | smallint |  | Detail line * |
| `PREVLINEREF` | int |  | Demand determination reference * |
| `PREVLINENO` | smallint |  | Parent material class line number * |
| `LINENO_` | smallint |  | Line number * |
| `PAYPLANREF` | int |  | Payment plans * |
| `PRICE` | float |  | Price * |
| `PROJECTREF` | int |  | Project reference * |
| `VARIANTREF` | int |  | Variant reference * |
| `MAINVARIANTREF` | int |  | Main variant reference * |
| `FICHETYPE` | smallint |  | Slip type * |
| `BOMTYPE` | smallint |  | BOM type * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DEMANDLINEREF` | [`LG_XXX_XX_DEMANDLINE`](#lg_xxx_xx_demandline) |  |
| `DEMANDFICHEREF` | [`LG_XXX_XX_DEMANDFICHE`](#lg_xxx_xx_demandfiche) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) |  |
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `MAINVARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_PURCHOFFER

Purchase quotations and contracts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TRCODE` | smallint |  | Transaction type * |
| `FICHENO` | varchar |  | Slip number * |
| `DATE_` | datetime |  | Date * |
| `TIME_` | int |  | Time * |
| `DOCODE` | varchar |  | Document number * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `RECVREF` | int |  | Receiving customer account reference * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `CENTERREF` | int |  | Cost center reference * |
| `SOURCEINDEX` | smallint |  | Warehouse number * |
| `SOURCECOSTGRP` | smallint |  | Source warehouse cost group * |
| `UPDCURR` | smallint |  | Pricing currency is updated when transferred to a delivery note or invoice * |
| `ADDDISCOUNTS` | float |  | Additional discounts * |
| `TOTALDISCOUNTS` | float |  | Total discounts * |
| `TOTALDISCOUNTED` | float |  | Line total of discounts * |
| `ADDEXPENSES` | float |  | Additional expenses * |
| `TOTALEXPENSES` | float |  | Total expenses * |
| `TOTALPROMOTIONS` | float |  | Total promotions * |
| `TOTALVAT` | float |  | Total VAT * |
| `GROSSTOTAL` | float |  | Total * |
| `NETTOTAL` | float |  | Net total * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `REPORTNET` | float |  | RC amount * |
| `GENEXP1` | varchar |  | General description 1 * |
| `GENEXP2` | varchar |  | General description 2 * |
| `GENEXP3` | varchar |  | General description 3 * |
| `GENEXP4` | varchar |  | General description 4 * |
| `GENEXP5` | varchar |  | General description 5 * |
| `GENEXP6` | varchar |  | General description 6 * |
| `EXTENREF` | int |  | File extension reference * |
| `PAYDEFREF` | int |  | Payment plan reference * |
| `PRINTCNT` | smallint |  | Print count * |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `STATUS` | smallint |  | Status * |
| `SALESMANREF` | int |  | Salesperson reference * |
| `SHPTYPCOD` | varchar |  | Delivery method * |
| `SHPAGNCOD` | varchar |  | Carrier code * |
| `GENEXCTYP` | smallint |  | Currency type (general) * |
| `LINEEXCTYP` | smallint |  | Currency type (line) * |
| `TRADINGGRP` | varchar |  | Trading group * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `FACTORYNR` | smallint |  | Factory number * |
| `WFSTATUS` | int |  | Workflow status * |
| `SHIPINFOREF` | int |  | Delivery information reference * |
| `CUSTORDNO` | varchar |  | Customer order slip number * |
| `SENDCNT` | smallint |  | Number sent * |
| `DLVCLIENT` | smallint |  | Delivery address customer type * |
| `DOCTRACKINGNR` | varchar |  | Document tracking number * |
| `CANCELLED` | smallint |  | Canceled * |
| `ORGLOGOID` | varchar |  | Source data center record * |
| `OFFERREF` | int |  | Quotation reference * |
| `OFFALTREF` | int |  | Quotation reference * |
| `TYP` | smallint |  | Type * |
| `ALTNR` | smallint |  | Alternative number * |
| `ADVANCEPAYM` | float |  | Advance * |
| `TRCURR` | smallint |  | TC type * |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `TRNET` | float |  | Transaction currency amount * |
| `PAYMENTTYPE` | smallint |  | Payment type * |
| `ONLYONEPAYLINE` | smallint |  | Single-line payment plan * |
| `OPSTAT` | smallint |  | Transaction status * |
| `WITHPAYTRANS` | smallint |  | With / without payment? * |
| `PROJECTREF` | int |  | Project reference * |
| `WFLOWCRDREF` | int |  | Workflow card reference * |
| `UPDTRCURR` | smallint |  | Updated transaction currency * |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk (0: Does not affect, 1: Affects) * |
| `POFFERBEGDT` | datetime |  | Quotation start date * |
| `POFFERENDDT` | datetime |  | Quotation end date * |
| `REVISNR` | varchar |  | Quotation revision no. * |
| `LASTREVISION` | smallint |  | Last revision * |
| `CHECKAMOUNT` | smallint |  | Quantity control * |
| `SLSOPPRREF` | int |  | Sales opportunity reference * |
| `SLSACTREF` | int |  | Sales activity reference * |
| `SLSCUSTREF` | int |  | CRM customer reference * |
| `AFFECTRISK` | smallint |  | Affects risk * |
| `TOTALADDTAX` | float |  | Additional tax total * |
| `TOTALEXADDTAX` | float |  | Exempt additional tax total * |
| `APPROVE` | smallint |  | Lock/approval status * |
| `APPROVEDATE` | datetime |  | Lock/approval date * |
| `CHECKPRICE` | smallint |  | Price control * |
| `TRANSFERWITHPAY` | smallint |  | Transfer with payment information * |
| `FCSTATUSREF` | int |  | Slip status reference * |
| `CHECKTOTAL` | smallint |  | Amount control * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `CANTCREDEDUCT` | smallint |  | VAT withholding cannot be applied * |
| `DEDUCTIONPART1` | smallint |  | Numerator of the VAT withholding rate * |
| `DEDUCTIONPART2` | smallint |  | Denominator of the VAT withholding rate * |
| `GLOBALID` | varchar |  | Global identifier * |
| `DEFAULTFICHE` | smallint |  | Default slip * |
| `LEASINGREF` | int |  | Leasing record reference * |
| `CAMPAIGNCODE` | varchar |  | Campaign code * |
| `ADDEXPENSESVAT` | float |  | Additional expense VAT * |
| `TOTALEXPENSESVAT` | float |  | Total expense VAT * |
| `DEVIR` | smallint |  | Carry-forward * |
| `PRINTDATE` | datetime |  | Print date * |
| `DELIVERYCODE` | varchar |  | Delivery code * |
| `EINVOICETYP` | smallint |  | e-invoice (e-Fatura) type * |
| `EINVOICE` | smallint |  | e-invoice (e-Fatura) flag * |
| `PUBLICBNACCREF` | int |  | Public payment bank account reference * |
| `ACCEPTEINVPUBLIC` | smallint |  | Public institution registered as an e-invoice (e-Fatura) user * |
| `INSTEADOFDESP` | smallint |  | Serves as a delivery note * |
| `VATEXCEPTCODE` | varchar |  | VAT exemption code * |
| `VATEXCEPTREASON` | varchar |  | VAT exemption reason * |
| `ATAXEXCEPTCODE` | varchar |  | Additional tax exemption code * |
| `ATAXEXCEPTREASON` | varchar |  | Additional tax exemption reason * |
| `TAXFREECHX` | smallint |  | Tax-free sale flag * |
| `ORGDATE` | datetime |  | Original date * |
| `ACTRENTING` | smallint |  | Rental * |
| `ADDDISCOUNTSVAT` | float |  | Additional discount VAT * |
| `NOTIFYCRDREF` | int |  | Reference of the customer/vendor account to notify * |
| `PAYERID` | varchar |  | Payer institution ID * |
| `PAYERTYPE` | smallint |  | Payer institution type * |
| `COMMITMENT` | smallint |  | Commitment * |
| `CMBEGDATE` | datetime |  | Contract start date * |
| `CMENDDATE` | datetime |  | Contract end date * |
| `CMEXP` | varchar |  | Contract description * |
| `CMTYPE` | smallint |  | Contract type * |
| `CMAMOUNT` | float |  | Contract quantity * |
| `CMTOTAL` | float |  | Contract amount * |
| `CMSHIPPEDAMOUNT` | float |  | Quantity shipped under the contract * |
| `CMSHIPPEDTOTAL` | float |  | Amount shipped under the contract * |
| `CMPAYMENTTOTAL` | float |  | Contract payment total * |
| `CMPRICE` | float |  | Contract price * |
| `CMPAIDTOTAL` | float |  | Contract amount paid * |
| `CMCANDEDUCT` | smallint |  | VAT withholding can be applied to the contract * |
| `CMDEDUCTPART1` | smallint |  | Contract VAT withholding rate (numerator/denominator) 1 * |
| `CMDEDUCTPART2` | smallint |  | Contract VAT withholding rate (numerator/denominator) 2 * |
| `CMVAT` | float |  | Contract VAT rate * |
| `CMDEVIRODEMEBAKIYE` | float |  | Contract carried-forward payment balance * |
| `PAYERMICRO` | smallint |  | Payer micro information * |
| `CONTACTREF` | int |  | Contact person reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](20-is-akisi.md#lg_xxx_wftask) | * |
| `PUBLICBNACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `NOTIFYCRDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_XXX_PURCHOFFERLN

Purchase quotation/contract lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `STOCKREF` | int |  | Material card reference * |
| `ORDFICHEREF` | int |  | Order slip reference * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `LINETYPE` | smallint |  | Line type * |
| `PREVLINEREF` | int |  | Parent material class line reference * |
| `PREVLINENO` | smallint |  | Parent material class line number * |
| `DETLINE` | smallint |  | Detail line * |
| `LINENO_` | smallint |  | Line number * |
| `TRCODE` | smallint |  | Transaction type * |
| `DATE_` | datetime |  | Date * |
| `TIME_` | int |  | Time * |
| `GLOBTRANS` | smallint |  | Discount / expense and promotion lines * |
| `CALCTYPE` | smallint |  | Amount calculation * |
| `CENTERREF` | int |  | Cost center reference * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `VATACCREF` | int |  | VAT G/L account reference * |
| `VATCENTERREF` | int |  | VAT cost center reference * |
| `PRACCREF` | int |  | Promotion account reference * |
| `PRCENTERREF` | int |  | Promotion cost center reference * |
| `PRVATACCREF` | int |  | Promotion VAT G/L account reference * |
| `PRVATCENREF` | int |  | Promotion VAT cost center reference * |
| `PROMREF` | int |  | Promotion card reference * |
| `SPECODE` | varchar |  | Special code * |
| `DELVRYCODE` | varchar |  | Delivery code * |
| `AMOUNT` | float |  | Quantity/amount * |
| `PRICE` | float |  | Price * |
| `TOTAL` | float |  | Total * |
| `SHIPPEDAMOUNT` | float |  | Shipped quantity * |
| `DISCPER` | float |  | Discount percentage * |
| `DISTCOST` | float |  | Cost distributed to the line * |
| `DISTDISC` | float |  | Discount distributed to the line * |
| `DISTEXP` | float |  | Expense distributed to the line * |
| `DISTPROM` | float |  | Promotion distributed to the line * |
| `VAT` | float |  | KDV * |
| `VATAMNT` | float |  | Net VAT amount * |
| `VATMATRAH` | float |  | VAT base * |
| `LINEEXP` | varchar |  | Line description * |
| `UOMREF` | int |  | Unit reference * |
| `USREF` | int |  | Unit set reference * |
| `UINFO1` | float |  | Unit conversion factor 1 * |
| `UINFO2` | float |  | Unit conversion factor 2 * |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) * |
| `VATINC` | smallint |  | VAT included / excluded * |
| `CLOSED` | smallint |  | Closed quotation * |
| `DORESERVE` | smallint |  | Material will be reserved * |
| `INUSE` | smallint |  | In use * |
| `DUEDATE` | datetime |  | Due date * |
| `PRCURR` | smallint |  | Pricing currency type * |
| `PRPRICE` | float |  | Price (pricing currency) * |
| `REPORTRATE` | float |  | RC exchange rate * |
| `BILLEDITEM` | int |  | Material to be invoiced * |
| `PAYDEFREF` | int |  | Payment plan reference * |
| `EXTENREF` | int |  | File extension reference * |
| `CPSTFLAG` | smallint |  | Mixed package line * |
| `SOURCEINDEX` | smallint |  | Warehouse number * |
| `SOURCECOSTGRP` | smallint |  | Source warehouse cost group * |
| `BRANCH` | smallint |  | Division * |
| `DEPARTMENT` | smallint |  | Department * |
| `LINENET` | float |  | Net line total * |
| `SALESMANREF` | int |  | Salesperson reference * |
| `STATUS` | smallint |  | Status * |
| `DREF` | int |  | Distribution template reference * |
| `TRGFLAG` | smallint |  | Trigger flag * |
| `FACTORYNR` | smallint |  | Factory number * |
| `WFSTATUS` | int |  | Workflow status * |
| `NETDISCFLAG` | smallint |  | Net discount line and amount flag * |
| `NETDISCPERC` | float |  | Net discount rate (%) * |
| `NETDISCAMNT` | float |  | Net discount amount * |
| `CONDITIONREF` | int |  | Purchase/sales condition reference * |
| `DISTRESERVED` | float |  | Distribution reserved quantity * |
| `ONVEHICLE` | float |  | In distribution * |
| `CAMPAIGNREFS1 … CAMPAIGNREFS5` | int |  | Campaign card reference (5 fields) * |
| `POINTCAMPREF` | int |  | Campaign points reference * |
| `CAMPPOINT` | float |  | Campaign points * |
| `PROMCLASITEMREF` | int |  | Promotion class reference (from the campaign) * |
| `REASONFORNOTSHP` | smallint |  | Reason it cannot be shipped * |
| `CMPGLINEREF` | int |  | Campaign line reference * |
| `PRRATE` | float |  | Pricing currency exchange rate * |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 * |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 * |
| `CANCELLED` | smallint |  | Canceled * |
| `DEMPEGGEDAMNT` | float |  | Quantity used in demand fulfillment * |
| `TEXTINC` | smallint |  | Has a detailed description * |
| `OFFERREF` | int |  | Quotation reference * |
| `ORDERPARAM` | smallint |  | Order parameter * |
| `ITEMASGREF` | int |  | Material assignment reference * |
| `EXIMAMOUNT` | float |  | Foreign trade quantity * |
| `OFFTRANSREF` | int |  | Quotation line reference * |
| `ORDEREDAMOUNT` | float |  | Ordered quantity * |
| `ORGLOGOID` | varchar |  | Source data center record * |
| `TRCURR` | smallint |  | TC type * |
| `TRRATE` | float |  | Transaction currency exchange rate * |
| `WITHPAYTRANS` | smallint |  | With / without payment? * |
| `PROJECTREF` | int |  | Project reference * |
| `POINTCAMPREFS1` | int |  | Points campaign card reference 1 * |
| `POINTCAMPREFS2` | int |  | Points campaign card reference 2 * |
| `POINTCAMPREFS3` | int |  | Points campaign card reference 3 * |
| `POINTCAMPREFS4` | int |  | Points campaign card reference 4 * |
| `CAMPPOINTS1` | float |  | Campaign points 1 * |
| `CAMPPOINTS2` | float |  | Campaign points 2 * |
| `CAMPPOINTS3` | float |  | Campaign points 3 * |
| `CAMPPOINTS4` | float |  | Campaign points 4 * |
| `CMPGLINEREFS1` | int |  | Campaign line reference 1 * |
| `CMPGLINEREFS2` | int |  | Campaign line reference 2 * |
| `CMPGLINEREFS3` | int |  | Campaign line reference 3 * |
| `CMPGLINEREFS4` | int |  | Campaign line reference 4 * |
| `PRCLISTREF` | int |  | Purchase/sales price card reference * |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk (0: Does not affect, 1: Affects) * |
| `FCTYP` | smallint |  | Slip type * |
| `PURCHOFFNR` | smallint |  | Purchase quotation number * |
| `DEMFICHEREF` | int |  | Demand slip reference * |
| `DEMTRANSREF` | int |  | Demand line reference * |
| `ALTPROMFLAG` | smallint |  | Alternative promotion applied * |
| `VARIANTREF` | int |  | Variant reference * |
| `REFLVATACCREF` | int |  | Reflected VAT G/L account reference * |
| `REFLVATOTHACCREF` | int |  | Reflected VAT offset G/L account reference * |
| `PRIORITY` | smallint |  | Priority * |
| `AFFECTRISK` | smallint |  | Affects risk * |
| `BOMREF` | int |  | Product BOM reference * |
| `BOMREVREF` | int |  | Product BOM revision reference * |
| `ROUTINGREF` | int |  | Production routing reference * |
| `OPERATIONREF` | int |  | Operation reference * |
| `WSREF` | int |  | Workstation reference * |
| `ADDTAXRATE` | float |  | Additional tax rate * |
| `ADDTAXCONVFACT` | float |  | Additional tax conversion factor * |
| `ADDTAXAMOUNT` | float |  | Additional tax amount * |
| `ADDTAXACCREF` | int |  | Additional tax G/L account reference * |
| `ADDTAXCENTERREF` | int |  | Additional tax cost center reference * |
| `ADDTAXAMNTISUPD` | smallint |  | Current additional tax amount * |
| `ADDTAXDISCAMOUNT` | float |  | Additional tax discount amount * |
| `EXADDTAXRATE` | float |  | Exempt additional tax rate * |
| `EXADDTAXCONVF` | float |  | Exempt additional tax conversion factor * |
| `EXADDTAXAMNT` | float |  | Exempt additional tax amount * |
| `EUVATSTATUS` | int |  | EU VAT status * |
| `ADDTAXVATMATRAH` | float |  | Additional tax base * |
| `CAMPPAYDEFREF` | int |  | Campaign payment plan reference * |
| `RPRICE` | float |  | RC unit price * |
| `ORGDUEDATE` | datetime |  | Original delivery date * |
| `ORGAMOUNT` | float |  | Original quantity * |
| `ORGPRICE` | float |  | Original price * |
| `SPECODE2` | varchar |  | Special code 2 * |
| `RESERVEDATE` | datetime |  | Reservation date * |
| `CANDEDUCT` | smallint |  | Apply VAT withholding * |
| `UNDERDEDUCTLIMIT` | smallint |  | Below the VAT withholding limit * |
| `GLOBALID` | varchar |  | Global identifier * |
| `DEDUCTIONPART1` | smallint |  | Numerator of the VAT withholding rate * |
| `DEDUCTIONPART2` | smallint |  | Denominator of the VAT withholding rate * |
| `PARENTLNREF` | int |  | Parent material transaction reference * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `DISTEXPVAT` | float |  | Distributed expense VAT * |
| `SHIPPEDAMNTSUGG` | float |  | Shipped quantity (suggested) * |
| `RESERVEAMOUNT` | float |  | Reserved quantity * |
| `DEDUCTCODE` | varchar |  | VAT withholding code * |
| `BOMTYPE` | smallint |  | BOM type * |
| `DEVIR` | smallint |  | Carry-forward * |
| `FAREGREF` | int |  | Fixed asset record reference * |
| `VATEXCEPTCODE` | varchar |  | VAT exemption code * |
| `VATEXCEPTREASON` | varchar |  | VAT exemption reason * |
| `ATAXEXCEPTCODE` | varchar |  | Additional tax exemption code * |
| `ATAXEXCEPTREASON` | varchar |  | Additional tax exemption reason * |
| `CPACODE` | varchar |  | CPA code * |
| `GTIPCODE` | varchar |  | GTIP code (Turkish customs tariff number) * |
| `PUBLICCOUNTRYREF` | int |  | Country reference * |
| `DISTDISCVAT` | float |  | Distributed discount VAT * |
| `ITMDISC` | smallint |  | Material discount * |
| `ADDTAXREF` | int |  | Additional tax reference * |
| `ADDTAXEFFECTKDV` | smallint |  | Additional tax affects the VAT base * |
| `ADDTAXINLINENET` | smallint |  | Additional tax included in the line net amount * |
| `DRAFTSTOCKNAME` | varchar |  | Draft material name * |
| `DRAFTSTOCKNAME2` | varchar |  | Draft material name 2 * |
| `DRAFTSTOCKNAME3` | varchar |  | Draft material name 3 * |
| `PARENTSTOCKREF` | int |  | Parent material reference * |
| `PURCHOFFCAPTION` | varchar |  | Purchase quotation title * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `PRCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `PRVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `PRVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](19-proje.md#lg_xxx_project) | * |
| `PRCLISTREF` | [`LG_XXX_PRCLIST`](06-satis-ve-fiyat.md#lg_xxx_prclist) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `REFLVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLVATOTHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `CAMPPAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme.md#lg_xxx_payplans) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](14-sabit-kiymet.md#lg_xxx_faregist) | * |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](18-vergi-ve-beyanname.md#lg_xxx_addtax) | * |
