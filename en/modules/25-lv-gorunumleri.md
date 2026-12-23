# LV Views

[← Home](../README.md) · [Türkçe](../../moduller/25-lv-gorunumleri.md) · 33 tables

| Table | Description |
|---|---|
| [`LV_XXX_XX_STINVTOT`](#lv_xxx_xx_stinvtot) | Material totals by warehouse and date. Sum `ONHAND` for the physical stock; `INVENNO = -1` is the total of all warehouses. Replaced the old `LG_XXX_XX_STINVTOT` table |
| [`LV_XXX_XX_GNTOTST`](#lv_xxx_xx_gntotst) | Current material totals by warehouse (not broken down by date). The current stock is in `ONHAND`; `INVENNO = -1` is the total of all warehouses |
| [`LV_XXX_XX_STINVENS`](#lv_xxx_xx_stinvens) | Sales and purchase totals of the material by warehouse and month. Replaced the old `LG_XXX_XX_STINVENS` table |
| [`LV_XXX_XX_VRNTINVTOT`](#lv_xxx_xx_vrntinvtot) | Material variant totals by warehouse and date. Replaced the old `LG_XXX_XX_VRNTINVTOT` table |
| [`LV_XXX_XX_VRNTINVENS`](#lv_xxx_xx_vrntinvens) | Sales and purchase totals of the material variant by warehouse and month. Replaced the old `LG_XXX_XX_VRNTINVENS` table |
| [`LV_XXX_XX_GNTOTVRNT`](#lv_xxx_xx_gntotvrnt) | Current material variant totals by warehouse (not broken down by date) ‡ |
| [`LV_XXX_XX_GNTOTCL`](#lv_xxx_xx_gntotcl) | Total debit and credit of the customer/vendor account. The balance is `DEBIT - CREDIT`; read the row with `TOTTYP = 1` for the account's own turnover. Replaced the old `LG_XXX_XX_GNTOTCL` table |
| [`LV_XXX_XX_CLTOTFIL`](#lv_xxx_xx_cltotfil) | Monthly debit and credit totals of the customer/vendor account. Replaced the old `LG_XXX_XX_CLTOTFIL` table |
| [`LV_XXX_XX_CLTOTFILV1`](#lv_xxx_xx_cltotfilv1) | Debit and credit totals of the customer/vendor account by month, division and department |
| [`LV_XXX_XX_EMUHTOT`](#lv_xxx_xx_emuhtot) | Monthly debit and credit totals of G/L accounts; the trial balance is read from this view |
| [`LV_XXX_XX_SRVNUMS`](#lv_xxx_xx_srvnums) | Period totals of service cards. Replaced the old `LG_XXX_XX_SRVNUMS` table |
| [`LV_XXX_XX_SRVTOT`](#lv_xxx_xx_srvtot) | Monthly totals of service cards. Replaced the old `LG_XXX_XX_SRVTOT` table |
| [`LV_XXX_XX_CLEKSTRE`](#lv_xxx_xx_clekstre) | Customer/vendor account statement: transactions split into debit and credit columns ‡ |
| [`LV_XXX_CCARD`](#lv_xxx_ccard) | Customer/vendor account cards with Turkish column names ‡ |
| [`LV_XXX_XX_TRDGRP`](#lv_xxx_xx_trdgrp) | Debit, credit and balance of customer/vendor accounts with their trading group ‡ |
| [`LV_XXX_XX_CLACC_TRX`](#lv_xxx_xx_clacc_trx) | Customer/vendor account transactions with division, due date, salesperson and currency details ‡ |
| [`LV_XXX_XX_BACC_TRX`](#lv_xxx_xx_bacc_trx) | Bank account transactions with bank, account and customer/vendor details ‡ |
| [`LV_XXX_XX_CSH_TRX`](#lv_xxx_xx_csh_trx) | Cash desk transactions with cash desk, division and currency details ‡ |
| [`LV_XXX_XX_CSCARD_TRX`](#lv_xxx_xx_cscard_trx) | Check and note transactions with status, slip and due date details ‡ |
| [`LV_XXX_XX_GLACC_TRX`](#lv_xxx_xx_glacc_trx) | G/L slip lines with account, cost center and project details ‡ |
| [`LV_XXX_XX_GLACCTOT_TRX`](#lv_xxx_xx_glacctot_trx) | Balances of G/L accounts by division and month ‡ |
| [`LV_XXX_ITEMS`](#lv_xxx_items) | Material card with material class, unit set and unit details ‡ |
| [`LV_XXX_XX_ITEMS_TRX`](#lv_xxx_xx_items_trx) | Material transactions with warehouse, customer/vendor, material and cost details ‡ |
| [`LV_XXX_XX_ORDERS_TRX`](#lv_xxx_xx_orders_trx) | Order lines with pending and shipped quantities, customer/vendor and material details ‡ |
| [`LV_XXX_XX_SALES_INV_TRX`](#lv_xxx_xx_sales_inv_trx) | Sales invoice lines with customer/vendor, material, salesperson and cost details ‡ |
| [`LV_XXX_XX_PURCHASE_INV_TRX`](#lv_xxx_xx_purchase_inv_trx) | Purchase invoice lines with customer/vendor, material and import details ‡ |
| [`LV_XXX_ORDER_ITEMS`](#lv_xxx_order_items) | Material lines of orders with fields from the linked cards and slips ‡ |
| [`LV_XXX_ORDER_SERVICE`](#lv_xxx_order_service) | Service lines of orders with fields from the linked cards and slips ‡ |
| [`LV_XXX_SALES_ITEMS`](#lv_xxx_sales_items) | Material transaction lines with fields from the linked material, delivery note, invoice and customer/vendor account ‡ |
| [`LV_XXX_SALES_ITEMS_TOTAL`](#lv_xxx_sales_items_total) | Material transaction totals by material class, invoice type and time ‡ |
| [`LV_XXX_SALES_SERVICE`](#lv_xxx_sales_service) | Service transaction lines with fields from the linked service card, invoice and customer/vendor account ‡ |
| [`LV_XXX_SALES_SERVICE_TOTAL`](#lv_xxx_sales_service_total) | Service transaction totals by service card, invoice type and time ‡ |
| [`LV_XXX_XX_MULTIADDTAXLN`](#lv_xxx_xx_multiaddtaxln) | Amounts of multiple additional taxes applied to slip lines ‡ |

## LV_XXX_XX_STINVTOT

Material totals by warehouse and date. Sum `ONHAND` for the physical stock; `INVENNO = -1` is the total of all warehouses. Replaced the old `LG_XXX_XX_STINVTOT` table

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `STOCKREF` | int |  | Material card reference |
| `INVENNO` | int |  | Warehouse number (-1: all warehouses) |
| `DATE_` | datetime |  | Date (cumulative total) |
| `PLNPRODIN` | float |  | Planned (receipts from production) ‡ |
| `PLNPRODOUT` | float |  | Planned consumption/scrap ‡ |
| `PLNOTHERIN` | float |  | Planned (other receipts) ‡ |
| `PLNOTHEROUT` | float |  | Planned (other issues) ‡ |
| `PLNWHOUSEIN` | float |  | Planned (receipts from warehouse) ‡ |
| `PLNWHOUSEOUT` | float |  | Planned (issues from warehouse) ‡ |
| `TEMPIN` | float |  | Consignment receipts ‡ |
| `TEMPOUT` | float |  | Consignment issues ‡ |
| `RESERVED` | float |  | Reserved quantity ‡ |
| `ACTPORDER` | float |  | Purchase orders placed ‡ |
| `RECEIVED` | float |  | Purchase orders received ‡ |
| `ACTPRODIN` | float |  | Actual receipts from production ‡ |
| `ACTOTHERIN` | float |  | Actual other receipts ‡ |
| `ACTSORDER` | float |  | Sales orders received ‡ |
| `SHIPPED` | float |  | Sales orders shipped ‡ |
| `ACTWASTE` | float |  | Actual consumption/scrap ‡ |
| `ACTOTHEROUT` | float |  | Actual other issues ‡ |
| `TRANSFERRED` | float |  | Opening balance amount ‡ |
| `AVGVALUE` | float |  | Average value ‡ |
| `AVGCURRVAL` | float |  | Average value (reporting currency) ‡ |
| `PURAMNT` | float |  | Purchase quantity ‡ |
| `PURCASH` | float |  | Purchase amount ‡ |
| `PURCURR` | float |  | Purchase amount (RC) ‡ |
| `SALAMNT` | float |  | Sales quantity ‡ |
| `SALCASH` | float |  | Sales amount ‡ |
| `SALCURR` | float |  | Sales amount (RC) ‡ |
| `LASTTRDATE` | datetime |  | Last transaction date ‡ |
| `ONHAND` | float |  | On hand |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts ‡ |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues ‡ |
| `COUNTADD` | float |  | Count surplus ‡ |
| `COUNTDEC` | float |  | Count shortage ‡ |
| `DISTRESERVED` | float |  | Distribution reserved quantity ‡ |
| `ONVEHICLE` | float |  | In distribution ‡ |
| `VARIANTREF` | int |  | Material variant reference ‡ |
| `INVENCOSTGRP` | int |  | Warehouse cost group ‡ |
| `MEETPLANIN` | int |  | Planned receipts that meet demand ‡ |
| `PLNRSRVPRODIN` | float |  | Planned reserved production receipt ‡ |
| `PLNRSRVPRODOUT` | float |  | Planned reserved production issue ‡ |
| `PLNRSRVWHOUSEIN` | float |  | Planned reserved warehouse receipt ‡ |
| `PLNRSRVWHOUSEOUT` | float |  | Planned reserved warehouse issue ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |

## LV_XXX_XX_GNTOTST

Current material totals by warehouse (not broken down by date). The current stock is in `ONHAND`; `INVENNO = -1` is the total of all warehouses

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `STOCKREF` | int |  | Material card reference |
| `INVENNO` | int |  | Warehouse number (-1: all warehouses) |
| `PLNPRODIN` | float |  | Planned (receipts from production) ‡ |
| `PLNPRODOUT` | float |  | Planned consumption/scrap ‡ |
| `PLNOTHERIN` | float |  | Planned (other receipts) ‡ |
| `PLNOTHEROUT` | float |  | Planned (other issues) ‡ |
| `PLNWHOUSEIN` | float |  | Planned (receipts from warehouse) ‡ |
| `PLNWHOUSEOUT` | float |  | Planned (issues from warehouse) ‡ |
| `TEMPIN` | float |  | Consignment receipts ‡ |
| `TEMPOUT` | float |  | Consignment issues ‡ |
| `RESERVED` | float |  | Reserved quantity |
| `ACTPORDER` | float |  | Purchase orders placed ‡ |
| `RECEIVED` | float |  | Purchase orders received ‡ |
| `ACTPRODIN` | float |  | Actual receipts from production ‡ |
| `ACTOTHERIN` | float |  | Actual other receipts ‡ |
| `ACTSORDER` | float |  | Sales orders received ‡ |
| `SHIPPED` | float |  | Sales orders shipped ‡ |
| `ACTWASTE` | float |  | Actual consumption/scrap ‡ |
| `ACTOTHEROUT` | float |  | Actual other issues ‡ |
| `TRANSFERRED` | float |  | Opening balance amount ‡ |
| `AVGVALUE` | float |  | Average value ‡ |
| `AVGCURRVAL` | float |  | Average value (reporting currency) ‡ |
| `PURAMNT` | float |  | Purchase quantity |
| `PURCASH` | float |  | Purchase amount |
| `PURCURR` | float |  | Purchase amount (RC) ‡ |
| `SALAMNT` | float |  | Sales quantity |
| `SALCASH` | float |  | Sales amount |
| `SALCURR` | float |  | Sales amount (RC) ‡ |
| `LASTTRDATE` | datetime |  | Last transaction date ‡ |
| `ONHAND` | float |  | On hand |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts ‡ |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues ‡ |
| `COUNTADD` | float |  | Count surplus ‡ |
| `COUNTDEC` | float |  | Count shortage ‡ |
| `DISTRESERVED` | float |  | Distribution reserved quantity ‡ |
| `ONVEHICLE` | float |  | In distribution ‡ |
| `VARIANTREF` | int |  | Variant reference ‡ |
| `PLNRSRVPRODIN` | float |  | Planned reservation (receipt from production) ‡ |
| `PLNRSRVPRODOUT` | float |  | Planned reservation (issue to production) ‡ |
| `PLNRSRVWHOUSEIN` | float |  | Planned reservation (warehouse receipt) ‡ |
| `PLNRSRVWHOUSEOUT` | float |  | Planned reservation (warehouse issue) ‡ |
| `VIRTUALINVEN` | smallint |  | Virtual warehouse information ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |

## LV_XXX_XX_STINVENS

Sales and purchase totals of the material by warehouse and month. Replaced the old `LG_XXX_XX_STINVENS` table

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `STOCKREF` | int |  | Material reference ITEMS ‡ |
| `INVENNO` | int |  | Warehouse number ‡ |
| `MONTH_` | int |  | Month ‡ |
| `SALES_AMOUNT` | float |  | Sales quantity ‡ |
| `SALES_CASHAMNT` | float |  | Sales amount ‡ |
| `SALES_CURRAMNT` | float |  | Sales amount (RC) ‡ |
| `SALES_VATAMNT` | float |  | Sales VAT amount ‡ |
| `SALES_DISCAMNT` | float |  | Sales discount amount ‡ |
| `SALES_RETAMNT` | float |  | Sales return amount ‡ |
| `PURCHASES_AMOUNT` | float |  | Purchase quantity ‡ |
| `PURCHASES_CASHAMNT` | float |  | Purchase amount ‡ |
| `PURCHASES_CURRAMNT` | float |  | Purchase amount (RC) ‡ |
| `PURCHASES_VATAMNT` | float |  | Purchase VAT amount ‡ |
| `PURCHASES_DISCAMNT` | float |  | Purchase discount amount ‡ |
| `PURCHASES_RETAMNT` | float |  | Purchase return amount ‡ |
| `YEAR_` | int |  | Year ‡ |
| `VARIANTREF` | int |  | Material variant reference ‡ |
| `MTRLINC` | int |  | Contains the material ‡ |
| `VIRTUALINVEN` | smallint |  | Virtual warehouse information ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |

## LV_XXX_XX_VRNTINVTOT

Material variant totals by warehouse and date. Replaced the old `LG_XXX_XX_VRNTINVTOT` table

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `STOCKREF` | int |  | Material card reference |
| `INVENNO` | int |  | Warehouse number |
| `DATE_` | datetime |  | Date ‡ |
| `PLNPRODIN` | float |  | Planned (receipts from production) ‡ |
| `PLNPRODOUT` | float |  | Planned consumption/scrap ‡ |
| `PLNOTHERIN` | float |  | Planned (other receipts) ‡ |
| `PLNOTHEROUT` | float |  | Planned (other issues) ‡ |
| `PLNWHOUSEIN` | float |  | Planned (receipts from warehouse) ‡ |
| `PLNWHOUSEOUT` | float |  | Planned (issues from warehouse) ‡ |
| `TEMPIN` | float |  | Consignment receipts ‡ |
| `TEMPOUT` | float |  | Consignment issues ‡ |
| `RESERVED` | float |  | Reserved quantity ‡ |
| `ACTPORDER` | float |  | Purchase orders placed ‡ |
| `RECEIVED` | float |  | Purchase orders received ‡ |
| `ACTPRODIN` | float |  | Actual receipts from production ‡ |
| `ACTOTHERIN` | float |  | Actual other receipts ‡ |
| `ACTSORDER` | float |  | Sales orders received ‡ |
| `SHIPPED` | float |  | Sales orders shipped ‡ |
| `ACTWASTE` | float |  | Actual consumption/scrap ‡ |
| `ACTOTHEROUT` | float |  | Actual other issues ‡ |
| `TRANSFERRED` | float |  | Opening balance amount ‡ |
| `AVGVALUE` | float |  | Average value ‡ |
| `AVGCURRVAL` | float |  | Average value (reporting currency) ‡ |
| `PURAMNT` | float |  | Purchase quantity ‡ |
| `PURCASH` | float |  | Purchase amount ‡ |
| `PURCURR` | float |  | Purchase amount (RC) ‡ |
| `SALAMNT` | float |  | Sales quantity ‡ |
| `SALCASH` | float |  | Sales amount ‡ |
| `SALCURR` | float |  | Sales amount (RC) ‡ |
| `LASTTRDATE` | datetime |  | Last transaction date ‡ |
| `ONHAND` | float |  | On hand |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts ‡ |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues ‡ |
| `COUNTADD` | float |  | Count surplus ‡ |
| `COUNTDEC` | float |  | Count shortage ‡ |
| `DISTRESERVED` | float |  | Distribution reserved quantity ‡ |
| `ONVEHICLE` | float |  | In distribution ‡ |
| `VARIANTREF` | int |  | Variant reference |
| `INVENCOSTGRP` | int |  | Warehouse cost group ‡ |
| `MEETPLANIN` | int |  | Fulfill from planned receipts ‡ |
| `PLNRSRVPRODIN` | float |  | Planned reservation (receipt from production) ‡ |
| `PLNRSRVPRODOUT` | float |  | Planned reservation (issue to production) ‡ |
| `PLNRSRVWHOUSEIN` | float |  | Planned reservation (warehouse receipt) ‡ |
| `PLNRSRVWHOUSEOUT` | float |  | Planned reservation (warehouse issue) ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |

## LV_XXX_XX_VRNTINVENS

Sales and purchase totals of the material variant by warehouse and month. Replaced the old `LG_XXX_XX_VRNTINVENS` table

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `STOCKREF` | int |  | Material card reference ‡ |
| `INVENNO` | int |  | Warehouse number ‡ |
| `MONTH_` | int |  | Month ‡ |
| `SALES_AMOUNT` | float |  | Sales quantity ‡ |
| `SALES_CASHAMNT` | float |  | Sales amount ‡ |
| `SALES_CURRAMNT` | float |  | Sales amount (RC) ‡ |
| `SALES_VATAMNT` | float |  | Sales VAT amount ‡ |
| `SALES_DISCAMNT` | float |  | Sales discount amount ‡ |
| `SALES_RETAMNT` | float |  | Sales return quantity ‡ |
| `PURCHASES_AMOUNT` | float |  | Purchase quantity ‡ |
| `PURCHASES_CASHAMNT` | float |  | Purchase amount ‡ |
| `PURCHASES_CURRAMNT` | float |  | Purchase amount (RC) ‡ |
| `PURCHASES_VATAMNT` | float |  | Purchase VAT amount ‡ |
| `PURCHASES_DISCAMNT` | float |  | Purchase discount amount ‡ |
| `PURCHASES_RETAMNT` | float |  | Purchase return quantity ‡ |
| `YEAR_` | int |  | Year ‡ |
| `VARIANTREF` | int |  | Variant reference ‡ |
| `MTRLINC` | int |  | Contains the material ‡ |
| `VIRTUALINVEN` | smallint |  | Virtual warehouse ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |

## LV_XXX_XX_GNTOTVRNT

Current material variant totals by warehouse (not broken down by date) ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `STOCKREF` | int |  | Material card reference ‡ |
| `INVENNO` | int |  | Warehouse number ‡ |
| `PLNPRODIN` | float |  | Planned (receipts from production) ‡ |
| `PLNPRODOUT` | float |  | Planned consumption/scrap ‡ |
| `PLNOTHERIN` | float |  | Planned (other receipts) ‡ |
| `PLNOTHEROUT` | float |  | Planned (other issues) ‡ |
| `PLNWHOUSEIN` | float |  | Planned (receipts from warehouse) ‡ |
| `PLNWHOUSEOUT` | float |  | Planned (issues from warehouse) ‡ |
| `TEMPIN` | float |  | Consignment receipts ‡ |
| `TEMPOUT` | float |  | Consignment issues ‡ |
| `RESERVED` | float |  | Reserved quantity ‡ |
| `ACTPORDER` | float |  | Purchase orders placed ‡ |
| `RECEIVED` | float |  | Purchase orders received ‡ |
| `ACTPRODIN` | float |  | Actual receipts from production ‡ |
| `ACTOTHERIN` | float |  | Actual other receipts ‡ |
| `ACTSORDER` | float |  | Sales orders received ‡ |
| `SHIPPED` | float |  | Sales orders shipped ‡ |
| `ACTWASTE` | float |  | Actual consumption/scrap ‡ |
| `ACTOTHEROUT` | float |  | Actual other issues ‡ |
| `TRANSFERRED` | float |  | Opening balance amount ‡ |
| `AVGVALUE` | float |  | Average value ‡ |
| `AVGCURRVAL` | float |  | Average value (reporting currency) ‡ |
| `PURAMNT` | float |  | Purchase quantity ‡ |
| `PURCASH` | float |  | Purchase amount ‡ |
| `PURCURR` | float |  | Purchase amount (RC) ‡ |
| `SALAMNT` | float |  | Sales quantity ‡ |
| `SALCASH` | float |  | Sales amount ‡ |
| `SALCURR` | float |  | Sales amount (RC) ‡ |
| `LASTTRDATE` | datetime |  | Last transaction date ‡ |
| `ONHAND` | float |  | On hand ‡ |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts ‡ |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues ‡ |
| `COUNTADD` | float |  | Count surplus ‡ |
| `COUNTDEC` | float |  | Count shortage ‡ |
| `DISTRESERVED` | float |  | Distribution reserved quantity ‡ |
| `ONVEHICLE` | float |  | In distribution ‡ |
| `VARIANTREF` | int |  | Variant reference ‡ |
| `PLNRSRVPRODIN` | float |  | Planned reservation (receipt from production) ‡ |
| `PLNRSRVPRODOUT` | float |  | Planned reservation (issue to production) ‡ |
| `PLNRSRVWHOUSEIN` | float |  | Planned reservation (warehouse receipt) ‡ |
| `PLNRSRVWHOUSEOUT` | float |  | Planned reservation (warehouse issue) ‡ |
| `VIRTUALINVEN` | smallint |  | Virtual warehouse information ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) |  |

## LV_XXX_XX_GNTOTCL

Total debit and credit of the customer/vendor account. The balance is `DEBIT - CREDIT`; read the row with `TOTTYP = 1` for the account's own turnover. Replaced the old `LG_XXX_XX_GNTOTCL` table

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `CARDREF` | int |  | Customer card reference ‡ |
| `TOTTYP` | int |  | Customer/vendor account total type ‡ |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `BRANCH` | smallint |  | Division ‡ |
| `DEPARTMENT` | smallint |  | Department ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LV_XXX_XX_CLTOTFIL

Monthly debit and credit totals of the customer/vendor account. Replaced the old `LG_XXX_XX_CLTOTFIL` table

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `CARDREF` | int |  | Customer card reference ‡ |
| `TOTTYP` | int |  | Customer/vendor account total type ‡ |
| `MONTH_` | int |  | Month ‡ |
| `DEBIT` | float |  | Debit ‡ |
| `CREDIT` | float |  | Credit ‡ |
| `YEAR_` | smallint |  | Year ‡ |
| `BRANCH` | smallint |  | Division number ‡ |
| `DEPARTMENT` | smallint |  | Department number ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LV_XXX_XX_CLTOTFILV1

Debit and credit totals of the customer/vendor account by month, division and department

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CARDREF` | int |  | Card reference ‡ |
| `MONTH_` | int |  | Month ‡ |
| `YEAR_` | smallint |  | Year ‡ |
| `BRANCH` | smallint |  | Division number ‡ |
| `DEPARTMENT` | smallint |  | Department number ‡ |
| `DEBIT` | float |  | Debit total ‡ |
| `DEBIT_RC` | float |  | Debit total (reporting currency) ‡ |
| `CREDIT` | float |  | Credit total ‡ |
| `CREDIT_RC` | float |  | Credit total (reporting currency) ‡ |
| `TRN_CNT_BIG` | bigint |  | Number of transactions included in the total ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LV_XXX_XX_EMUHTOT

Monthly debit and credit totals of G/L accounts; the trial balance is read from this view

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `ACCOUNTREF` | int |  | G/L account reference |
| `TRANCOUNT` | int |  | Number of transactions ‡ |
| `TOTTYPE` | int |  | Total type (1: G/L total in TL, 2: G/L total in foreign currency, 3: G/L total in units, 4: Cost center total in TL, 5: Cost center total in foreign currency) |
| `MONTH_` | int |  | Month ‡ |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `DEBITREM` | int |  | Debit balance ‡ |
| `CREDITREM` | int |  | Credit balance ‡ |
| `DEBITINFL` | int |  | Inflation debit total ‡ |
| `CREDITINFL` | int |  | Inflation credit total ‡ |
| `YEAR_` | int |  | Year |
| `BRANCH` | smallint |  | Division number ‡ |
| `DEPARTMENT` | smallint |  | Department number ‡ |
| `DEBITRESRV` | float |  | Reserved debit total ‡ |
| `CREDITRESRV` | float |  | Reserved credit total ‡ |
| `CURRTYP` | int |  | Currency type ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |

## LV_XXX_XX_SRVNUMS

Period totals of service cards. Replaced the old `LG_XXX_XX_SRVNUMS` table

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `CARDREF` | int |  | Service card reference ‡ |
| `INVENNO` | int |  | Warehouse number ‡ |
| `DURATION` | int |  | Duration ‡ |
| `ORDERED` | float |  | Purchase order quantity ‡ |
| `SHIPPED` | float |  | Shipped quantity ‡ |
| `LASTTRDATE` | datetime |  | Last transaction date ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) |  |

## LV_XXX_XX_SRVTOT

Monthly totals of service cards. Replaced the old `LG_XXX_XX_SRVTOT` table

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `CARDREF` | int |  | Service card SRVCARD ‡ |
| `INVENNO` | int |  | Warehouse number ‡ |
| `MONTH_` | int |  | Month ‡ |
| `TOTALS_AMOUNT` | float |  | Quantity of services received / provided ‡ |
| `TOTALS_CASHAMNT` | float |  | Total (TRL) ‡ |
| `TOTALS_CURRAMNT` | float |  | Total (RC) ‡ |
| `TOTALS_VATAMNT` | int |  | Total VAT amount ‡ |
| `TOTALS_DISCAMNT` | int |  | Total discount amount ‡ |
| `TOTALS_RETAMNT` | int |  | Total return amount ‡ |
| `YEAR_` | int |  | Year ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) |  |

## LV_XXX_XX_CLEKSTRE

Customer/vendor account statement: transactions split into debit and credit columns ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `CLIENTREF` | int |  | Customer/vendor account reference ‡ |
| `SOURCEFREF` | int |  | Source slip reference ‡ |
| `DATE_` | datetime |  | Date ‡ |
| `TRANNO` | varchar | 17 | Transaction number ‡ |
| `TRCODE` | smallint |  | Transaction type ‡ |
| `LINEEXP` | varchar | 251 | Line description ‡ |
| `MODULENR` | smallint |  | Number of the module the transaction came from ‡ |
| `FTIME` | int |  | Slip time (encoded number) ‡ |
| `AMOUNT` | float |  | Amount ‡ |
| `CYPHCODE` | varchar | 11 | Authorization code ‡ |
| `DEBIT` | float |  | Debit total ‡ |
| `CREDIT` | float |  | Credit total ‡ |
| `TRCURR` | smallint |  | Transaction currency type ‡ |
| `TRNET` | float |  | Transaction currency amount ‡ |
| `DOCODE` | varchar | 33 | Document number ‡ |
| `CANCELLED` | smallint |  | Cancellation status (0: Valid, 1: Canceled) ‡ |
| `PAIDINCASH` | smallint |  | Paid in cash ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LV_XXX_CCARD

Customer/vendor account cards with Turkish column names ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `KULLANIM_DURUMU` | varchar | 50 | Usage status ‡ |
| `KART_TURU` | varchar | 50 | Card type ‡ |
| `CARI_HESAP_KODU` | varchar | 17 | Customer/vendor account code ‡ |
| `CARI_HESAP_UNVANI` | varchar | 201 | Customer/vendor account title ‡ |
| `OZEL_KOD` | varchar | 11 | Special code ‡ |
| `YETKI_KODU` | varchar | 11 | Authorization code ‡ |
| `ADRES` | varchar | 403 | Address ‡ |
| `ILCE_KODU` | varchar | 13 | District code ‡ |
| `ILCE_ACIKLAMASI` | varchar | 51 | District name ‡ |
| `SEMT_KODU` | varchar | 13 | Neighborhood code ‡ |
| `SEMT_ACIKLAMASI` | varchar | 51 | Neighborhood name ‡ |
| `IL_KODU` | varchar | 13 | Province code ‡ |
| `IL_ACIKLAMASI` | varchar | 21 | Province name ‡ |
| `ULKE_KODU` | varchar | 13 | Country code ‡ |
| `ULKE_ACIKLAMASI` | varchar | 41 | Country name ‡ |
| `POSTA_KODU` | varchar | 11 | Postal code ‡ |
| `TELEFON_ALAN_KODU_1` | varchar | 9 | Phone area code 1 ‡ |
| `TELEFON_NUMARASI_1` | varchar | 51 | Phone number 1 ‡ |
| `TELEFON_ALAN_KODU_2` | varchar | 9 | Phone area code 2 ‡ |
| `TELEFON_NUMARASI_2` | varchar | 51 | Phone number 2 ‡ |
| `FAX_ALAN_KODU` | varchar | 9 | Fax area code ‡ |
| `FAKS_NUMARASI` | varchar | 51 | Fax number ‡ |
| `VERGI_NUMARASI` | varchar | 16 | Tax number ‡ |
| `VERGI_DAIRESI` | varchar | 31 | Tax office ‡ |
| `ILGILI` | varchar | 41 | Contact person ‡ |
| `INDIRIM_YUZDESI` | float |  | Discount percentage ‡ |
| `E_POSTA` | varchar | 251 | E-mail address ‡ |
| `WEB_ADRESI` | varchar | 101 | Website address ‡ |
| `E_POSTA_ADRESI_IHTAR` | varchar | 251 | E-mail address for reminders ‡ |
| `IHTAR_FAX_NUMARASI` | varchar | 16 | Fax number for reminders ‡ |
| `ENGELLENMIS` | varchar | 50 | Blocked ‡ |
| `BANKA_SUBE_NUMARASI_1` | varchar | 17 | Bank branch number 1 ‡ |
| `BANKA_SUBE_NUMARASI_2` | varchar | 17 | Bank branch number 2 ‡ |
| `BANKA_SUBE_NUMARASI_3` | varchar | 17 | Bank branch number 3 ‡ |
| `BANKA_SUBE_NUMARASI_4` | varchar | 17 | Bank branch number 4 ‡ |
| `BANKA_SUBE_NUMARASI_5` | varchar | 17 | Bank branch number 5 ‡ |
| `BANKA_SUBE_NUMARASI_6` | varchar | 17 | Bank branch number 6 ‡ |
| `BANKA_SUBE_NUMARASI_7` | varchar | 17 | Bank branch number 7 ‡ |
| `BANKA_HESABI_NUMARASI_1` | varchar | 51 | Bank account number 1 ‡ |
| `BANKA_HESABI_NUMARASI_2` | varchar | 51 | Bank account number 2 ‡ |
| `BANKA_HESABI_NUMARASI_3` | varchar | 51 | Bank account number 3 ‡ |
| `BANKA_HESABI_NUMARASI_4` | varchar | 51 | Bank account number 4 ‡ |
| `BANKA_HESABI_NUMARASI_5` | varchar | 51 | Bank account number 5 ‡ |
| `BANKA_HESABI_NUMARASI_6` | varchar | 51 | Bank account number 6 ‡ |
| `BANKA_HESABI_NUMARASI_7` | varchar | 51 | Bank account number 7 ‡ |
| `TASIYICI_KODU` | varchar | 13 | Carrier code ‡ |
| `OLUSTURAN` | smallint |  | Created by ‡ |
| `OLUSTURULMA_TARIHI` | datetime |  | Creation date ‡ |
| `DEGISTIREN` | smallint |  | Changed by ‡ |
| `DEGISTIRILME_TARIHI` | datetime |  | Modification date ‡ |
| `BORC_IZLEME` | varchar | 50 | Debt tracking ‡ |
| `VERGI_DAIRESI_KODU` | varchar | 31 | Tax office code ‡ |
| `SIP_FORMU_GONDERIMI_MAIL` | varchar | 251 | Order form delivery (e-mail) ‡ |
| `SIP_FORMU_GONDERIMI_FAKS` | varchar | 16 | Order form delivery (fax) ‡ |
| `IRS_FORM_GONDERIMI_MAIL` | varchar | 251 | Delivery note form delivery (e-mail) ‡ |
| `IRS_FORM_GONDERIMI_FAKS` | varchar | 16 | Delivery note form delivery (fax) ‡ |
| `FATURA_GONDERIMI_MAIL` | varchar | 251 | Invoice delivery (e-mail) ‡ |
| `FATURA_GONDERIMI_FAKS` | varchar | 16 | Invoice delivery (fax) ‡ |
| `SIPARIS_SIKLIGI_GUN` | smallint |  | Order frequency (days) ‡ |
| `SIPARIS_GUNLERI` | smallint |  | Order days ‡ |
| `FATURA_BASIM_SAYISI` | smallint |  | Number of invoice copies printed ‡ |
| `PARCALI_SIPARIS_TESLIMATI` | varchar | 50 | Partial order delivery ‡ |
| `SATINALMA_ISLEM_KULLANIMI` | varchar | 50 | Use in purchase transactions ‡ |
| `SATIS_ISLEM_KULLANIMI` | varchar | 50 | Use in sales transactions ‡ |
| `ITHALAT_ISLEM_KULLANIMI` | varchar | 50 | Use in import transactions ‡ |
| `IHRACAT_ISLEM_KULLANIMI` | varchar | 50 | Use in export transactions ‡ |
| `FINANS_ISLEM_KULLANIMI` | varchar | 50 | Use in finance transactions ‡ |
| `OZEL_KOD_2` | varchar | 11 | Special code 2 ‡ |
| `OZEL_KOD_3` | varchar | 11 | Special code 3 ‡ |
| `OZEL_KOD_4` | varchar | 11 | Special code 4 ‡ |
| `OZEL_KOD_5` | varchar | 11 | Special code 5 ‡ |
| `BANKA_HESAP_ADI_1` | varchar | 51 | Bank account name 1 ‡ |
| `BANKA_HESAP_ADI_2` | varchar | 51 | Bank account name 2 ‡ |
| `BANKA_HESAP_ADI_3` | varchar | 51 | Bank account name 3 ‡ |
| `BANKA_HESAP_ADI_4` | varchar | 51 | Bank account name 4 ‡ |
| `BANKA_HESAP_ADI_5` | varchar | 51 | Bank account name 5 ‡ |
| `BANKA_HESAP_ADI_6` | varchar | 51 | Bank account name 6 ‡ |
| `BANKA_HESAP_ADI_7` | varchar | 51 | Bank account name 7 ‡ |
| `BANKA_IBAN_1` | varchar | 51 | Bank IBAN 1 ‡ |
| `BANKA_IBAN_2` | varchar | 51 | Bank IBAN 2 ‡ |
| `BANKA_IBAN_3` | varchar | 51 | Bank IBAN 3 ‡ |
| `BANKA_IBAN_4` | varchar | 51 | Bank IBAN 4 ‡ |
| `BANKA_IBAN_5` | varchar | 51 | Bank IBAN 5 ‡ |
| `BANKA_IBAN_6` | varchar | 51 | Bank IBAN 6 ‡ |
| `BANKA_IBAN_7` | varchar | 51 | Bank IBAN 7 ‡ |
| `TCKIMLIK` | varchar | 16 | Turkish national ID number ‡ |
| `SAHIS_SIRKETI` | varchar | 50 | Sole proprietorship ‡ |
| `BANKA_BI_KODU_1` | varchar | 25 | Bank BIC code 1 ‡ |
| `BANKA_BI_KODU_2` | varchar | 25 | Bank BIC code 2 ‡ |
| `BANKA_BI_KODU_3` | varchar | 25 | Bank BIC code 3 ‡ |
| `BANKA_BI_KODU_4` | varchar | 25 | Bank BIC code 4 ‡ |
| `BANKA_BI_KODU_5` | varchar | 25 | Bank BIC code 5 ‡ |
| `BANKA_BI_KODU_6` | varchar | 25 | Bank BIC code 6 ‡ |
| `BANKA_BI_KODU_7` | varchar | 25 | Bank BIC code 7 ‡ |
| `GECMIS_DONEM_KULLANIM_DURUM` | varchar | 50 | Usage status in past periods ‡ |
| `E_FATURA_MUKELLEFI` | varchar | 50 | Registered for e-invoice (e-Fatura) ‡ |
| `E_FATURA_SENARYOSU` | varchar | 50 | e-invoice (e-Fatura) scenario ‡ |
| `FACEBOOK_ADRESI` | varchar | 121 | Facebook address ‡ |
| `ADI` | varchar | 51 | Name ‡ |
| `SOYADI` | varchar | 51 | Last name ‡ |
| `PERAKENDE_CARI_HESAP` | varchar | 50 | Retail customer account ‡ |
| `TEVKIFAT_UYGULAMA` | varchar | 50 | VAT withholding applies ‡ |
| `MERSIS_NUMARASI` | varchar | 17 | MERSIS (central trade registry system) number ‡ |
| `INSTAGRAM_ADRESI` | varchar | 121 | Instagram address ‡ |
| `LINKEDIN_ADRESI` | varchar | 121 | LinkedIn address ‡ |

## LV_XXX_XX_TRDGRP

Debit, credit and balance of customer/vendor accounts with their trading group ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CARI_REF` | int |  | Customer/vendor account card reference ‡ |
| `KULLANIM` | smallint |  | Usage status ‡ |
| `CARI_KODU` | varchar | 17 | Customer/vendor account code ‡ |
| `CARI_UNVANI` | varchar | 201 | Customer/vendor account title ‡ |
| `OZEL_KOD` | varchar | 11 | Special code ‡ |
| `OZEL_KOD2` | varchar | 11 | Special code 2 ‡ |
| `OZEL_KOD3` | varchar | 11 | Special code 3 ‡ |
| `OZEL_KOD4` | varchar | 11 | Special code 4 ‡ |
| `OZEL_KOD5` | varchar | 11 | Special code 5 ‡ |
| `YETKI_KODU` | varchar | 11 | Authorization code ‡ |
| `TEL_NO1` | varchar | 51 | Phone number 1 ‡ |
| `TEL_NO2` | varchar | 51 | Phone number 2 ‡ |
| `CEP_TELEFONU` | varchar | 18 | Mobile phone ‡ |
| `ULKE` | varchar | 41 | Country ‡ |
| `SEHIR` | varchar | 21 | City ‡ |
| `ILCE` | varchar | 51 | District ‡ |
| `TIG_KODU` | varchar | 17 | Trading group code ‡ |
| `TIG_ACIKLAMA` | varchar | 51 | Trading group description ‡ |
| `BORC` | float |  | Debit ‡ |
| `ALACAK` | float |  | Credit ‡ |
| `TARIH` | smalldatetime |  | Date ‡ |
| `TIG_SAYI` | int |  | Number of trading groups ‡ |
| `DATE_` | datetime |  | Date ‡ |
| `BRANCH` | smallint |  | Division number ‡ |
| `BAKIYE` | float |  | Balance ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARI_REF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LV_XXX_XX_CLACC_TRX

Customer/vendor account transactions with division, due date, salesperson and currency details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ISYERI` | varchar | 61 | Division ‡ |
| `ISYERI_NO` | smallint |  | Division number ‡ |
| `BOLUM` | varchar | 61 | Department ‡ |
| `BOLUM_NO` | smallint |  | Department number ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Salesperson code ‡ |
| `HAREKET_ID` | int |  | Transaction record number ‡ |
| `SATIS_ELEMANI_ADI` | varchar | 51 | Salesperson name ‡ |
| `ISLEM_TURU` | varchar | 50 | Transaction type ‡ |
| `VADE_TARIHI` | datetime |  | Due date ‡ |
| `HAREKET_TARIHI` | datetime |  | Transaction date ‡ |
| `VADE_UYG` | int |  | Due date match information ‡ |
| `VADE_GECIKME` | int |  | Days overdue ‡ |
| `TUTAR_BORC` | float |  | Debit amount ‡ |
| `TUTAR_ALACAK` | float |  | Credit amount ‡ |
| `ACIK_KAPALI` | varchar | 50 | Whether the transaction is open or closed ‡ |
| `TOPLAM` | float |  | Total ‡ |
| `GUN` | int |  | Day ‡ |
| `CH_KODU` | varchar | 17 | Customer/vendor account code ‡ |
| `CH_UNVANI` | varchar | 201 | Customer/vendor account title ‡ |
| `CH_OZEL_KODU` | varchar | 11 | Customer/vendor account special code ‡ |
| `CH_OZEL_KODU2` | varchar | 11 | Customer/vendor account special code 2 ‡ |
| `CH_OZEL_KODU3` | varchar | 11 | Customer/vendor account special code 3 ‡ |
| `CH_OZEL_KODU4` | varchar | 11 | Customer/vendor account special code 4 ‡ |
| `CH_OZEL_KODU5` | varchar | 11 | Customer/vendor account special code 5 ‡ |
| `CH_YETKI_KODU` | varchar | 11 | Customer/vendor account authorization code ‡ |
| `FIS_NO` | varchar | 17 | Slip number ‡ |
| `KASA_FIS_NO` | varchar | 17 | Cash desk slip number ‡ |
| `EVRAK_NO` | varchar | 33 | Document number ‡ |
| `SATIR_ACIKLAMA` | varchar | 251 | Line description ‡ |
| `TARIH` | datetime |  | Date ‡ |
| `YIL` | int |  | Year ‡ |
| `AY` | varchar | 50 | Month ‡ |
| `AYNO` | varchar | 2 | Month number ‡ |
| `VADESI` | datetime |  | Due date ‡ |
| `BORC_ALACAK` | varchar | 50 | Direction of the transaction (debit or credit) ‡ |
| `TUTAR` | float |  | Amount ‡ |
| `BORC` | float |  | Debit ‡ |
| `ALACAK` | float |  | Credit ‡ |
| `BAKIYE` | float |  | Balance ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 6 | Transaction currency type ‡ |
| `ISLEM_DOVIZI_KURU` | float |  | Transaction currency exchange rate ‡ |
| `ISLEM_DOVIZI_TUTARI` | float |  | Amount (TC) ‡ |
| `ISLEM_DOVIZI_BORC` | float |  | Debit (TC) ‡ |
| `ISLEM_DOVIZI_ALACAK` | float |  | Credit (TC) ‡ |
| `ISLEM_DOVIZI_BAKIYE` | float |  | Balance (TC) ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Reporting currency exchange rate ‡ |
| `RAPORLAMA_DOVIZ_TUTARI` | float |  | Amount (RC) ‡ |
| `RAPORLAMA_DOVIZ_BORC` | float |  | Debit (RC) ‡ |
| `RAPORLAMA_DOVIZI_ALACAK` | float |  | Credit (RC) ‡ |
| `RAPORLAMA_DOVIZI_BAKIYESI` | float |  | Balance (RC) ‡ |
| `MUHASEBELESMIS_MI` | varchar | 50 | Whether it is posted to the G/L ‡ |
| `MUHASEBE_FISI_NO` | varchar | 33 | G/L slip number ‡ |
| `MUHASEBE_FISI_TARIHI` | datetime |  | G/L slip date ‡ |

## LV_XXX_XX_BACC_TRX

Bank account transactions with bank, account and customer/vendor details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ISYERI` | varchar | 61 | Division ‡ |
| `ISYERI_NO` | smallint |  | Division number ‡ |
| `BOLUM` | varchar | 61 | Department ‡ |
| `BOLUM_NO` | smallint |  | Department number ‡ |
| `BANKA_ADI` | varchar | 51 | Bank name ‡ |
| `BANKA_OZEL_KODU` | varchar | 11 | Bank special code ‡ |
| `FIS_OZEL_KODU` | varchar | 11 | Slip special code ‡ |
| `BANKA_HESAP_KODU` | varchar | 17 | Bank account code ‡ |
| `BANKA_HESAP_ADI` | varchar | 51 | Bank account name ‡ |
| `BANKA_HESAP_DURUMU` | varchar | 50 | Bank account status ‡ |
| `BANKA_HESABI_TIPI` | varchar | 50 | Bank account type ‡ |
| `HAREKET_TURU` | varchar | 50 | Transaction type ‡ |
| `ISLEM_TURU` | varchar | 50 | Transaction type ‡ |
| `ISLEM_NO` | varchar | 17 | Transaction number ‡ |
| `BELGE_NO` | varchar | 33 | Document number ‡ |
| `TARIH` | smalldatetime |  | Date ‡ |
| `CH_KODU` | varchar | 17 | Customer/vendor account code ‡ |
| `CH_UNVANI` | varchar | 201 | Customer/vendor account title ‡ |
| `OZEL_KOD` | varchar | 11 | Special code ‡ |
| `YETKI_KODU` | varchar | 11 | Authorization code ‡ |
| `TICARI_ISLEM_GRUBU` | varchar | 17 | Trading group ‡ |
| `TUTAR` | float |  | Amount ‡ |
| `BORC` | float |  | Debit ‡ |
| `ALACAK` | float |  | Credit ‡ |
| `BAKIYE` | float |  | Balance ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 50 | Transaction currency type ‡ |
| `ISLEM_DOVIZ_KURU` | float |  | Transaction currency exchange rate ‡ |
| `ISLEM_DOVIZ_TUTARI` | float |  | Amount (TC) ‡ |
| `ISLEM_DOVIZI_BORC` | float |  | Debit (TC) ‡ |
| `ISLEM_DOVIZI_ALACAK` | float |  | Credit (TC) ‡ |
| `ISLEM_DOVIZI_BAKIYE` | float |  | Balance (TC) ‡ |
| `RD_TUTARI` | float |  | Amount (RC) ‡ |
| `RD_KURU` | float |  | Reporting currency exchange rate ‡ |
| `RD_BORC` | float |  | Debit (RC) ‡ |
| `RD_ALACAK` | float |  | Credit (RC) ‡ |
| `RD_BAKIYE` | float |  | Balance (RC) ‡ |
| `YIL` | int |  | Year ‡ |
| `AY` | varchar | 50 | Month ‡ |
| `TRANSTYPE` | smallint |  | Subaccount the transaction is posted to ‡ |
| `TRCODE` | smallint |  | Transaction type ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Cost center code ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Cost center description ‡ |
| `MODULENR` | smallint |  | Number of the module the transaction came from ‡ |
| `MUHASEBELESMIS_MI` | varchar | 50 | Whether it is posted to the G/L ‡ |
| `MALIYET` | float |  | Cost ‡ |
| `BNFLINE_LOGREF` | int |  | Bank transaction (`BNFLINE`) record reference ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BNFLINE_LOGREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) |  |

## LV_XXX_XX_CSH_TRX

Cash desk transactions with cash desk, division and currency details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ISYERI` | varchar | 61 | Division ‡ |
| `ISYERI_NO` | smallint |  | Division number ‡ |
| `BOLUM` | varchar | 61 | Department ‡ |
| `BOLUM_NO` | smallint |  | Department number ‡ |
| `KASA_ADI` | varchar | 51 | Cash desk name ‡ |
| `KASA_KODU` | varchar | 17 | Cash desk code ‡ |
| `KASA_ACIKLAMASI` | varchar | 51 | Cash desk description ‡ |
| `TARIH` | datetime |  | Date ‡ |
| `YIL` | int |  | Year ‡ |
| `AY` | varchar | 50 | Month ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Cost center code ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Cost center description ‡ |
| `ISLEM_TURU` | varchar | 50 | Transaction type ‡ |
| `ISLEM_ACIKLAMA` | varchar | 51 | Operation description ‡ |
| `TUTAR` | float |  | Amount ‡ |
| `BORC` | float |  | Debit ‡ |
| `ALACAK` | float |  | Credit ‡ |
| `TL_BAKIYE` | float |  | Balance in TL ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 6 | Transaction currency type ‡ |
| `KASA_DOVIZ_TURU` | varchar | 6 | Cash desk currency type ‡ |
| `CURTYPE` | smallint |  | Currency type number ‡ |
| `DOVIZ_BAKIYE` | float |  | Balance in foreign currency ‡ |
| `ID_BAKIYE` | float |  | Balance (TC) ‡ |
| `BORC_ALACAK` | varchar | 50 | Direction of the transaction (debit or credit) ‡ |
| `FIRMA_DOVIZ_TURU` | varchar | 50 | Company currency type ‡ |
| `KSLINES_LOGREF` | int |  | Cash desk transaction (`KSLINES`) record reference ‡ |
| `KSCARD_SPECODE` | varchar | 11 | Cash desk card special code ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `KSLINES_LOGREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) |  |

## LV_XXX_XX_CSCARD_TRX

Check and note transactions with status, slip and due date details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ISYERI_NO` | smallint |  | Division number ‡ |
| `ISYERI_ADI` | varchar | 61 | Division name ‡ |
| `AYNO` | varchar | 2 | Month number ‡ |
| `TARIH` | datetime |  | Date ‡ |
| `YIL` | int |  | Year ‡ |
| `AY` | varchar | 50 | Month ‡ |
| `KOD` | varchar | 100 | Code ‡ |
| `ACIKLAMA` | varchar | 200 | Description ‡ |
| `CS_TURU` | varchar | 50 | Check/note type ‡ |
| `CS_TURU_NO` | smallint |  | Check/note type number ‡ |
| `HareketNo` | smallint |  | Transaction number ‡ |
| `ISLEM_TURU` | varchar | 50 | Transaction type ‡ |
| `ISLEM_TURU_NO` | smallint |  | Transaction type number ‡ |
| `DURUMU` | varchar | 50 | Status ‡ |
| `DURUMU_NO` | smallint |  | Status number ‡ |
| `TAHSIL_DURUMU` | varchar | 50 | Collection status ‡ |
| `TAHSIL_DURUMU_NO` | smallint |  | Collection status number ‡ |
| `KARTMODUL_NO` | varchar | 50 | Card module number ‡ |
| `BANKA_HESAP_KODU` | varchar | 17 | Bank account code ‡ |
| `BANKA_HESAP_ACIKLAMASI` | varchar | 51 | Bank account description ‡ |
| `PORTFOY_NO` | varchar | 17 | Portfolio number ‡ |
| `SERI_NO` | varchar | 25 | Serial number ‡ |
| `CEKIN_AIT_OLDUGU_BANKA` | varchar | 101 | Bank the check belongs to ‡ |
| `CS_OZEL_KOD` | varchar | 11 | Check/note special code ‡ |
| `CS_YETKI_KODU` | varchar | 11 | Check/note authorization code ‡ |
| `ODEME_YERI` | varchar | 51 | Place of payment ‡ |
| `BORCLU` | varchar | 201 | Debtor ‡ |
| `KEFIL` | varchar | 31 | Guarantor ‡ |
| `MUHABIR` | varchar | 101 | Correspondent ‡ |
| `SUBE` | smallint |  | Branch ‡ |
| `VADE_TARIHI` | datetime |  | Due date ‡ |
| `TANZIM_TARIHI` | datetime |  | Issue date ‡ |
| `HEREKET_TARIHI` | datetime |  | Transaction date ‡ |
| `PUL` | float |  | Stamp ‡ |
| `TUTAR` | float |  | Amount ‡ |
| `BORDRO_NO` | varchar | 9 | Check/note slip number ‡ |
| `CEKIN_KACINCI_HAREKETI` | smallint |  | Sequence number of the check's transaction ‡ |
| `BORDRO_SATIR_NO` | smallint |  | Check/note slip line number ‡ |
| `ISLEM_DOVIZ_TURU` | smallint |  | Transaction currency type ‡ |
| `ISLEM_DOVIZ_KURU` | float |  | Transaction currency exchange rate ‡ |
| `ISLEM_DOVIZ_TUTARI` | float |  | Amount (TC) ‡ |
| `RAP_DOVIZ_KURU` | float |  | Reporting currency exchange rate ‡ |
| `RAP_DOVIZ_TUTARI` | float |  | Amount (RC) ‡ |
| `RISKTEN_TUS` | smallint |  | Information on removal from risk ‡ |
| `MUHASEBE_KODU` | varchar | 101 | G/L code ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Cost center code ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Cost center description ‡ |
| `KASADAN` | smallint |  | Cash desk transaction information ‡ |
| `DEVIR_MI` | varchar | 50 | Whether it is a carry-forward ‡ |
| `KULLANIMDA_MI` | varchar | 50 | Whether it is in use ‡ |
| `CEK_IPTAL_MI` | varchar | 50 | Whether the check is canceled ‡ |
| `HAREKET_IPTAL` | varchar | 50 | Cancellation status of the transaction ‡ |
| `MUHASEBELESMIS_MI` | varchar | 50 | Whether it is posted to the G/L ‡ |
| `DEVIR_CEKI_MI` | varchar | 50 | Whether it is a carried-forward check ‡ |
| `TAH_EDILEN_RD_KURU` | float |  | Reporting currency exchange rate of the collected amount ‡ |
| `TAH_EDILEN_ISLEM_DVZ_KURU` | float |  | Transaction currency exchange rate of the collected amount ‡ |
| `CS_HAREKET_REF` | int |  | Check/note transaction reference ‡ |
| `CKAYIT_REF` | int |  | Check/note card record reference ‡ |
| `BORDRO_REF` | int |  | Check/note slip reference ‡ |
| `BORDRO_KART_REFERANSI` | int |  | Check/note slip card reference ‡ |
| `KARSI_MUH_HES_REF` | int |  | Offset G/L account reference ‡ |
| `KARSI_MAS_MERK_REF` | int |  | Offset cost center reference ‡ |

## LV_XXX_XX_GLACC_TRX

G/L slip lines with account, cost center and project details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TARIH` | datetime |  | Date ‡ |
| `YIL` | int |  | Year ‡ |
| `AY` | int |  | Month ‡ |
| `FIS_NO` | varchar | 33 | Slip number ‡ |
| `FIS_OZEL_KODU` | varchar | 11 | Slip special code ‡ |
| `HESAP_KODU` | varchar | 101 | Account code ‡ |
| `HESAP_ADI` | varchar | 101 | Account name ‡ |
| `HESAP_GRUP_KODU1` | varchar | 101 | Account group code 1 ‡ |
| `HESAP_GRUP_ADI1` | varchar | 101 | Account group name 1 ‡ |
| `HESAP_GRUP_KODU2` | varchar | 101 | Account group code 2 ‡ |
| `HESAP_GRUP_ADI2` | varchar | 101 | Account group name 2 ‡ |
| `HESAP_GRUP_KODU3` | varchar | 101 | Account group code 3 ‡ |
| `HESAP_GRUP_ADI3` | varchar | 101 | Account group name 3 ‡ |
| `HESAP_GRUP_KODU4` | varchar | 101 | Account group code 4 ‡ |
| `HESAP_GRUP_ADI4` | varchar | 101 | Account group name 4 ‡ |
| `HESAP_GRUP_KODU5` | varchar | 101 | Account group code 5 ‡ |
| `HESAP_GRUP_ADI5` | varchar | 101 | Account group name 5 ‡ |
| `KART_OZEL_KODU` | varchar | 11 | Card special code ‡ |
| `MASRAF_MERKEZI_KODU` | varchar | 101 | Cost center code ‡ |
| `MASRAF_MERKEZI_ACIKLAMASI` | varchar | 101 | Cost center description ‡ |
| `FIS_TURU` | varchar | 50 | Slip type ‡ |
| `ISYERI_NO` | smallint |  | Division number ‡ |
| `ISYERI_ADI` | varchar | 61 | Division name ‡ |
| `BOLUM_NO` | smallint |  | Department number ‡ |
| `BOLUM_ADI` | varchar | 61 | Department name ‡ |
| `KEBIR_KODU` | varchar | 101 | Ledger account code ‡ |
| `SATIR_OZEL_KODU` | varchar | 17 | Line special code ‡ |
| `BORC_ALACAK` | varchar | 50 | Direction of the transaction (debit or credit) ‡ |
| `DAGITIM_ORANI` | float |  | Distribution rate ‡ |
| `MASRAF_TUTARI` | float |  | Expense amount ‡ |
| `SATIR_NO` | smallint |  | Line number ‡ |
| `SATIR_ACIKLAMASI` | varchar | 251 | Line description ‡ |
| `KUR_FARKI_HESABI` | smallint |  | Exchange rate difference account ‡ |
| `FIS_ACIKLAMA1` | varchar | 51 | Slip description 1 ‡ |
| `RD_DOVIZ_KURU` | float |  | Reporting currency exchange rate ‡ |
| `RD_BORC` | float |  | Debit (RC) ‡ |
| `RD_ALACAK` | float |  | Credit (RC) ‡ |
| `RD_BAKIYE` | float |  | Balance (RC) ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 6 | Transaction currency type ‡ |
| `ISLEM_DOVIZ_KURU` | float |  | Transaction currency exchange rate ‡ |
| `ID_BORC` | float |  | Debit (TC) ‡ |
| `ID_ALACAK` | float |  | Credit (TC) ‡ |
| `ID_BAKIYE` | float |  | Balance (TC) ‡ |
| `MIKTAR` | float |  | Quantity ‡ |
| `BORC_EURO` | float |  | Debit (euro) ‡ |
| `ALACAK_EURO` | float |  | Credit (euro) ‡ |
| `DOVIZ_TURU_SATIR` | smallint |  | Currency type (line) ‡ |
| `CARI_KODU` | int |  | Customer/vendor account code ‡ |
| `CARI_ADI` | int |  | Customer/vendor account name ‡ |
| `FATURA_OZEL_KODU` | int |  | Invoice special code ‡ |
| `ANA_PROJE_KODU` | varchar | 101 | Main project code ‡ |
| `PROJE_KODU` | varchar | 101 | Project code ‡ |
| `PROJE_ADI` | varchar | 101 | Project name ‡ |
| `BORC` | float |  | Debit ‡ |
| `ALACAK` | float |  | Credit ‡ |
| `BAKIYE` | float |  | Balance ‡ |

## LV_XXX_XX_GLACCTOT_TRX

Balances of G/L accounts by division and month ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ISYERI_NO` | varchar | 30 | Division number ‡ |
| `ISYERI_ADI` | varchar | 61 | Division name ‡ |
| `HESAP_KODU` | varchar | 101 | Account code ‡ |
| `HESAP_ADI` | varchar | 101 | Account name ‡ |
| `BAKIYE` | float |  | Balance ‡ |
| `BAKIYE_RD` | float |  | Balance (RC) ‡ |
| `YIL` | int |  | Year ‡ |
| `AY` | int |  | Month ‡ |
| `PERIYODBASLANGIC` | datetime |  | Period start ‡ |
| `PERIYODBITIS` | datetime |  | Period end ‡ |

## LV_XXX_ITEMS

Material card with material class, unit set and unit details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CLASS_ACTIVE` | smallint |  | Material class: material card status (0: Active, 1: Inactive) ‡ |
| `CLASS_ACTIVE_ADI` | varchar | 35 | Material class: material card status (as text) ‡ |
| `CLASS_CARDTYPE` | smallint |  | Material class: material card type (1: (TM) Trade good; 2: (KK) Mixed package; 3: (DM) Deposit good; 4: (SK) Fixed asset; 10: (HM) Raw material; 11: (YM) Semi-finished good; 12: (MM) Finished good; 13: (TK) Consumable; 20: (MS) Material class (general); 21: (MT) Material class (tabular)) ‡ |
| `CLASS_CARDTYPE_TIPI` | varchar | 49 | Material class: material card type (as text) ‡ |
| `CLASS_CODE` | varchar | 25 | Material class: material card code ‡ |
| `CLASS_NAME` | varchar | 51 | Material class: material card description ‡ |
| `CLASS_STGRPCODE` | varchar | 25 | Material class: material group code ‡ |
| `CLASS_PRODUCERCODE` | varchar | 101 | Material class: manufacturer code ‡ |
| `CLASS_SPECODE` | varchar | 11 | Material class: special code ‡ |
| `CLASS_CYPHCODE` | varchar | 11 | Material class: authorization code ‡ |
| `ITEMS_ACTIVE` | smallint |  | Material card status (0: Active, 1: Inactive) ‡ |
| `ITEMS_ACTIVE_ADI` | varchar | 35 | Material card status (as text) ‡ |
| `ITEMS_CARDTYPE` | smallint |  | Material card type (1: (TM) Trade good; 2: (KK) Mixed package; 3: (DM) Deposit good; 4: (SK) Fixed asset; 10: (HM) Raw material; 11: (YM) Semi-finished good; 12: (MM) Finished good; 13: (TK) Consumable; 20: (MS) Material class (general); 21: (MT) Material class (tabular)) ‡ |
| `ITEMS_CARDTYPE_TIPI` | varchar | 49 | Material card type (as text) ‡ |
| `ITEMS_CODE` | varchar | 25 | Material card code ‡ |
| `ITEMS_NAME` | varchar | 51 | Material card description ‡ |
| `ITEMS_STGRPCODE` | varchar | 25 | Material group code ‡ |
| `ITEMS_PRODUCERCODE` | varchar | 101 | Material: manufacturer code ‡ |
| `ITEMS_SPECODE` | varchar | 11 | Material: special code ‡ |
| `ITEMS_CYPHCODE` | varchar | 11 | Material: authorization code ‡ |
| `ITEMS_TRACKTYPE` | smallint |  | Material: tracking method (0: No tracking, 1: By lot number, 2: By serial number) ‡ |
| `ITEMS_IZLEME_TURU` | varchar | 41 | Material: tracking type name ‡ |
| `UNITSETF_CODE` | varchar | 25 | Unit set code ‡ |
| `UNITSETF_NAME` | varchar | 51 | Unit set description ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Unit set: special code ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Unit set: authorization code ‡ |
| `UNITSETL_CODE` | varchar | 11 | Unit: unit code ‡ |
| `UNITSETL_NAME` | varchar | 51 | Unit: unit description ‡ |
| `ITMUNITA_2_KATSAYI` | float |  | Conversion factor of the 2nd unit ‡ |
| `UNITSETL_2_CODE` | varchar | 11 | 2nd unit: unit code ‡ |
| `UNITSETL_2_NAME` | varchar | 51 | 2nd unit: unit description ‡ |
| `ITMUNITA_3_KATSAYI` | float |  | Conversion factor of the 3rd unit ‡ |
| `UNITSETL_3_CODE` | varchar | 11 | 3rd unit: unit code ‡ |
| `UNITSETL_3_NAME` | varchar | 51 | 3rd unit: unit description ‡ |
| `ITMUNITA_LINENR` | smallint |  | Material unit: line number ‡ |
| `ITMUNITA_BARCODE` | varchar | 101 | Material unit: barcode ‡ |
| `ITMUNITA_WIDTH` | float |  | Material unit: width ‡ |
| `WIDTH_CODE` | varchar | 11 | Unit code of the width ‡ |
| `ITMUNITA_LENGTH` | float |  | Material unit: length ‡ |
| `LENGTH_CODE` | varchar | 11 | Unit code of the length ‡ |
| `ITMUNITA_HEIGHT` | float |  | Material unit: height ‡ |
| `HEIGHT_CODE` | varchar | 11 | Unit code of the height ‡ |
| `ITMUNITA_AREA` | float |  | Material unit: area ‡ |
| `AREA_CODE` | varchar | 11 | Unit code of the area ‡ |
| `ITMUNITA_VOLUME_` | float |  | Material unit: volume ‡ |
| `VOLUME_CODE` | varchar | 11 | Unit code of the volume ‡ |
| `ITMUNITA_GROSSVOLUME` | float |  | Material unit: gross volume ‡ |
| `GROSSVOLUME_CODE` | varchar | 11 | Unit code of the gross volume ‡ |
| `ITMUNITA_WEIGHT` | float |  | Material unit: weight ‡ |
| `WEIGHT_CODE` | varchar | 11 | Unit code of the weight ‡ |
| `ITMUNITA_GROSSWEIGHT` | float |  | Material unit: gross weight ‡ |
| `GROSSWEIGHT_CODE` | varchar | 11 | Unit code of the gross weight ‡ |
| `ITMUNITA_CONVFACT1` | float |  | Material unit: conversion factor ‡ |
| `ITMUNITA_CONVFACT2` | float |  | Material unit: conversion factor ‡ |

## LV_XXX_XX_ITEMS_TRX

Material transactions with warehouse, customer/vendor, material and cost details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIS_TURU_NO` | smallint |  | Slip type number ‡ |
| `FIS_TURU` | varchar | 50 | Slip type ‡ |
| `SATIR_TURU` | varchar | 50 | Line type ‡ |
| `IPTAL` | varchar | 50 | Cancellation status ‡ |
| `FATURALAMA_DURUMU` | varchar | 50 | Invoicing status ‡ |
| `DURUMU` | varchar | 50 | Status ‡ |
| `GIRIS_CIKIS` | varchar | 50 | Direction of the transaction (receipt or issue) ‡ |
| `FIS_NO` | varchar | 17 | Slip number ‡ |
| `BELGE_NO` | varchar | 33 | Document number ‡ |
| `FATURA_NUMARASI` | varchar | 17 | Invoice number ‡ |
| `FIS_TARIHI` | datetime |  | Slip date ‡ |
| `FIS_OZEL_KODU` | varchar | 11 | Slip special code ‡ |
| `YETKI_KODU` | varchar | 11 | Authorization code ‡ |
| `URETIM_EMRI_NO` | varchar | 17 | Production order number ‡ |
| `KAYNAK_TURU` | varchar | 50 | Source type ‡ |
| `HEDEF_TURU` | varchar | 50 | Destination type ‡ |
| `KAYNAK_ISYERI_NO` | smallint |  | Source division number ‡ |
| `KAYNAK_BOLUM_NO` | smallint |  | Source department number ‡ |
| `KAYNAK_ISYER_ADI` | varchar | 61 | Source division name ‡ |
| `KAYNAK_ISYER_NO` | smallint |  | Source division number ‡ |
| `KAYNAK_BOLUM_ADI` | varchar | 61 | Source department name ‡ |
| `KAYNAK_FABRIKA` | varchar | 51 | Source factory ‡ |
| `KAYNAK_AMBAR` | varchar | 51 | Source warehouse ‡ |
| `KAYNAK_AMB_MLYT_GRUBU` | smallint |  | Source warehouse cost group ‡ |
| `HEDEF_BOLUM_ADI` | varchar | 61 | Destination department name ‡ |
| `HEDEF_BOLUM_NO` | smallint |  | Destination department number ‡ |
| `HEDEF_ISYERI` | varchar | 61 | Destination division ‡ |
| `HEDEF_ISYERI_NO` | smallint |  | Destination division number ‡ |
| `HEDEF_FABRIKA` | varchar | 51 | Destination factory ‡ |
| `HEDEF_AMBAR` | varchar | 51 | Destination warehouse ‡ |
| `CARI_HESAP_KODU` | varchar | 17 | Customer/vendor account code ‡ |
| `CARI_HESAP_ADI` | varchar | 201 | Customer/vendor account name ‡ |
| `CARI_OZEL_KODU` | varchar | 11 | Customer/vendor special code ‡ |
| `CARI_OZEL_KODU2` | varchar | 11 | Customer/vendor special code 2 ‡ |
| `CARI_OZEL_KODU3` | varchar | 11 | Customer/vendor special code 3 ‡ |
| `CARI_OZEL_KODU4` | varchar | 11 | Customer/vendor special code 4 ‡ |
| `CARI_OZEL_KODU5` | varchar | 11 | Customer/vendor special code 5 ‡ |
| `CARI_YETKI_KODU` | varchar | 11 | Customer/vendor authorization code ‡ |
| `CARI_IL` | varchar | 21 | Customer/vendor province ‡ |
| `MUHASEBE_KODU` | varchar | 101 | G/L code ‡ |
| `MUHASEBE_ACIKLAMASI` | varchar | 101 | G/L description ‡ |
| `MASRAF_MERKEZI_KODU` | varchar | 101 | Cost center code ‡ |
| `MASRAF_MERKEZI_ADI` | varchar | 101 | Cost center name ‡ |
| `PROMOSYON_KODU` | varchar | 17 | Promotion code ‡ |
| `MALZEME_KODU` | varchar | 25 | Material code ‡ |
| `MALZEME_ACIKLAMASI` | varchar | 51 | Material description ‡ |
| `MALZEME_OZEL_KODU` | varchar | 11 | Material special code ‡ |
| `MALZEME_OZEL_KODU2` | varchar | 11 | Material special code 2 ‡ |
| `MALZEME_OZEL_KODU3` | varchar | 11 | Material special code 3 ‡ |
| `MALZEME_OZEL_KODU4` | varchar | 11 | Material special code 4 ‡ |
| `MALZEME_OZEL_KODU5` | varchar | 11 | Material special code 5 ‡ |
| `MALZEME_YETKI_KODU` | varchar | 11 | Material authorization code ‡ |
| `MALZEME_GRUP_KODU` | varchar | 25 | Material group code ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Salesperson code ‡ |
| `SATIS_ELEMANI_ADI` | varchar | 51 | Salesperson name ‡ |
| `MIKTAR` | float |  | Quantity ‡ |
| `BIRIM_KODU` | varchar | 11 | Unit code ‡ |
| `BIRIM_SETI_KODU` | varchar | 25 | Unit set code ‡ |
| `CEVRIM_KATSAYISI1` | float |  | Conversion factor 1 ‡ |
| `CEVRIM_KATSAYISI2` | float |  | Conversion factor 2 ‡ |
| `BOYUT_KATSAYISI1` | float |  | Dimension factor 1 ‡ |
| `BOYUT_KATSAYISI2` | float |  | Dimension factor 2 ‡ |
| `BOYUT_KATSAYISI3` | float |  | Dimension factor 3 ‡ |
| `BOYUT_KATSAYISI4` | float |  | Dimension factor 4 ‡ |
| `BOYUT_KATSAYISI5` | float |  | Dimension factor 5 ‡ |
| `BOYUT_KATSAYISI6` | float |  | Dimension factor 6 ‡ |
| `PLANLANAN_MIKTAR` | float |  | Planned quantity ‡ |
| `ANA_BIRIM_MIKTAR` | float |  | Main unit quantity ‡ |
| `PROMOSYON` | float |  | Promotion ‡ |
| `BIRIM_FIYAT` | float |  | Unit price ‡ |
| `KDV` | float |  | KDV ‡ |
| `TUTAR` | float |  | Amount ‡ |
| `KDV_MATRAHI` | float |  | VAT base ‡ |
| `SATIR_NET_TUTARI` | float |  | Net line amount ‡ |
| `INDIRIM` | float |  | Discount ‡ |
| `MASRAF` | float |  | Expense ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Reporting currency exchange rate ‡ |
| `RD_BIRIM_FIYATI` | float |  | Unit price (RC) ‡ |
| `RD_TUTARI` | float |  | Amount (RC) ‡ |
| `RD_KDV` | float |  | KDV (RD) ‡ |
| `RD_NET_SATIR_TUTARI` | float |  | Net line amount (RC) ‡ |
| `ISLEM_DVZ_TURU` | varchar | 6 | Transaction currency type ‡ |
| `ISLEM_DOVIZ_BIRIM_FIYAT` | float |  | Unit price (TC) ‡ |
| `ISLEM_DOVIZ_KDV` | float |  | VAT (TC) ‡ |
| `ISLEM_DVZ_TUTAR` | float |  | Amount (TC) ‡ |
| `SATIR_OZEL_KODU` | varchar | 17 | Line special code ‡ |
| `TESLIMAT_KODU` | varchar | 11 | Delivery code ‡ |
| `CIKIS_IZLEME_NUMARASI` | varchar | 25 | Issue tracking number ‡ |
| `SIPARIS_FIS_NO` | varchar | 17 | Order slip number ‡ |
| `SIPARIS_FIS_TARIHI` | datetime |  | Order slip date ‡ |
| `SATIR_ODEME_PLANI_KODU` | varchar | 17 | Line payment plan code ‡ |
| `SATIR_ODEME_PLANI_ACIKLAMA` | varchar | 201 | Line payment plan description ‡ |
| `EK_VERGI_ORANI` | float |  | Additional tax rate ‡ |
| `EK_VERGI_TUTARI` | float |  | Additional tax amount ‡ |
| `HESAPLANAN_EK_VERGI` | float |  | Calculated additional tax ‡ |
| `EK_VERGI_MALIYETI` | float |  | Additional tax cost ‡ |
| `EK_VERGI_IADE_MALIYETI` | float |  | Additional tax return cost ‡ |
| `RD_EK_VERGI_MALIYETI` | float |  | Additional tax cost (RC) ‡ |
| `RD_EK_VERGI_IADE_MALIYETI` | float |  | Additional tax return cost (RC) ‡ |
| `IADE_ISLEMI_MALIYET_TURU` | varchar | 50 | Return transaction cost type ‡ |
| `IADE_MALIYETI` | float |  | Return cost ‡ |
| `DOVIZLI_IADE_MALIYETI` | float |  | Return cost in foreign currency ‡ |
| `CIKIS_MALIYETI` | float |  | Issue cost ‡ |
| `DOVIZLI_CIKIS_MALIYETI` | float |  | Issue cost in foreign currency ‡ |
| `IADE_MIKTARI` | float |  | Return quantity ‡ |
| `SEVKIYAT_HESABI_KODU` | varchar | 17 | Shipping account code ‡ |
| `SEVKIYAT_HESABI_UNVANI` | varchar | 201 | Shipping account title ‡ |
| `SEVKIYAT_ADRESI_KODU` | varchar | 25 | Shipping address code ‡ |
| `SEVKIYAT_ADRESI_ACIKLAMASI` | varchar | 201 | Shipping address description ‡ |
| `ACIKLAMA_1` | varchar | 51 | Description 1 ‡ |
| `ACIKLAMA_2` | varchar | 51 | Description 2 ‡ |
| `ACIKLAMA_3` | varchar | 51 | Description 3 ‡ |
| `ACIKLAMA_4` | varchar | 51 | Description 4 ‡ |
| `DOKUMAN_IZLEME_NUMARASI` | varchar | 21 | Document tracking number ‡ |
| `SEVKIYAT_TURU` | varchar | 13 | Shipment type ‡ |
| `SEVKIYAT_TURU_ACIKLAMASI` | varchar | 51 | Shipping type description ‡ |
| `TASIYICI_KODU` | varchar | 13 | Carrier code ‡ |
| `TASIYICI_ACIKLAMASI` | varchar | 51 | Carrier description ‡ |
| `PAKET_KOLI_NO` | varchar | 65 | Package number ‡ |
| `VARYANT_KODU` | varchar | 25 | Variant code ‡ |
| `VARYANT_ADI` | varchar | 51 | Variant name ‡ |
| `TICARI_ISLEM_GRUBU` | varchar | 17 | Trading group ‡ |
| `SATIR_INDIRIMI` | float |  | Line discount ‡ |
| `FATURA_ALT_INDIRIMI` | float |  | Invoice-level discount ‡ |

## LV_XXX_XX_ORDERS_TRX

Order lines with pending and shipped quantities, customer/vendor and material details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ISLEM_TURU` | varchar | 50 | Transaction type ‡ |
| `ISLEM_TURU_NO` | smallint |  | Transaction type number ‡ |
| `TARIH` | datetime |  | Date ‡ |
| `FIS_NO` | varchar | 17 | Slip number ‡ |
| `BELGE_NO` | varchar | 33 | Document number ‡ |
| `CARI_KODU` | varchar | 17 | Customer/vendor account code ‡ |
| `CARI_UNVANI` | varchar | 201 | Customer/vendor account title ‡ |
| `CARI_HESAP_VERGI_DAIRESI` | varchar | 31 | Customer/vendor tax office ‡ |
| `CARI_HESAP_VERGI_NUMARASI` | varchar | 16 | Customer/vendor tax number ‡ |
| `CARI_OZEL_KODU` | varchar | 11 | Customer/vendor special code ‡ |
| `CARI_YETKI_KODU` | varchar | 11 | Customer/vendor authorization code ‡ |
| `CARI_OZEL_KODU2` | varchar | 11 | Customer/vendor special code 2 ‡ |
| `CARI_OZEL_KODU3` | varchar | 11 | Customer/vendor special code 3 ‡ |
| `CARI_OZEL_KODU4` | varchar | 11 | Customer/vendor special code 4 ‡ |
| `CARI_OZEL_KODU5` | varchar | 11 | Customer/vendor special code 5 ‡ |
| `CARI_SEHIR` | varchar | 21 | Customer/vendor city ‡ |
| `CARI_ULKE` | varchar | 41 | Customer/vendor country ‡ |
| `ODEME_PLANI_KODU` | varchar | 17 | Payment plan code ‡ |
| `ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Payment plan description ‡ |
| `ISYERI` | varchar | 61 | Division ‡ |
| `ISYERI_NO` | smallint |  | Division number ‡ |
| `BOLUM` | varchar | 61 | Department ‡ |
| `BOLUM_NO` | smallint |  | Department number ‡ |
| `FABRIKA` | varchar | 51 | Factory ‡ |
| `AMBAR` | varchar | 51 | Warehouse ‡ |
| `FIS_OZEL_KODU` | varchar | 11 | Slip special code ‡ |
| `YETKI_KODU` | varchar | 11 | Authorization code ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Salesperson code ‡ |
| `SATIS_ELEMANI_ACIKLAMASI` | varchar | 51 | Salesperson description ‡ |
| `SATIR_TURU` | varchar | 50 | Line type ‡ |
| `MALZEME_KODU` | varchar | 25 | Material code ‡ |
| `MALZEME_ACIKLAMASI` | varchar | 51 | Material description ‡ |
| `MALZEME_ACIKLAMASI_2` | varchar | 201 | Material description 2 ‡ |
| `MALZEME_OZEL_KODU` | varchar | 11 | Material special code ‡ |
| `MALZEME_OZEL_KODU2` | varchar | 11 | Material special code 2 ‡ |
| `MALZEME_OZEL_KODU3` | varchar | 11 | Material special code 3 ‡ |
| `MALZEME_OZEL_KODU4` | varchar | 11 | Material special code 4 ‡ |
| `MALZEME_OZEL_KODU5` | varchar | 11 | Material special code 5 ‡ |
| `MALZEME_GRUP_KODU` | varchar | 41 | Material group code ‡ |
| `MALZEME_GRUP_ADI` | varchar | 41 | Material group name ‡ |
| `BIRIM_FIYAT` | float |  | Unit price ‡ |
| `MIKTAR` | float |  | Quantity ‡ |
| `BEKLEYEN_MIKTAR` | float |  | Pending quantity ‡ |
| `SEVKEDILEN_MIKTAR` | float |  | Shipped quantity ‡ |
| `BEKLEYEN_TUTAR` | float |  | Pending amount ‡ |
| `SEVKEDILEN_TUTAR` | float |  | Shipped amount ‡ |
| `ANABIRIM_MIKTAR` | float |  | Main unit quantity ‡ |
| `ANABIRIM_SEVKEDILEN_MIKTAR` | float |  | Shipped quantity in the main unit ‡ |
| `ANABIRIM_BEKLEYEN_MIKTAR` | float |  | Pending quantity in the main unit ‡ |
| `BIRIM_KODU` | varchar | 11 | Unit code ‡ |
| `BIRIM_SETI_KODU` | varchar | 25 | Unit set code ‡ |
| `KDV` | float |  | KDV ‡ |
| `BRUT_TUTAR` | float |  | Gross amount ‡ |
| `KDV_MATRAHI` | float |  | VAT base ‡ |
| `NET_SATIR_TUTARI` | float |  | Net line amount ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Reporting currency exchange rate ‡ |
| `RD_BIRIM_FIYATI` | float |  | Unit price (RC) ‡ |
| `RD_BRUT_TUTARI` | float |  | Gross amount (RC) ‡ |
| `RD_KDV` | float |  | KDV (RD) ‡ |
| `RD_NET_TUTARI` | float |  | Net amount (RC) ‡ |
| `ISLEM_DOVIZI` | smallint |  | Transaction currency ‡ |
| `ISLEM_DOVIZ_TURU` | varchar | 6 | Transaction currency type ‡ |
| `SATIR_ISLEM_DOVIZ_KURU` | float |  | Line transaction currency exchange rate ‡ |
| `ISLEM_DVZ_BIRIM_FIYATI` | float |  | Unit price (TC) ‡ |
| `ISLEM_DVZ_KDV` | float |  | VAT (TC) ‡ |
| `ISLEM_DVZ_TUTAR` | float |  | Amount (TC) ‡ |
| `ISLEM_DVZ_NET_SATIS_TUTARI` | float |  | Net sales amount (TC) ‡ |
| `HAREKET_OZEL_KODU` | varchar | 17 | Transaction special code ‡ |
| `HAREKET_OZEL_KODU2` | varchar | 41 | Transaction special code 2 ‡ |
| `TESLIMAT_KODU` | varchar | 11 | Delivery code ‡ |
| `TESLIM_TARIHI` | datetime |  | Date of delivery ‡ |
| `SATIR_ODEME_PLANI_KODU` | varchar | 17 | Line payment plan code ‡ |
| `SATIR_ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Line payment plan description ‡ |
| `INDIRIM_YUZDESI` | float |  | Discount percentage ‡ |
| `SATIRA_DAGILAN_MALIYET` | float |  | Cost distributed to the line ‡ |
| `SATIRA_DAGILAN_INDIRIM` | float |  | Discount distributed to the line ‡ |
| `SATIRA_DAGILAN_MASRAF` | float |  | Expense distributed to the line ‡ |
| `SATIRA_DAGILAN_PROMOSYON` | float |  | Promotion distributed to the line ‡ |
| `SATIR_SATICI_KODU` | varchar | 25 | Line salesperson code ‡ |
| `SATIR_SATICI_ACIKLAMASI` | varchar | 51 | Line salesperson description ‡ |
| `SATIR_ACIKLAMASI` | varchar | 251 | Line description ‡ |
| `STATU` | varchar | 50 | Status ‡ |
| `REZERVE` | varchar | 50 | Reserved ‡ |
| `ONAY_BILGISI` | varchar | 50 | Approval information ‡ |
| `MUHASEBE_KODU` | varchar | 101 | G/L code ‡ |
| `MUHASEBE_ACIKLAMASI` | varchar | 101 | G/L description ‡ |
| `MASRAF_MRK_KODU` | varchar | 101 | Cost center code ‡ |
| `MASRAF_MRK_ADI` | varchar | 101 | Cost center name ‡ |
| `MUSTERI_SIPARIS_NUMARASI` | varchar | 51 | Customer order number ‡ |
| `SEVKIYAT_HESABI_KODU` | varchar | 17 | Shipping account code ‡ |
| `SEVKIYAT_HESABI_UNVANI` | varchar | 201 | Shipping account title ‡ |
| `SEVKIYAT_ADRESI_KODU` | varchar | 25 | Shipping address code ‡ |
| `SEVKIYAT_ADRESI_ACIKLAMASI` | varchar | 201 | Shipping address description ‡ |
| `ACIKLAMA_SATIRI_1` | varchar | 51 | Description line 1 ‡ |
| `TESLIM_SEKLI` | varchar | 13 | Delivery terms ‡ |
| `TASIYICI_KODU` | varchar | 13 | Carrier code ‡ |
| `VARYANT_KODU` | varchar | 25 | Variant code ‡ |
| `VARYANT_ADI` | varchar | 51 | Variant name ‡ |
| `PROJE_KODU` | varchar | 101 | Project code ‡ |
| `PROJE_ADI` | varchar | 101 | Project name ‡ |
| `FIS_PROJE_KODU` | varchar | 101 | Slip project code ‡ |
| `FIS_PROJE_ADI` | varchar | 101 | Slip project name ‡ |
| `YIL` | int |  | Year ‡ |
| `AY` | varchar | 50 | Month ‡ |

## LV_XXX_XX_SALES_INV_TRX

Sales invoice lines with customer/vendor, material, salesperson and cost details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record reference ‡ |
| `FATURA_TURU_NO` | smallint |  | Invoice type number ‡ |
| `FATURA_TURU` | varchar | 50 | Invoice type ‡ |
| `IRSALIYE_NO` | varchar | 17 | Delivery note number ‡ |
| `FATURA_NO` | varchar | 17 | Invoice number ‡ |
| `TARIH` | datetime |  | Date ‡ |
| `BELGE_NO` | varchar | 33 | Document number ‡ |
| `FATURA_TIPI` | varchar | 50 | Invoice category ‡ |
| `E_FATURA_STATU` | varchar | 100 | e-invoice (e-Fatura) status ‡ |
| `CARI_HESAP_KODU` | varchar | 17 | Customer/vendor account code ‡ |
| `CARI_HESAP_UNVANI` | varchar | 201 | Customer/vendor account title ‡ |
| `CARI_HESAP_VERGI_DAIRESI` | varchar | 31 | Customer/vendor tax office ‡ |
| `CARI_HESAP_VERGI_NUMARASI` | varchar | 16 | Customer/vendor tax number ‡ |
| `CH_OZEL_KODU` | varchar | 11 | Customer/vendor account special code ‡ |
| `CH_OZEL_KODU2` | varchar | 11 | Customer/vendor account special code 2 ‡ |
| `CH_OZEL_KODU3` | varchar | 11 | Customer/vendor account special code 3 ‡ |
| `CH_OZEL_KODU4` | varchar | 11 | Customer/vendor account special code 4 ‡ |
| `CH_OZEL_KODU5` | varchar | 11 | Customer/vendor account special code 5 ‡ |
| `CH_YETKI_KODU` | varchar | 11 | Customer/vendor account authorization code ‡ |
| `CH_SEHIR` | varchar | 21 | Customer/vendor city ‡ |
| `CH_ULKE` | varchar | 41 | Customer/vendor country ‡ |
| `CH_ILCE` | varchar | 51 | Customer/vendor district ‡ |
| `ODEME_PLANI_KODU` | varchar | 17 | Payment plan code ‡ |
| `ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Payment plan description ‡ |
| `ISYERI` | varchar | 61 | Division ‡ |
| `ISYERI_NO` | smallint |  | Division number ‡ |
| `BOLUM` | varchar | 61 | Department ‡ |
| `BOLUM_NO` | smallint |  | Department number ‡ |
| `FABRIKA` | varchar | 51 | Factory ‡ |
| `AMBAR` | varchar | 51 | Warehouse ‡ |
| `FATURA_OZEL_KODU` | varchar | 11 | Invoice special code ‡ |
| `FATURA_YETKI_KODU` | varchar | 11 | Invoice authorization code ‡ |
| `IRSALIYE_OZEL_KODU` | varchar | 11 | Delivery note special code ‡ |
| `IRSALIYE_YETKI_KODU` | varchar | 11 | Delivery note authorization code ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Salesperson code ‡ |
| `SATIS_ELEMANI_ADI` | varchar | 51 | Salesperson name ‡ |
| `MALZEME_OZEL_KODU` | varchar | 11 | Material special code ‡ |
| `MALZEME_OZEL_KODU2` | varchar | 11 | Material special code 2 ‡ |
| `MALZEME_OZEL_KODU3` | varchar | 11 | Material special code 3 ‡ |
| `MALZEME_OZEL_KODU4` | varchar | 11 | Material special code 4 ‡ |
| `MALZEME_OZEL_KODU5` | varchar | 11 | Material special code 5 ‡ |
| `MALZEME_YETKI_KODU` | varchar | 11 | Material authorization code ‡ |
| `SATIR_OZEL_KODU` | varchar | 17 | Line special code ‡ |
| `SATIR_OZEL_KODU2` | varchar | 41 | Line special code 2 ‡ |
| `SATIR_TURU` | varchar | 50 | Line type ‡ |
| `AY` | varchar | 50 | Month ‡ |
| `STOK_GRUP_KODU` | varchar | 41 | Stock group code ‡ |
| `STOK_GRUP_ADI` | varchar | 41 | Stock group name ‡ |
| `MALZEME_KODU` | varchar | 25 | Material code ‡ |
| `MALZEME_ACIKLAMASI` | varchar | 51 | Material description ‡ |
| `MAZLEME_ACIKLAMASI_2` | varchar | 201 | Material description 2 ‡ |
| `VARYANT_KODU` | varchar | 25 | Variant code ‡ |
| `VARYANT_ADI` | varchar | 51 | Variant name ‡ |
| `MIKTAR` | decimal(18 |  | Quantity ‡ |
| `NET_MIKTAR` | decimal(20 |  | Net quantity ‡ |
| `BIRIM_FIYAT` | decimal(38 |  | Unit price ‡ |
| `TUTAR` | decimal(38 |  | Amount ‡ |
| `INDIRIM` | float |  | Discount ‡ |
| `PROMOSYON` | float |  | Promotion ‡ |
| `MASRAF` | float |  | Expense ‡ |
| `KDV_ORANI` | float |  | VAT rate ‡ |
| `NET_SATIS_TUTARI` | float |  | Net sales amount ‡ |
| `KDV_MATRAHI` | float |  | VAT base ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Reporting currency exchange rate ‡ |
| `RD_BIRIM_FIYATI` | float |  | Unit price (RC) ‡ |
| `RD_TUTARI` | float |  | Amount (RC) ‡ |
| `RD_NET_SATIR_TUTARI` | float |  | Net line amount (RC) ‡ |
| `BIRIM_KODU` | varchar | 11 | Unit code ‡ |
| `BIRIM_SETI_KODU` | varchar | 25 | Unit set code ‡ |
| `SIPARIS_FIS_NO` | varchar | 17 | Order slip number ‡ |
| `SIPARIS_FIS_TARIHI` | datetime |  | Order slip date ‡ |
| `SATIR_ODEME_PLANI_KODU` | varchar | 17 | Line payment plan code ‡ |
| `SATIR_ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Line payment plan description ‡ |
| `CIKIS_MALIYETI` | float |  | Issue cost ‡ |
| `CIKIS_MALIYETI_RD` | float |  | Issue cost (RC) ‡ |
| `SATIR_ACIKLAMASI` | varchar | 251 | Line description ‡ |
| `SEVKIYAT_HESABI_KODU` | varchar | 17 | Shipping account code ‡ |
| `SEVKIYAT_HESABI_UNVANI` | varchar | 201 | Shipping account title ‡ |
| `SEVLIYAT_ADRESI_KODU` | varchar | 25 | Shipping address code ‡ |
| `SEVKIYAT_ADRESI_ACIKLAMASI` | varchar | 201 | Shipping address description ‡ |
| `DOKUMAN_IZLEME_NUMARASI` | varchar | 21 | Document tracking number ‡ |
| `SEVKIYAT_TURU` | varchar | 13 | Shipment type ‡ |
| `TASIYICI_KODU` | varchar | 13 | Carrier code ‡ |
| `PAKET_KOLI_NO` | varchar | 65 | Package number ‡ |
| `HIZMET_ACIKLAMASI` | varchar | 51 | Service description ‡ |
| `SATIR_NET_TUTARI` | decimal(18 |  | Net line amount ‡ |
| `SATIS_ELEMANI_KODU_SATIR` | varchar | 25 | Salesperson code (line) ‡ |
| `SATIS_ELEMANI_ADI_SATIR` | varchar | 51 | Salesperson name (line) ‡ |
| `ISLEM_DVZ_TURU` | varchar | 6 | Transaction currency type ‡ |
| `ISLEM_DVZ_BIRIM_FIYATI` | float |  | Unit price (TC) ‡ |
| `ISLEM_DVZ_TUTARI` | float |  | Amount (TC) ‡ |
| `ISLEM_DVZ_NET_ALIM_TUTARI` | float |  | Net purchase amount (TC) ‡ |
| `AYNO` | varchar | 2 | Month number ‡ |
| `YIL` | int |  | Year ‡ |
| `PROJE_KODU_SATIR` | varchar | 101 | Project code (line) ‡ |
| `PROJE_ADI_SATIR` | varchar | 101 | Project name (line) ‡ |
| `PROJE_KODU_GENEL` | varchar | 101 | Project code (general) ‡ |
| `PROJE_ADI_GENEL` | varchar | 101 | Project name (general) ‡ |
| `PROJE_OZEL_KODU_GENEL` | varchar | 11 | Project special code (general) ‡ |
| `PROJE_YETKI_KODU_GENEL` | varchar | 11 | Project authorization code (general) ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Cost center code ‡ |
| `TICARI_ISLEM_GRUBU` | varchar | 17 | Trading group ‡ |
| `MARKA_KODU` | varchar | 25 | Brand code ‡ |
| `MARKA_ACIKLAMASI` | varchar | 51 | Brand description ‡ |
| `BIRIM_NET_HACIM` | float |  | Unit net volume ‡ |
| `BIRIM_NET_AGIRLIK` | float |  | Unit net weight ‡ |
| `BIRIM_BRUT_HACIM` | float |  | Unit gross volume ‡ |
| `BIRIM_BRUT_AGIRLIK` | float |  | Unit gross weight ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Cost center description ‡ |
| `MUHASEBE_KODU` | varchar | 101 | G/L code ‡ |
| `MUHASEBE_HESABI` | varchar | 101 | G/L account ‡ |

## LV_XXX_XX_PURCHASE_INV_TRX

Purchase invoice lines with customer/vendor, material and import details ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FATURA_NO` | varchar | 17 | Invoice number ‡ |
| `TARIH` | datetime |  | Date ‡ |
| `BELGE_NO` | varchar | 33 | Document number ‡ |
| `FATURA_TURU` | varchar | 50 | Invoice type ‡ |
| `FATURA_TURU_NO` | smallint |  | Invoice type number ‡ |
| `IRSALIYE_NO` | varchar | 17 | Delivery note number ‡ |
| `ISYERI` | varchar | 61 | Division ‡ |
| `ISYERI_NO` | smallint |  | Division number ‡ |
| `BOLUM` | varchar | 61 | Department ‡ |
| `BOLUM_NO` | smallint |  | Department number ‡ |
| `FABRIKA` | varchar | 51 | Factory ‡ |
| `AMBAR` | varchar | 51 | Warehouse ‡ |
| `FATURA_OZEL_KODU` | varchar | 11 | Invoice special code ‡ |
| `FATURA_YETKI_KODU` | varchar | 11 | Invoice authorization code ‡ |
| `SATIS_ELEMANI_KODU` | varchar | 25 | Salesperson code ‡ |
| `SATIS_ELEMANI_ADI` | varchar | 51 | Salesperson name ‡ |
| `ODEME_PLANI_KODU` | varchar | 17 | Payment plan code ‡ |
| `ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Payment plan description ‡ |
| `TICARI_ISLEM_GRUP_KODU` | varchar | 17 | Trading group code ‡ |
| `TICARI_ISLEM_GRUP_ACIKLAMASI` | varchar | 51 | Trading group description ‡ |
| `CARI_HESAP_KODU` | varchar | 17 | Customer/vendor account code ‡ |
| `CARI_HESAP_UNVANI` | varchar | 201 | Customer/vendor account title ‡ |
| `CARI_HESAP_VERGI_DAIRESI` | varchar | 31 | Customer/vendor tax office ‡ |
| `CARI_HESAP_VERGI_NUMARASI` | varchar | 16 | Customer/vendor tax number ‡ |
| `CARI_OZEL_KODU` | varchar | 11 | Customer/vendor special code ‡ |
| `CARI_YETKI_KODU` | varchar | 11 | Customer/vendor authorization code ‡ |
| `CARI_OZEL_KODU2` | varchar | 11 | Customer/vendor special code 2 ‡ |
| `CARI_OZEL_KODU3` | varchar | 11 | Customer/vendor special code 3 ‡ |
| `CARI_OZEL_KODU4` | varchar | 11 | Customer/vendor special code 4 ‡ |
| `CARI_OZEL_KODU5` | varchar | 11 | Customer/vendor special code 5 ‡ |
| `CARI_SEHIR` | varchar | 21 | Customer/vendor city ‡ |
| `CARI_ULKE` | varchar | 41 | Customer/vendor country ‡ |
| `SATIR_TURU` | varchar | 50 | Line type ‡ |
| `MALZEME_KODU` | varchar | 25 | Material code ‡ |
| `MALZEME_ACIKLAMASI` | varchar | 51 | Material description ‡ |
| `MALZEME_ACIKLAMASI2` | varchar | 201 | Material description 2 ‡ |
| `MALZEME_OZEL_KODU` | varchar | 11 | Material special code ‡ |
| `MALZEME_OZEL_KODU2` | varchar | 11 | Material special code 2 ‡ |
| `MALZEME_OZEL_KODU3` | varchar | 11 | Material special code 3 ‡ |
| `MALZEME_OZEL_KODU4` | varchar | 11 | Material special code 4 ‡ |
| `MALZEME_OZEL_KODU5` | varchar | 11 | Material special code 5 ‡ |
| `MIKTAR` | float |  | Quantity ‡ |
| `BIRIM_KODU` | varchar | 11 | Unit code ‡ |
| `BIRIM_SETI_KODU` | varchar | 25 | Unit set code ‡ |
| `NET_ALIM_MIKTAR` | float |  | Net purchase quantity ‡ |
| `DURUM` | varchar | 50 | Status ‡ |
| `STOK_GRUP_KODU` | varchar | 41 | Stock group code ‡ |
| `STOK_GRUP_ADI` | varchar | 41 | Stock group name ‡ |
| `BIRIM_FIYAT` | float |  | Unit price ‡ |
| `TUTAR` | float |  | Amount ‡ |
| `INDIRIM` | decimal(38 |  | Discount ‡ |
| `PROMOSYON` | float |  | Promotion ‡ |
| `MASRAF` | decimal(38 |  | Expense ‡ |
| `KDV_ORANI` | float |  | VAT rate ‡ |
| `SATIR_NET_TUTARI` | float |  | Net line amount ‡ |
| `NET_ALIM_TUTARI` | float |  | Net purchase amount ‡ |
| `KDV_MATRAHI` | float |  | VAT base ‡ |
| `RAPORLAMA_DOVIZ_KURU` | float |  | Reporting currency exchange rate ‡ |
| `RD_BIRIM_FIYATI` | float |  | Unit price (RC) ‡ |
| `RD_TUTARI` | float |  | Amount (RC) ‡ |
| `RD_NET_SATIR_TUTARI` | float |  | Net line amount (RC) ‡ |
| `RD_NET_ALIM_TUTARI` | float |  | Net purchase amount (RC) ‡ |
| `ISLEM_DVZ_TURU` | varchar | 6 | Transaction currency type ‡ |
| `ISLEM_DVZ_BIRIM_FIYATI` | float |  | Unit price (TC) ‡ |
| `ISLEM_DVZ_TUTAR` | float |  | Amount (TC) ‡ |
| `ISLEM_DVZ_NET_ALIM_TUTARI` | float |  | Net purchase amount (TC) ‡ |
| `CEVRIM_KATSYISI_2` | float |  | Conversion factor 2 ‡ |
| `SATIR_OZEL_KODU` | varchar | 17 | Line special code ‡ |
| `SATIR_OZEL_KODU2` | varchar | 41 | Line special code 2 ‡ |
| `SATIR_OZEL_KODU_ACIKLAMASI` | varchar | 41 | Line special code description ‡ |
| `FATURA_TIPI` | varchar | 50 | Invoice category ‡ |
| `E_FATURA_STATU` | varchar | 100 | e-invoice (e-Fatura) status ‡ |
| `TESLIMAT_KODU` | varchar | 11 | Delivery code ‡ |
| `TESLIMAT_ACIKLAMASI` | varchar | 41 | Delivery description ‡ |
| `CIKIS_IZLEME_NUMARASI` | varchar | 25 | Issue tracking number ‡ |
| `SIPARIS_FIS_NO` | varchar | 17 | Order slip number ‡ |
| `SIPARIS_FIS_TARIHI` | datetime |  | Order slip date ‡ |
| `SATIR_ODEME_PLANI_KODU` | varchar | 17 | Line payment plan code ‡ |
| `SATIR_ODEME_PLANI_ACIKLAMASI` | varchar | 201 | Line payment plan description ‡ |
| `EK_VERGI_ORANI` | float |  | Additional tax rate ‡ |
| `EK_VERGI_TUTARI` | float |  | Additional tax amount ‡ |
| `HESAPLANAN_EK_VERGI` | float |  | Calculated additional tax ‡ |
| `EK_VERGI_MALIYETI` | float |  | Additional tax cost ‡ |
| `EK_VERGI_IADE_MALIYETI` | float |  | Additional tax return cost ‡ |
| `RD_EK_VERGI_MALIYETI` | float |  | Additional tax cost (RC) ‡ |
| `RD_EK_VERGI_IADE_MALIYETI` | float |  | Additional tax return cost (RC) ‡ |
| `IADE_ISLEMI_MALIYET_TURU` | varchar | 50 | Return transaction cost type ‡ |
| `IADE_MALIYETI` | float |  | Return cost ‡ |
| `DOVIZLI_IADE_MALIYETI` | float |  | Return cost in foreign currency ‡ |
| `CIKIS_MALIYETI` | float |  | Issue cost ‡ |
| `DOVIZLI_CIKIS_MALIYETI` | float |  | Issue cost in foreign currency ‡ |
| `IADE_MIKTARI` | float |  | Return quantity ‡ |
| `SEVKIYAT_HESABI_KODU` | varchar | 17 | Shipping account code ‡ |
| `SEVKIYAT_HESABI_UNVANI` | varchar | 201 | Shipping account title ‡ |
| `SEVKIYAT_ADRESI_KODU` | varchar | 25 | Shipping address code ‡ |
| `SEVKIYAT_ADRESI_ACIKLAMASI` | varchar | 201 | Shipping address description ‡ |
| `ACIKLAMA_1` | varchar | 51 | Description 1 ‡ |
| `ACIKLAMA_2` | varchar | 51 | Description 2 ‡ |
| `ACIKLAMA_3` | varchar | 51 | Description 3 ‡ |
| `ACIKLAMA_4` | varchar | 51 | Description 4 ‡ |
| `DOKUMAN_IZLEME_NUMARASI` | varchar | 21 | Document tracking number ‡ |
| `SEVKIYAT_TURU` | varchar | 13 | Shipment type ‡ |
| `SEVKIYAT_TURU_ACIKLAMASI` | varchar | 51 | Shipping type description ‡ |
| `TASIYICI_KODU` | varchar | 13 | Carrier code ‡ |
| `TASIYICI_ACIKLAMASI` | varchar | 51 | Carrier description ‡ |
| `PAKET_KOLI_NO` | varchar | 65 | Package number ‡ |
| `ITH_GENEL_OPERASYON_FIS_TIPI` | varchar | 100 | Import: general operation slip type ‡ |
| `ITH_OPERASYON_DOSYA_KODU` | varchar | 25 | Import: operation file code ‡ |
| `ITH_OPERASYON_DOSYA_ADI` | varchar | 51 | Import: operation file name ‡ |
| `ITH_GENEL_ULKE_TIPI` | smallint |  | Import: general country type ‡ |
| `ITH_GENEL_ULKE_KODU` | varchar | 13 | Import: general country code ‡ |
| `ITH_GENEL_ULKE_ADI` | varchar | 41 | Import: general country name ‡ |
| `ITH_GENEL_ODEME_TIPI_KODU` | varchar | 13 | Import: general payment type code ‡ |
| `ITH_GENEL_ODEME_TIPI_ADI` | varchar | 51 | Import: general payment type name ‡ |
| `ITH_GENEL_GUMRUK_KODU` | int |  | Import: general customs office code ‡ |
| `ITH_GENEL_GUMRUK_ADI` | int |  | Import: general customs office name ‡ |
| `ITH_GUMRUK_BYN_NO` | varchar | 25 | Import: customs declaration number ‡ |
| `ITH_GUMRUK_BYN_TARIHI` | datetime |  | Import: customs declaration date ‡ |
| `ITH_GENEL_ARAC_PLAKASI` | varchar | 25 | Import: general vehicle plate ‡ |
| `ITH_GENEL_SONUC_TARIHI` | int |  | Import: general completion date ‡ |
| `ITH_GENEL_TESLIM_KODU` | varchar | 13 | Import: general delivery code ‡ |
| `ITH_GENEL_TESLIM_ADI` | varchar | 51 | Import: general delivery name ‡ |
| `ITH_YUKLEME_ACENTASI_KODU` | varchar | 13 | Import: loading agency code ‡ |
| `ITH_YUKLEME_ACENTASI_ADI` | varchar | 51 | Import: loading agency name ‡ |
| `ITH_GENEL_NAKLIYE_TUTARI` | float |  | Import: general freight amount ‡ |
| `ITH_GENEL_SIGORTA_TUTARI` | float |  | Import: general insurance amount ‡ |
| `ITH_SATIR_GUMRUK_KODU` | int |  | Import: line customs office code ‡ |
| `ITH_SATIR_GUMRUK_ADI` | int |  | Import: line customs office name ‡ |
| `ITH_SATIR_EXIM_KREDI_KODU` | varchar | 25 | Import: line Eximbank credit code ‡ |
| `ITH_SATIR_EXIM_KREDI_ADI` | varchar | 51 | Import: line Eximbank credit name ‡ |
| `ITH_SATIR_GUMRUK_BYN_NO` | varchar | 25 | Import: line customs declaration number ‡ |
| `ITH_SATIR_GUMRUK_BYN_TARIHI` | datetime |  | Import: line customs declaration date ‡ |
| `ITH_SATIR_EXIMBANK_PARITESI` | float |  | Import: line Eximbank parity ‡ |
| `ITH_SATIR_IPL_PARITESI` | float |  | Import: line IPL parity ‡ |
| `ITH_SATIR_HEDEF_ULKE_TIPI` | smallint |  | Import: line destination country type ‡ |
| `ITH_SATIR_HEDEF_ULKE_KODU` | varchar | 13 | Import: line destination country code ‡ |
| `ITH_SATIR_HEDEF_ULKE_ADI` | varchar | 41 | Import: line destination country name ‡ |
| `ITH_SATIR_CIF_BEDELI` | float |  | Import: line CIF value ‡ |
| `SATIR_ACIKLAMA` | varchar | 251 | Line description ‡ |
| `MUHASEBE_KODU` | varchar | 101 | G/L code ‡ |
| `MUHASEBE_ADI` | varchar | 101 | G/L name ‡ |
| `MASRAF_MERK_KODU` | varchar | 101 | Cost center code ‡ |
| `MASRAF_MERK_ACIKLAMA` | varchar | 101 | Cost center description ‡ |
| `PROJE_KODU_GENEL` | varchar | 101 | Project code (general) ‡ |
| `PROJE_ADI_GENEL` | varchar | 101 | Project name (general) ‡ |
| `PROJE_OZEL_KODU_GENEL` | varchar | 11 | Project special code (general) ‡ |
| `PROJE_YETKI_KODU_GENEL` | varchar | 11 | Project authorization code (general) ‡ |
| `PROJE_BASLANGIC_TARIHI_GENEL` | datetime |  | Project start date (general) ‡ |
| `PROJE_BITIS_TARIHI_GENEL` | datetime |  | Project end date (general) ‡ |
| `PROJE_SORUMLUSU_GENEL` | varchar | 81 | Project owner (general) ‡ |
| `VARYANT_KODU` | varchar | 25 | Variant code ‡ |
| `VARYANT_ADI` | varchar | 51 | Variant name ‡ |
| `PROJE_KODU` | varchar | 101 | Project code ‡ |
| `PROJE_ADI` | varchar | 101 | Project name ‡ |

## LV_XXX_ORDER_ITEMS

Material lines of orders with fields from the linked cards and slips ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD` | int |  | Period number ‡ |
| `CLASS_ACTIVE` | smallint |  | Material class: material card status (0: Active, 1: Inactive) ‡ |
| `CLASS_ACTIVE_ADI` | varchar | 35 | Material class: material card status (as text) ‡ |
| `CLASS_CARDTYPE` | smallint |  | Material class: material card type (1: (TM) Trade good; 2: (KK) Mixed package; 3: (DM) Deposit good; 4: (SK) Fixed asset; 10: (HM) Raw material; 11: (YM) Semi-finished good; 12: (MM) Finished good; 13: (TK) Consumable; 20: (MS) Material class (general); 21: (MT) Material class (tabular)) ‡ |
| `CLASS_CARDTYPE_TIPI` | varchar | 49 | Material class: material card type (as text) ‡ |
| `CLASS_CODE` | varchar | 25 | Material class: material card code ‡ |
| `CLASS_NAME` | varchar | 51 | Material class: material card description ‡ |
| `CLASS_STGRPCODE` | varchar | 25 | Material class: material group code ‡ |
| `CLASS_PRODUCERCODE` | varchar | 101 | Material class: manufacturer code ‡ |
| `CLASS_SPECODE` | varchar | 11 | Material class: special code ‡ |
| `CLASS_CYPHCODE` | varchar | 11 | Material class: authorization code ‡ |
| `ITEMS_ACTIVE` | smallint |  | Material card status (0: Active, 1: Inactive) ‡ |
| `ITEMS_ACTIVE_ADI` | varchar | 35 | Material card status (as text) ‡ |
| `ITEMS_CARDTYPE` | smallint |  | Material card type (1: (TM) Trade good; 2: (KK) Mixed package; 3: (DM) Deposit good; 4: (SK) Fixed asset; 10: (HM) Raw material; 11: (YM) Semi-finished good; 12: (MM) Finished good; 13: (TK) Consumable; 20: (MS) Material class (general); 21: (MT) Material class (tabular)) ‡ |
| `ITEMS_MALZEME_TIPI` | varchar | 49 | Material: card type name ‡ |
| `ITEMS_CODE` | varchar | 25 | Material card code ‡ |
| `ITEMS_NAME` | varchar | 51 | Material card description ‡ |
| `ITEMS_STGRPCODE` | varchar | 25 | Material group code ‡ |
| `ITEMS_PRODUCERCODE` | varchar | 101 | Material: manufacturer code ‡ |
| `ITEMS_SPECODE` | varchar | 11 | Material: special code ‡ |
| `ITEMS_CYPHCODE` | varchar | 11 | Material: authorization code ‡ |
| `ITEMS_TRACKTYPE` | smallint |  | Material: tracking method (0: No tracking, 1: By lot number, 2: By serial number) ‡ |
| `ITEMS_IZLEME_TURU` | varchar | 41 | Material: tracking type name ‡ |
| `UNITSETF_CODE` | varchar | 25 | Unit set code ‡ |
| `UNITSETF_NAME` | varchar | 51 | Unit set description ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Unit set: special code ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Unit set: authorization code ‡ |
| `UNITSETL_CODE` | varchar | 11 | Unit: unit code ‡ |
| `UNITSETL_NAME` | varchar | 51 | Unit: unit description ‡ |
| `ITMUNITA_2_KATSAYI` | float |  | Conversion factor of the 2nd unit ‡ |
| `UNITSETL_2_CODE` | varchar | 11 | 2nd unit: unit code ‡ |
| `UNITSETL_2_NAME` | varchar | 51 | 2nd unit: unit description ‡ |
| `ITMUNITA_3_KATSAYI` | float |  | Conversion factor of the 3rd unit ‡ |
| `UNITSETL_3_CODE` | varchar | 11 | 3rd unit: unit code ‡ |
| `UNITSETL_3_NAME` | varchar | 51 | 3rd unit: unit description ‡ |
| `ITMUNITA_LINENR` | smallint |  | Material unit: line number ‡ |
| `ITMUNITA_BARCODE` | varchar | 101 | Material unit: barcode ‡ |
| `ITMUNITA_WIDTH` | float |  | Material unit: width ‡ |
| `WIDTH_CODE` | varchar | 11 | Unit code of the width ‡ |
| `ITMUNITA_LENGTH` | float |  | Material unit: length ‡ |
| `LENGTH_CODE` | varchar | 11 | Unit code of the length ‡ |
| `ITMUNITA_HEIGHT` | float |  | Material unit: height ‡ |
| `HEIGHT_CODE` | varchar | 11 | Unit code of the height ‡ |
| `ITMUNITA_AREA` | float |  | Material unit: area ‡ |
| `AREA_CODE` | varchar | 11 | Unit code of the area ‡ |
| `ITMUNITA_VOLUME_` | float |  | Material unit: volume ‡ |
| `VOLUME_CODE` | varchar | 11 | Unit code of the volume ‡ |
| `ITMUNITA_GROSSVOLUME` | float |  | Material unit: gross volume ‡ |
| `GROSSVOLUME_CODE` | varchar | 11 | Unit code of the gross volume ‡ |
| `ITMUNITA_WEIGHT` | float |  | Material unit: weight ‡ |
| `WEIGHT_CODE` | varchar | 11 | Unit code of the weight ‡ |
| `ITMUNITA_GROSSWEIGHT` | float |  | Material unit: gross weight ‡ |
| `GROSSWEIGHT_CODE` | varchar | 11 | Unit code of the gross weight ‡ |
| `ITMUNITA_CONVFACT1` | float |  | Material unit: conversion factor ‡ |
| `ITMUNITA_CONVFACT2` | float |  | Material unit: conversion factor ‡ |
| `ORFLINE_LOGICALREF` | int |  | Order line: record number ‡ |
| `ORFLINE_LINETYPE` | smallint |  | Order line: line type (0: Material line; 1: Promotion; 2: Discount; 3: Expense; 4: Service; 5: Deposit; 6: Mixed package line; 7: Mixed package detail; 8: Fixed asset line) ‡ |
| `ORFLINE_SATIR_TURU` | varchar | 39 | Order line: line type name ‡ |
| `ORFLINE_PREVLINEREF` | int |  | Order line: parent material class line reference ‡ |
| `ORFLINE_PREVLINENO` | smallint |  | Order line: parent material class line number ‡ |
| `ORFLINE_TRCODE` | smallint |  | Order line: slip type (1: Sales orders received; 2: Purchase orders placed) ‡ |
| `ORFLINE_DATE_` | datetime |  | Order line: date ‡ |
| `ORFLINE_YEAR` | int |  | Year of the order line date ‡ |
| `ORFLINE_HALF` | int |  | Half-year of the order line date ‡ |
| `ORFLINE_QUARTER` | int |  | Quarter of the order line date ‡ |
| `ORFLINE_MONTH` | int |  | Month of the order line date ‡ |
| `ORFLINE_WEEK` | int |  | Week of the order line date ‡ |
| `ORFLINE_DAY` | int |  | Day of the order line date ‡ |
| `ORFLINE_TIME_` | int |  | Order line: time ‡ |
| `ORFLINE_GLOBTRANS` | smallint |  | Order line: discount / expense and promotion lines (0: Line; 1: General) ‡ |
| `ORFLINE_SOURCEINDEX` | smallint |  | Order line: warehouse number ‡ |
| `ORFLINE_SOURCECOSTGRP` | smallint |  | Order line: warehouse cost group ‡ |
| `ORFLINE_ORDFICHEREF` | int |  | Order line: order slip reference ‡ |
| `ORFLINE_LINENO_` | smallint |  | Order line: line number ‡ |
| `ORFLINE_CLIENTREF` | int |  | Order line: customer/vendor account reference ‡ |
| `ORFLINE_SPECODE` | varchar | 17 | Order line: special code ‡ |
| `ORFLINE_DELVRYCODE` | varchar | 11 | Order line: delivery code ‡ |
| `ORFLINE_INPUT_AMOUNT` | float |  | Order line: quantity (receipts) ‡ |
| `ORFLINE_OUTPUT_AMOUNT` | float |  | Order line: quantity (issues) ‡ |
| `ORFLINE_INPUT_PRICE` | float |  | Order line: price (receipts) ‡ |
| `ORFLINE_OUTPUT_PRICE` | float |  | Order line: price (issues) ‡ |
| `ORFLINE_INPUT_TOTAL` | float |  | Order line: total (receipts) ‡ |
| `ORFLINE_OUTPUT_TOTAL` | float |  | Order line: total (issues) ‡ |
| `ORFLINE_PRCURR` | smallint |  | Order line: pricing currency exchange rate ‡ |
| `ORFLINE_INPUT_PRPRICE` | float |  | Order line: price (pricing currency) (receipts) ‡ |
| `ORFLINE_OUTPUT_PRPRICE` | float |  | Order line: price (pricing currency) (issues) ‡ |
| `ORFLINE_TRCURR` | smallint |  | Order line: TC type ‡ |
| `ORFLINE_TRRATE` | float |  | Order line: transaction currency exchange rate ‡ |
| `ORFLINE_REPORTRATE` | float |  | Order line: price (reporting currency) ‡ |
| `ORFLINE_INPUT_DISTCOST` | float |  | Order line: cost distributed to the line (mixed package) (receipts) ‡ |
| `ORFLINE_OUTPUT_DISTCOST` | float |  | Order line: cost distributed to the line (mixed package) (issues) ‡ |
| `ORFLINE_INPUT_DISTDISC` | float |  | Order line: discount distributed to the line (mixed package) (receipts) ‡ |
| `ORFLINE_OUTPUT_DISTDISC` | float |  | Order line: discount distributed to the line (mixed package) (issues) ‡ |
| `ORFLINE_INPUT_DISTEXP` | float |  | Order line: expense distributed to the line (mixed package) (receipts) ‡ |
| `ORFLINE_OUTPUT_DISTEXP` | float |  | Order line: expense distributed to the line (mixed package) (issues) ‡ |
| `ORFLINE_INPUT_DISTPROM` | float |  | Order line: promotion distributed to the line (mixed package) (receipts) ‡ |
| `ORFLINE_OUTPUT_DISTPROM` | float |  | Order line: promotion distributed to the line (mixed package) (issues) ‡ |
| `ORFLINE_DISCPER` | float |  | Order line: discount percentage ‡ |
| `ORFLINE_LINEEXP` | varchar | 251 | Order line: line description ‡ |
| `ORFLINE_UOMREF` | int |  | Order line: unit reference ‡ |
| `ORFLINE_USREF` | int |  | Order line: unit set reference ‡ |
| `ORFLINE_UINFO1` | float |  | Order line: conversion factor ‡ |
| `ORFLINE_UINFO2` | float |  | Order line: conversion factor ‡ |
| `ORFLINE_VATINC` | smallint |  | Order line: VAT included / excluded ‡ |
| `ORFLINE_VAT` | float |  | Order line: VAT ‡ |
| `ORFLINE_INPUT_VATAMNT` | float |  | Order line: net VAT amount (receipts) ‡ |
| `ORFLINE_OUTPUT_VATAMNT` | float |  | Order line: net VAT amount (issues) ‡ |
| `ORFLINE_INPUT_VATMATRAH` | float |  | Order line: VAT base (receipts) ‡ |
| `ORFLINE_OUTPUT_VATMATRAH` | float |  | Order line: VAT base (issues) ‡ |
| `ORFLINE_CANCELLED` | smallint |  | Order line: canceled ‡ |
| `ORFLINE_INPUT_LINENET` | float |  | Order line: net line total (receipts) ‡ |
| `ORFLINE_OUTPUT_LINENET` | float |  | Order line: net line total (issues) ‡ |
| `ORFICHE_TRCODE` | smallint |  | Order: slip type (1: Sales orders received; 2: Purchase orders placed) ‡ |
| `ORFICHE_TRCODE_ADI` | varchar | 45 | Order: slip type (as text) ‡ |
| `ORFICHE_FICHENO` | varchar | 17 | Order: slip number ‡ |
| `ORFICHE_DATE_` | datetime |  | Order: date ‡ |
| `ORFICHE_TIME_` | int |  | Order: time ‡ |
| `ORFICHE_DOCODE` | varchar | 33 | Order: document number ‡ |
| `ORFICHE_SPECODE` | varchar | 11 | Order: special code ‡ |
| `ORFICHE_CYPHCODE` | varchar | 11 | Order: authorization code ‡ |
| `ORFICHE_STATUS` | smallint |  | Order: approval status (1: Proposal, 2: Cannot be shipped, 4: Can be shipped) ‡ |
| `ORFICHE_STATUS_ADI` | varchar | 35 | Order: approval information (as text) ‡ |
| `FORFICHE_CLIENTREF` | int |  | Order: customer/vendor account reference ‡ |
| `ORFICHE_RECVREF` | int |  | Order: receiving customer account reference ‡ |
| `ORFICHE_INPUT_ADDDISCOUNTS` | float |  | Order: additional discounts (receipts) ‡ |
| `ORFICHE_OUTPUT_ADDDISCOUNTS` | float |  | Order: additional discounts (issues) ‡ |
| `ORFICHE_INPUT_TOTALDISCOUNTS` | float |  | Order: total discounts (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALDISCOUNTS` | float |  | Order: total discounts (issues) ‡ |
| `ORFICHE_INPUT_TOTALDISCOUNTED` | float |  | Order: line total of discounts (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALDISCOUNTED` | float |  | Order: line total of discounts (issues) ‡ |
| `ORFICHE_INPUT_ADDEXPENSES` | float |  | Order: additional expenses (receipts) ‡ |
| `ORFICHE_OUTPUT_ADDEXPENSES` | float |  | Order: additional expenses (issues) ‡ |
| `ORFICHE_INPUT_TOTALEXPENSES` | float |  | Order: total expenses (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALEXPENSES` | float |  | Order: total expenses (issues) ‡ |
| `ORFICHE_INPUT_TOTALPROMOTIONS` | float |  | Order: total promotions (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALPROMOTIONS` | float |  | Order: total promotions (issues) ‡ |
| `ORFICHE_INPUT_TOTALVAT` | float |  | Order: total VAT (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALVAT` | float |  | Order: total VAT (issues) ‡ |
| `ORFICHE_INPUT_GROSSTOTAL` | float |  | Order: total (receipts) ‡ |
| `ORFICHE_OUTPUT_GROSSTOTAL` | float |  | Order: total (issues) ‡ |
| `ORFICHE_INPUT_NETTOTAL` | float |  | Order: net total (receipts) ‡ |
| `ORFICHE_OUTPUT_NETTOTAL` | float |  | Order: net total (issues) ‡ |
| `ORFICHE_REPORTRATE` | float |  | Order: RC exchange rate ‡ |
| `ORFICHE_INPUT_REPORTNET` | float |  | Order: RC amount (receipts) ‡ |
| `ORFICHE_OUTPUT_REPORTNET` | float |  | Order: RC amount (issues) ‡ |
| `ORFICHE_TRCURR` | smallint |  | Order: TC type ‡ |
| `ORFICHE_TRRATE` | float |  | Order: transaction currency exchange rate ‡ |
| `ORFICHE_INPUT_TRNET` | float |  | Order: transaction currency amount (receipts) ‡ |
| `ORFICHE_OUTPUT_TRNET` | float |  | Order: transaction currency amount (issues) ‡ |
| `ORFICHE_CANCELLED` | smallint |  | Order: canceled ‡ |
| `ORFICHE_CANCELLED_AÇIKLAMA` | varchar | 43 | Order: canceled (as text) ‡ |
| `SHIPINFO_CODE` | varchar | 25 | Shipping address: code ‡ |
| `SHIPINFO_NAME` | varchar | 201 | Shipping address: description ‡ |
| `SHIPINFO_SPECODE` | varchar | 11 | Shipping address: special code ‡ |
| `SHIPINFO_CYPHCODE` | varchar | 11 | Shipping address: authorization code ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Warehouse: number ‡ |
| `CAPIWHOUSE_NAME` | varchar | 51 | Warehouse: name/description ‡ |
| `CAPIDIV_NR` | smallint |  | Division: number ‡ |
| `CAPIDIV_NAME` | varchar | 61 | Division: name/description ‡ |
| `CAPIDEPT_NR` | smallint |  | Department: number ‡ |
| `CAPIDEPT_NAME` | varchar | 61 | Department: name/description ‡ |
| `CLCARD_CODE` | varchar | 17 | Customer/vendor account code ‡ |
| `CLCARD_DEFINITION_` | varchar | 201 | Customer/vendor account title ‡ |
| `CLCARD_SPECODE` | varchar | 11 | Customer/vendor account: special code ‡ |
| `CLCARD_TAXOFFICE` | varchar | 31 | Customer/vendor account: tax office ‡ |
| `CLCARD_TAXNR` | varchar | 16 | Customer/vendor account: tax number ‡ |
| `CLCARD_CYPHCODE` | varchar | 11 | Customer/vendor account: authorization code ‡ |
| `CLCARD_INCHARGE` | varchar | 41 | Customer/vendor account: contact person ‡ |
| `CLCARD_ACTIVE` | smallint |  | Customer/vendor account: status (0: In use, 1: Not in use) ‡ |
| `CLCARD_ACTIVE_ADI` | varchar | 35 | Customer/vendor account: status (as text) ‡ |
| `CLCARD_CITY` | varchar | 21 | Customer/vendor account: city name ‡ |
| `CLCARD_TRADINGGRP` | varchar | 17 | Customer/vendor account: trading group ‡ |
| `CLCARD_CARDTYPE` | smallint |  | Customer/vendor account: card type (1: Customer, 2: Vendor, 3: Customer and vendor) ‡ |
| `CLCARD_CARDTYPE_ADI` | varchar | 40 | Customer/vendor account: card type (as text) ‡ |
| `PAYPLANS_CODE` | varchar | 17 | Payment plan code ‡ |
| `PAYPLANS_DEFINITION_` | varchar | 201 | Payment plan description ‡ |
| `PAYPLANS_SPECODE` | varchar | 11 | Payment plan: special code ‡ |
| `PAYPLANS_CYPHCODE` | varchar | 11 | Payment plan: authorization code ‡ |
| `PROJECT_CODE` | varchar | 101 | Project code ‡ |
| `PROJECT_NAME` | varchar | 101 | Project description ‡ |
| `EMCENTER_CODE` | varchar | 101 | Cost center: overhead code ‡ |
| `EMCENTER_DEFINITION_` | varchar | 101 | Cost center: overhead description ‡ |
| `SLSMAN_CODE` | varchar | 25 | Salesperson code ‡ |
| `SLSMAN_DEFINITION_` | varchar | 51 | Salesperson description ‡ |

## LV_XXX_ORDER_SERVICE

Service lines of orders with fields from the linked cards and slips ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD` | int |  | Period number ‡ |
| `SRVCARD_ACTIVE` | smallint |  | Service card: 0: In use, 1: Not in use ‡ |
| `SRVCARD_ACTIVE_ADI` | varchar | 35 | Service card: 0: In use, 1: Not in use (as text) ‡ |
| `SRVCARD_CARDTYPE` | smallint |  | Service card: card type (1: Services received, 2: Services provided) ‡ |
| `SRVCARD_CODE` | varchar | 25 | Service card code ‡ |
| `SRVCARD_DEFINITION_` | varchar | 51 | Service card description ‡ |
| `SRVCARD_SPECODE` | varchar | 11 | Service card: special code ‡ |
| `SRVCARD_CYPHCODE` | varchar | 11 | Service card: authorization code ‡ |
| `UNITSETF_CODE` | varchar | 25 | Unit set code ‡ |
| `UNITSETF_NAME` | varchar | 51 | Unit set description ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Unit set: special code ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Unit set: authorization code ‡ |
| `UNITSETL_CODE` | varchar | 11 | Unit: unit code ‡ |
| `UNITSETL_NAME` | varchar | 51 | Unit: unit description ‡ |
| `UNITSETL_2_CODE` | varchar | 11 | 2nd unit: unit code ‡ |
| `UNITSETL_2_NAME` | varchar | 51 | 2nd unit: unit description ‡ |
| `UNITSETL_3_CODE` | varchar | 11 | 3rd unit: unit code ‡ |
| `UNITSETL_3_NAME` | varchar | 51 | 3rd unit: unit description ‡ |
| `SRVUNITA_LINENR` | smallint |  | Service unit: line number ‡ |
| `ORFLINE_LOGICALREF` | int |  | Order line: record number ‡ |
| `ORFLINE_LINETYPE` | smallint |  | Order line: line type (0: Material line; 1: Promotion; 2: Discount; 3: Expense; 4: Service; 5: Deposit; 6: Mixed package line; 7: Mixed package detail; 8: Fixed asset line) ‡ |
| `ORFLINE_SATIR_TURU` | varchar | 39 | Order line: line type name ‡ |
| `ORFLINE_PREVLINEREF` | int |  | Order line: parent material class line reference ‡ |
| `ORFLINE_PREVLINENO` | smallint |  | Order line: parent material class line number ‡ |
| `ORFLINE_TRCODE` | smallint |  | Order line: slip type (1: Sales orders received; 2: Purchase orders placed) ‡ |
| `ORFLINE_DATE_` | datetime |  | Order line: date ‡ |
| `ORFLINE_YEAR` | int |  | Year of the order line date ‡ |
| `ORFLINE_HALF` | int |  | Half-year of the order line date ‡ |
| `ORFLINE_QUARTER` | int |  | Quarter of the order line date ‡ |
| `ORFLINE_MONTH` | int |  | Month of the order line date ‡ |
| `ORFLINE_WEEK` | int |  | Week of the order line date ‡ |
| `ORFLINE_DAY` | int |  | Day of the order line date ‡ |
| `ORFLINE_TIME_` | int |  | Order line: time ‡ |
| `ORFLINE_GLOBTRANS` | smallint |  | Order line: discount / expense and promotion lines (0: Line; 1: General) ‡ |
| `ORFLINE_SOURCEINDEX` | smallint |  | Order line: warehouse number ‡ |
| `ORFLINE_SOURCECOSTGRP` | smallint |  | Order line: warehouse cost group ‡ |
| `ORFLINE_ORDFICHEREF` | int |  | Order line: order slip reference ‡ |
| `ORFLINE_LINENO_` | smallint |  | Order line: line number ‡ |
| `ORFLINE_CLIENTREF` | int |  | Order line: customer/vendor account reference ‡ |
| `ORFLINE_SPECODE` | varchar | 17 | Order line: special code ‡ |
| `ORFICHE_STATUS` | smallint |  | Order: approval status (1: Proposal, 2: Cannot be shipped, 4: Can be shipped) ‡ |
| `ORFICHE_STATUS_ADI` | varchar | 35 | Order: approval information (as text) ‡ |
| `ORFLINE_DELVRYCODE` | varchar | 11 | Order line: delivery code ‡ |
| `ORFLINE_INPUT_AMOUNT` | float |  | Order line: quantity (receipts) ‡ |
| `ORFLINE_OUTPUT_AMOUNT` | float |  | Order line: quantity (issues) ‡ |
| `ORFLINE_INPUT_PRICE` | float |  | Order line: price (receipts) ‡ |
| `ORFLINE_OUTPUT_PRICE` | float |  | Order line: price (issues) ‡ |
| `ORFLINE_INPUT_TOTAL` | float |  | Order line: total (receipts) ‡ |
| `ORFLINE_OUTPUT_TOTAL` | float |  | Order line: total (issues) ‡ |
| `ORFLINE_PRCURR` | smallint |  | Order line: pricing currency exchange rate ‡ |
| `ORFLINE_INPUT_PRPRICE` | float |  | Order line: price (pricing currency) (receipts) ‡ |
| `ORFLINE_OUTPUT_PRPRICE` | float |  | Order line: price (pricing currency) (issues) ‡ |
| `ORFLINE_TRCURR` | smallint |  | Order line: TC type ‡ |
| `ORFLINE_TRRATE` | float |  | Order line: transaction currency exchange rate ‡ |
| `ORFLINE_REPORTRATE` | float |  | Order line: price (reporting currency) ‡ |
| `ORFLINE_INPUT_DISTCOST` | float |  | Order line: cost distributed to the line (mixed package) (receipts) ‡ |
| `ORFLINE_OUTPUT_DISTCOST` | float |  | Order line: cost distributed to the line (mixed package) (issues) ‡ |
| `ORFLINE_INPUT_DISTDISC` | float |  | Order line: discount distributed to the line (mixed package) (receipts) ‡ |
| `ORFLINE_OUTPUT_DISTDISC` | float |  | Order line: discount distributed to the line (mixed package) (issues) ‡ |
| `ORFLINE_INPUT_DISTEXP` | float |  | Order line: expense distributed to the line (mixed package) (receipts) ‡ |
| `ORFLINE_OUTPUT_DISTEXP` | float |  | Order line: expense distributed to the line (mixed package) (issues) ‡ |
| `ORFLINE_INPUT_DISTPROM` | float |  | Order line: promotion distributed to the line (mixed package) (receipts) ‡ |
| `ORFLINE_OUTPUT_DISTPROM` | float |  | Order line: promotion distributed to the line (mixed package) (issues) ‡ |
| `ORFLINE_DISCPER` | float |  | Order line: discount percentage ‡ |
| `ORFLINE_LINEEXP` | varchar | 251 | Order line: line description ‡ |
| `ORFLINE_UOMREF` | int |  | Order line: unit reference ‡ |
| `ORFLINE_USREF` | int |  | Order line: unit set reference ‡ |
| `ORFLINE_UINFO1` | float |  | Order line: conversion factor ‡ |
| `ORFLINE_UINFO2` | float |  | Order line: conversion factor ‡ |
| `ORFLINE_VATINC` | smallint |  | Order line: VAT included / excluded ‡ |
| `ORFLINE_VAT` | float |  | Order line: VAT ‡ |
| `ORFLINE_INPUT_VATAMNT` | float |  | Order line: net VAT amount (receipts) ‡ |
| `ORFLINE_OUTPUT_VATAMNT` | float |  | Order line: net VAT amount (issues) ‡ |
| `ORFLINE_INPUT_VATMATRAH` | float |  | Order line: VAT base (receipts) ‡ |
| `ORFLINE_OUTPUT_VATMATRAH` | float |  | Order line: VAT base (issues) ‡ |
| `ORFLINE_CANCELLED` | smallint |  | Order line: canceled ‡ |
| `ORFLINE_INPUT_LINENET` | float |  | Order line: net line total (receipts) ‡ |
| `ORFLINE_OUTPUT_LINENET` | float |  | Order line: net line total (issues) ‡ |
| `ORFICHE_TRCODE` | smallint |  | Order: slip type (1: Sales orders received; 2: Purchase orders placed) ‡ |
| `ORFICHE_TRCODE_ADI` | varchar | 45 | Order: slip type (as text) ‡ |
| `ORFICHE_FICHENO` | varchar | 17 | Order: slip number ‡ |
| `ORFICHE_DATE_` | datetime |  | Order: date ‡ |
| `ORFICHE_TIME_` | int |  | Order: time ‡ |
| `ORFICHE_DOCODE` | varchar | 33 | Order: document number ‡ |
| `ORFICHE_SPECODE` | varchar | 11 | Order: special code ‡ |
| `ORFICHE_CYPHCODE` | varchar | 11 | Order: authorization code ‡ |
| `FORFICHE_CLIENTREF` | int |  | Order: customer/vendor account reference ‡ |
| `ORFICHE_RECVREF` | int |  | Order: receiving customer account reference ‡ |
| `ORFICHE_INPUT_ADDDISCOUNTS` | float |  | Order: additional discounts (receipts) ‡ |
| `ORFICHE_OUTPUT_ADDDISCOUNTS` | float |  | Order: additional discounts (issues) ‡ |
| `ORFICHE_INPUT_TOTALDISCOUNTS` | float |  | Order: total discounts (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALDISCOUNTS` | float |  | Order: total discounts (issues) ‡ |
| `ORFICHE_INPUT_TOTALDISCOUNTED` | float |  | Order: line total of discounts (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALDISCOUNTED` | float |  | Order: line total of discounts (issues) ‡ |
| `ORFICHE_INPUT_ADDEXPENSES` | float |  | Order: additional expenses (receipts) ‡ |
| `ORFICHE_OUTPUT_ADDEXPENSES` | float |  | Order: additional expenses (issues) ‡ |
| `ORFICHE_INPUT_TOTALEXPENSES` | float |  | Order: total expenses (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALEXPENSES` | float |  | Order: total expenses (issues) ‡ |
| `ORFICHE_INPUT_TOTALPROMOTIONS` | float |  | Order: total promotions (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALPROMOTIONS` | float |  | Order: total promotions (issues) ‡ |
| `ORFICHE_INPUT_TOTALVAT` | float |  | Order: total VAT (receipts) ‡ |
| `ORFICHE_OUTPUT_TOTALVAT` | float |  | Order: total VAT (issues) ‡ |
| `ORFICHE_INPUT_GROSSTOTAL` | float |  | Order: total (receipts) ‡ |
| `ORFICHE_OUTPUT_GROSSTOTAL` | float |  | Order: total (issues) ‡ |
| `ORFICHE_INPUT_NETTOTAL` | float |  | Order: net total (receipts) ‡ |
| `ORFICHE_OUTPUT_NETTOTAL` | float |  | Order: net total (issues) ‡ |
| `ORFICHE_REPORTRATE` | float |  | Order: RC exchange rate ‡ |
| `ORFICHE_INPUT_REPORTNET` | float |  | Order: RC amount (receipts) ‡ |
| `ORFICHE_OUTPUT_REPORTNET` | float |  | Order: RC amount (issues) ‡ |
| `ORFICHE_TRCURR` | smallint |  | Order: TC type ‡ |
| `ORFICHE_TRRATE` | float |  | Order: transaction currency exchange rate ‡ |
| `ORFICHE_INPUT_TRNET` | float |  | Order: transaction currency amount (receipts) ‡ |
| `ORFICHE_OUTPUT_TRNET` | float |  | Order: transaction currency amount (issues) ‡ |
| `ORFICHE_CANCELLED` | smallint |  | Order: canceled ‡ |
| `ORFICHE_CANCELLED_AÇIKLAMA` | varchar | 43 | Order: canceled (as text) ‡ |
| `SHIPINFO_CODE` | varchar | 25 | Shipping address: code ‡ |
| `SHIPINFO_NAME` | varchar | 201 | Shipping address: description ‡ |
| `SHIPINFO_SPECODE` | varchar | 11 | Shipping address: special code ‡ |
| `SHIPINFO_CYPHCODE` | varchar | 11 | Shipping address: authorization code ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Warehouse: number ‡ |
| `CAPIWHOUSE_NAME` | varchar | 51 | Warehouse: name/description ‡ |
| `CAPIDIV_NR` | smallint |  | Division: number ‡ |
| `CAPIDIV_NAME` | varchar | 61 | Division: name/description ‡ |
| `CAPIDEPT_NR` | smallint |  | Department: number ‡ |
| `CAPIDEPT_NAME` | varchar | 61 | Department: name/description ‡ |
| `CLCARD_CODE` | varchar | 17 | Customer/vendor account code ‡ |
| `CLCARD_DEFINITION_` | varchar | 201 | Customer/vendor account title ‡ |
| `CLCARD_SPECODE` | varchar | 11 | Customer/vendor account: special code ‡ |
| `CLCARD_TAXOFFICE` | varchar | 31 | Customer/vendor account: tax office ‡ |
| `CLCARD_TAXNR` | varchar | 16 | Customer/vendor account: tax number ‡ |
| `CLCARD_CYPHCODE` | varchar | 11 | Customer/vendor account: authorization code ‡ |
| `CLCARD_INCHARGE` | varchar | 41 | Customer/vendor account: contact person ‡ |
| `CLCARD_ACTIVE` | smallint |  | Customer/vendor account: status (0: In use, 1: Not in use) ‡ |
| `CLCARD_ACTIVE_ADI` | varchar | 35 | Customer/vendor account: status (as text) ‡ |
| `CLCARD_CITY` | varchar | 21 | Customer/vendor account: city name ‡ |
| `CLCARD_TRADINGGRP` | varchar | 17 | Customer/vendor account: trading group ‡ |
| `CLCARD_CARDTYPE` | smallint |  | Customer/vendor account: card type (1: Customer, 2: Vendor, 3: Customer and vendor) ‡ |
| `CLCARD_CARDTYPE_ADI` | varchar | 40 | Customer/vendor account: card type (as text) ‡ |
| `PAYPLANS_CODE` | varchar | 17 | Payment plan code ‡ |
| `PAYPLANS_DEFINITION_` | varchar | 201 | Payment plan description ‡ |
| `PAYPLANS_SPECODE` | varchar | 11 | Payment plan: special code ‡ |
| `PAYPLANS_CYPHCODE` | varchar | 11 | Payment plan: authorization code ‡ |
| `PROJECT_CODE` | varchar | 101 | Project code ‡ |
| `PROJECT_NAME` | varchar | 101 | Project description ‡ |
| `EMCENTER_CODE` | varchar | 101 | Cost center: overhead code ‡ |
| `EMCENTER_DEFINITION_` | varchar | 101 | Cost center: overhead description ‡ |
| `SLSMAN_CODE` | varchar | 25 | Salesperson code ‡ |
| `SLSMAN_DEFINITION_` | varchar | 51 | Salesperson description ‡ |

## LV_XXX_SALES_ITEMS

Material transaction lines with fields from the linked material, delivery note, invoice and customer/vendor account ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD` | int |  | Period number ‡ |
| `CLASS_ACTIVE` | smallint |  | Material class: material card status (0: Active, 1: Inactive) ‡ |
| `CLASS_ACTIVE_ADI` | varchar | 35 | Material class: material card status (as text) ‡ |
| `CLASS_CARDTYPE` | smallint |  | Material class: material card type (1: (TM) Trade good; 2: (KK) Mixed package; 3: (DM) Deposit good; 4: (SK) Fixed asset; 10: (HM) Raw material; 11: (YM) Semi-finished good; 12: (MM) Finished good; 13: (TK) Consumable; 20: (MS) Material class (general); 21: (MT) Material class (tabular)) ‡ |
| `CLASS_CARDTYPE_TIPI` | varchar | 49 | Material class: material card type (as text) ‡ |
| `CLASS_CODE` | varchar | 25 | Material class: material card code ‡ |
| `CLASS_NAME` | varchar | 51 | Material class: material card description ‡ |
| `CLASS_STGRPCODE` | varchar | 25 | Material class: material group code ‡ |
| `CLASS_PRODUCERCODE` | varchar | 101 | Material class: manufacturer code ‡ |
| `CLASS_SPECODE` | varchar | 11 | Material class: special code ‡ |
| `CLASS_CYPHCODE` | varchar | 11 | Material class: authorization code ‡ |
| `ITEMS_ACTIVE` | smallint |  | Material card status (0: Active, 1: Inactive) ‡ |
| `ITEMS_ACTIVE_ADI` | varchar | 35 | Material card status (as text) ‡ |
| `ITEMS_CARDTYPE` | smallint |  | Material card type (1: (TM) Trade good; 2: (KK) Mixed package; 3: (DM) Deposit good; 4: (SK) Fixed asset; 10: (HM) Raw material; 11: (YM) Semi-finished good; 12: (MM) Finished good; 13: (TK) Consumable; 20: (MS) Material class (general); 21: (MT) Material class (tabular)) ‡ |
| `ITEMS_CARDTYPE_TIPI` | varchar | 49 | Material card type (as text) ‡ |
| `ITEMS_CODE` | varchar | 25 | Material card code ‡ |
| `ITEMS_NAME` | varchar | 51 | Material card description ‡ |
| `ITEMS_STGRPCODE` | varchar | 25 | Material group code ‡ |
| `ITEMS_PRODUCERCODE` | varchar | 101 | Material: manufacturer code ‡ |
| `ITEMS_SPECODE` | varchar | 11 | Material: special code ‡ |
| `ITEMS_CYPHCODE` | varchar | 11 | Material: authorization code ‡ |
| `ITEMS_TRACKTYPE` | smallint |  | Material: tracking method (0: No tracking, 1: By lot number, 2: By serial number) ‡ |
| `ITEMS_IZLEME_TURU` | varchar | 41 | Material: tracking type name ‡ |
| `UNITSETF_CODE` | varchar | 25 | Unit set code ‡ |
| `UNITSETF_NAME` | varchar | 51 | Unit set description ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Unit set: special code ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Unit set: authorization code ‡ |
| `UNITSETL_CODE` | varchar | 11 | Unit: unit code ‡ |
| `UNITSETL_NAME` | varchar | 51 | Unit: unit description ‡ |
| `ITMUNITA_2_KATSAYI` | float |  | Conversion factor of the 2nd unit ‡ |
| `UNITSETL_2_CODE` | varchar | 11 | 2nd unit: unit code ‡ |
| `UNITSETL_2_NAME` | varchar | 51 | 2nd unit: unit description ‡ |
| `ITMUNITA_3_KATSAYI` | float |  | Conversion factor of the 3rd unit ‡ |
| `UNITSETL_3_CODE` | varchar | 11 | 3rd unit: unit code ‡ |
| `UNITSETL_3_NAME` | varchar | 51 | 3rd unit: unit description ‡ |
| `ITMUNITA_LINENR` | smallint |  | Material unit: line number ‡ |
| `ITMUNITA_BARCODE` | varchar | 101 | Material unit: barcode ‡ |
| `ITMUNITA_WIDTH` | float |  | Material unit: width ‡ |
| `WIDTH_CODE` | varchar | 11 | Unit code of the width ‡ |
| `ITMUNITA_LENGTH` | float |  | Material unit: length ‡ |
| `LENGTH_CODE` | varchar | 11 | Unit code of the length ‡ |
| `ITMUNITA_HEIGHT` | float |  | Material unit: height ‡ |
| `HEIGHT_CODE` | varchar | 11 | Unit code of the height ‡ |
| `ITMUNITA_AREA` | float |  | Material unit: area ‡ |
| `AREA_CODE` | varchar | 11 | Unit code of the area ‡ |
| `ITMUNITA_VOLUME_` | float |  | Material unit: volume ‡ |
| `VOLUME_CODE` | varchar | 11 | Unit code of the volume ‡ |
| `ITMUNITA_GROSSVOLUME` | float |  | Material unit: gross volume ‡ |
| `GROSSVOLUME_CODE` | varchar | 11 | Unit code of the gross volume ‡ |
| `ITMUNITA_WEIGHT` | float |  | Material unit: weight ‡ |
| `WEIGHT_CODE` | varchar | 11 | Unit code of the weight ‡ |
| `ITMUNITA_GROSSWEIGHT` | float |  | Material unit: gross weight ‡ |
| `GROSSWEIGHT_CODE` | varchar | 11 | Unit code of the gross weight ‡ |
| `ITMUNITA_CONVFACT1` | float |  | Material unit: conversion factor ‡ |
| `ITMUNITA_CONVFACT2` | float |  | Material unit: conversion factor ‡ |
| `STLINE_LOGICALREF` | int |  | Transaction: record number ‡ |
| `STLINE_LINETYPE` | smallint |  | Transaction: line type (0: Material; 1: Promotion; 2: Discount; 3: Expense; 4: Service; 5: Deposit; 6: Mixed package; 7: Mixed package line; 8: Fixed asset; 9: Additional material; 10: Material class; 11: Subcontracting) ‡ |
| `STLINE_SATIR_TURU` | varchar | 39 | Transaction: line type name ‡ |
| `STLINE_PREVLINEREF` | int |  | Transaction: parent material class line reference ‡ |
| `STLINE_PREVLINENO` | smallint |  | Transaction: parent material class line number ‡ |
| `STLINE_TRCODE` | smallint |  | Transaction: type of the linked slip (same codes as TRCODE in the STFICHE table) ‡ |
| `STLINE_DATE_` | datetime |  | Transaction: slip date ‡ |
| `STLINE_YEAR` | int |  | Year of the transaction date ‡ |
| `STLINE_QUARTER` | int |  | Quarter of the transaction date ‡ |
| `STLINE_HALF` | int |  | Half-year of the transaction date ‡ |
| `STLINE_MONTH` | int |  | Month of the transaction date ‡ |
| `STLINE_WEEK` | int |  | Week of the transaction date ‡ |
| `STLINE_DAY` | int |  | Day of the transaction date ‡ |
| `STLINE_FTIME` | int |  | Transaction: slip time ‡ |
| `STLINE_GLOBTRANS` | smallint |  | Transaction: (For discount, expense and promotion lines) Applied to the whole slip (1: General, 0: Detail) (1: Yes, 0: No) ‡ |
| `STLINE_SOURCEINDEX` | smallint |  | Transaction: source warehouse number ‡ |
| `STLINE_SOURCECOSTGRP` | smallint |  | Transaction: source warehouse cost group ‡ |
| `STLINE_DESTINDEX` | smallint |  | Transaction: destination warehouse number ‡ |
| `STLINE_DESTCOSTGRP` | smallint |  | Transaction: destination warehouse cost group ‡ |
| `STLINE_IOCODE` | smallint |  | Transaction: input/output code (1: Input; 2: Input from warehouse; 3: Output from warehouse; 4: Output) ‡ |
| `STLINE_IOCODE_TURU` | varchar | 33 | Transaction: input/output code (as text) ‡ |
| `STLINE_STFICHEREF` | int |  | Transaction: material slip type ‡ |
| `STLINE_STFICHELNNO` | smallint |  | Transaction: material slip line number ‡ |
| `STLINE_INVOICEREF` | int |  | Transaction: invoice reference ‡ |
| `STLINE_INVOICELNNO` | smallint |  | Transaction: invoice line number ‡ |
| `STLINE_CLIENTREF` | int |  | Transaction: customer/vendor account reference ‡ |
| `STLINE_ORDTRANSREF` | int |  | Transaction: order slip line logical reference ‡ |
| `STLINE_ORDFICHEREF` | int |  | Transaction: order slip reference ‡ |
| `STLINE_SPECODE` | varchar | 17 | Transaction: special code ‡ |
| `STLINE_DELVRYCODE` | varchar | 11 | Transaction: delivery code ‡ |
| `STLINE_INPUT_AMOUNT` | float |  | Transaction: quantity (receipts) ‡ |
| `STLINE_OUTPUT_AMOUNT` | float |  | Transaction: quantity (issues) ‡ |
| `STLINE_INPUT_PRICE` | float |  | Transaction: unit price (receipts) ‡ |
| `STLINE_OUTPUT_PRICE` | float |  | Transaction: unit price (issues) ‡ |
| `STLINE_INPUT_TOTAL` | float |  | Transaction: total (receipts) ‡ |
| `STLINE_OUTPUT_TOTAL` | float |  | Transaction: total (issues) ‡ |
| `STLINE_PRCURR` | smallint |  | Transaction: pricing currency type ‡ |
| `STLINE_INPUT_PRPRICE` | float |  | Transaction: price (pricing currency) (receipts) ‡ |
| `STLINE_OUTPUT_PRPRICE` | float |  | Transaction: price (pricing currency) (issues) ‡ |
| `STLINE_TRCURR` | smallint |  | Transaction: TC type ‡ |
| `STLINE_TRRATE` | float |  | Transaction currency exchange rate ‡ |
| `STLINE_REPORTRATE` | float |  | Transaction: RC exchange rate ‡ |
| `STLINE_INPUT_DISTCOST` | float |  | Transaction: cost distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTCOST` | float |  | Transaction: cost distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTDISC` | float |  | Transaction: discount distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTDISC` | float |  | Transaction: discount distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTEXP` | float |  | Transaction: expense distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTEXP` | float |  | Transaction: expense distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTPROM` | float |  | Transaction: promotion distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTPROM` | float |  | Transaction: promotion distributed to the line (issues) ‡ |
| `STLINE_DISCPER` | float |  | Transaction: discount percentage ‡ |
| `STLINE_LINEEXP` | varchar | 251 | Transaction: line description ‡ |
| `STLINE_UOMREF` | int |  | Transaction: unit reference ‡ |
| `STLINE_USREF` | int |  | Transaction: unit set reference ‡ |
| `STLINE_UINFO1` | float |  | Transaction: conversion factor ‡ |
| `STLINE_UINFO2` | float |  | Transaction: conversion factor ‡ |
| `STLINE_VATINC` | smallint |  | Transaction: VAT included/excluded (0: Excluded, 1: Included) ‡ |
| `STLINE_VAT` | float |  | Transaction: VAT ‡ |
| `STLINE_INPUT_VATAMNT` | float |  | Transaction: net VAT amount (receipts) ‡ |
| `STLINE_OUTPUT_VATAMNT` | float |  | Transaction: net VAT amount (issues) ‡ |
| `STLINE_INPUT_VATMATRAH` | float |  | Transaction: VAT base (receipts) ‡ |
| `STLINE_OUTPUT_VATMATRAH` | float |  | Transaction: VAT base (issues) ‡ |
| `STLINE_BILLED` | smallint |  | Transaction: invoiced ‡ |
| `STLINE_BILLED_TIPI` | varchar | 49 | Transaction: invoiced (as text) ‡ |
| `STLINE_INPUT_OUTCOST` | float |  | Transaction: issue slip cost (receipts) ‡ |
| `STLINE_OUTPUT_OUTCOST` | float |  | Transaction: issue slip cost (issues) ‡ |
| `STLINE_CANCELLED` | smallint |  | Transaction: canceled (1: Yes, 0: No) ‡ |
| `STLINE_INPUT_LINENET` | float |  | Transaction: net line total (receipts) ‡ |
| `STLINE_OUTPUT_LINENET` | float |  | Transaction: net line total (issues) ‡ |
| `STLINE_INPUT_DIFFPRCOST` | float |  | Transaction: price difference cost (receipts) ‡ |
| `STLINE_OUTPUT_DIFFPRCOST` | float |  | Transaction: price difference cost (issues) ‡ |
| `STLINE_INPUT_DIFFREPPRICE` | float |  | Transaction: total price difference (RC) (receipts) ‡ |
| `STLINE_OUTPUT_DIFFREPPRICE` | float |  | Transaction: total price difference (RC) (issues) ‡ |
| `STLINE_INPUT_DIFFPRCRCOST` | float |  | Transaction: RC cost arising from the price difference (receipts) ‡ |
| `STLINE_OUTPUT_DIFFPRCRCOST` | float |  | Transaction: RC cost arising from the price difference (issues) ‡ |
| `STFICHE_GRPCODE` | smallint |  | Material slip: group code (1: Purchasing; 2: Sales; 3: Material management) ‡ |
| `STFICHE_GRPCODE_TIPI` | varchar | 46 | Material slip: group code (as text) ‡ |
| `STFICHE_TRCODE` | smallint |  | Material slip: slip type (1: Purchase delivery note, 2: Retail sales return delivery note, 3: Wholesale return delivery note, 4: Outgoing consignment return delivery note, 5: Incoming consignment delivery note, 6: Purchase return delivery note, 7: Retail sales delivery note, 8: Wholesale delivery note, 9: Outgoing consignment delivery note, 10: Incoming consignment return delivery note, 11: Scrap slip, 12: Consumption slip, 13: Receipt from production slip, 14: Opening balance slip, 25: Warehouse transfer slip, 26: Farmer delivery note, 50: Count surplus slip, 51: Count shortage slip) ‡ |
| `STFICHE_TRCODE_ADI` | varchar | 59 | Material slip: slip type (as text) ‡ |
| `STFICHE_IOCODE` | smallint |  | Material slip: input/output code (TRCODE=1,2,3,4,5,13,14,15,16,17,18,19,26,30,31,32,33,34,50; IOCODE=1; TRCODE=25; IOCODE=2; TRCODE=6,7,8,9,10,11,12,20,21,22,23,24,35,36,37,38,39,51; IOCODE=3; 1: Input; 2: Warehouse; 3: Output) ‡ |
| `STFICHE_FICHENO` | varchar | 17 | Material slip: slip number ‡ |
| `STFICHE_DATE_` | datetime |  | Material slip: slip date ‡ |
| `STFICHE_FTIME` | int |  | Material slip: slip time ‡ |
| `STFICHE_DOCODE` | varchar | 33 | Material slip: document number ‡ |
| `STFICHE_INVNO` | varchar | 17 | Material slip: invoice number ‡ |
| `STFICHE_SPECODE` | varchar | 11 | Material slip: special code ‡ |
| `STFICHE_CYPHCODE` | varchar | 11 | Material slip: authorization code ‡ |
| `STFICHE_INVOICEREF` | int |  | Material slip: invoice reference ‡ |
| `FSTFICHE_CLIENTREF` | int |  | Material slip: customer/vendor account reference ‡ |
| `STFICHE_RECVREF` | int |  | Material slip: receiving customer account reference ‡ |
| `STFICHE_INPUT_ADDDISCOUNTS` | float |  | Material slip: additional discounts (receipts) ‡ |
| `STFICHE_OUTPUT_ADDDISCOUNTS` | float |  | Material slip: additional discounts (issues) ‡ |
| `STFICHE_INPUT_TOTALDISCOUNTS` | float |  | Material slip: total discounts (receipts) ‡ |
| `STFICHE_OUTPUT_TOTALDISCOUNTS` | float |  | Material slip: total discounts (issues) ‡ |
| `STFICHE_INPUT_TOTALDISCOUNTED` | float |  | Material slip: line total of discounts (receipts) ‡ |
| `STFICHE_OUTPUT_TOTALDISCOUNTED` | float |  | Material slip: line total of discounts (issues) ‡ |
| `STFICHE_INPUT_ADDEXPENSES` | float |  | Material slip: additional expenses (receipts) ‡ |
| `STFICHE_OUTPUT_ADDEXPENSES` | float |  | Material slip: additional expenses (issues) ‡ |
| `STFICHE_INPUT_TOTALEXPENSES` | float |  | Material slip: total expenses (receipts) ‡ |
| `STFICHE_OUTPUT_TOTALEXPENSES` | float |  | Material slip: total expenses (issues) ‡ |
| `STFICHE_INPUT_TOTALDEPOZITO` | float |  | Material slip: total deposit (receipts) ‡ |
| `STFICHE_OUTPUT_TOTALDEPOZITO` | float |  | Material slip: total deposit (issues) ‡ |
| `STFICHE_INPUT_TOTALPROMOTIONS` | float |  | Material slip: total promotions (receipts) ‡ |
| `STFICHE_OUTPUT_TOTALPROMOTIONS` | float |  | Material slip: total promotions (issues) ‡ |
| `STFICHE_INPUT_TOTALVAT` | float |  | Material slip: total VAT (receipts) ‡ |
| `STFICHE_OUTPUT_TOTALVAT` | float |  | Material slip: total VAT (issues) ‡ |
| `STFICHE_INPUT_GROSSTOTAL` | float |  | Material slip: total (receipts) ‡ |
| `STFICHE_OUTPUT_GROSSTOTAL` | float |  | Material slip: total (issues) ‡ |
| `STFICHE_INPUT_NETTOTAL` | float |  | Material slip: net total (receipts) ‡ |
| `STFICHE_OUTPUT_NETTOTAL` | float |  | Material slip: net total (issues) ‡ |
| `STFICHE_REPORTRATE` | float |  | Material slip: RC exchange rate ‡ |
| `STFICHE_INPUT_REPORTNET` | float |  | Material slip: RC amount (receipts) ‡ |
| `STFICHE_OUTPUT_REPORTNET` | float |  | Material slip: RC amount (issues) ‡ |
| `STFICHE_TRCURR` | smallint |  | Material slip: TC type ‡ |
| `STFICHE_TRRATE` | float |  | Material slip: TC exchange rate ‡ |
| `STFICHE_INPUT_TRNET` | float |  | Material slip: TC net amount (receipts) ‡ |
| `STFICHE_OUTPUT_TRNET` | float |  | Material slip: TC net amount (issues) ‡ |
| `STFICHE_BILLED` | smallint |  | Material slip: invoiced ‡ |
| `STFICHE_BILLED_TIPI` | varchar | 36 | Material slip: invoiced (as text) ‡ |
| `STFICHE_PRODSTAT` | smallint |  | Material slip: status (0: Actual, 1: Planned) ‡ |
| `STFICHE_PRODSTAT_AÇIKLAMA` | varchar | 34 | Material slip: status (as text) ‡ |
| `STFICHE_CANCELLED` | smallint |  | Material slip: canceled ‡ |
| `STFICHE_CANCELLED_AÇIKLAMA` | varchar | 43 | Material slip: canceled (as text) ‡ |
| `INVOICE_GRPCODE` | smallint |  | Invoice: group code (1: Purchase invoice; 2: Sales invoice) ‡ |
| `INVOICE_GRPCODE_AÇIKLAMA` | varchar | 44 | Invoice: group code (as text) ‡ |
| `INVOICE_TRCODE` | smallint |  | Invoice type (1: Purchase invoice, 2: Retail sales return invoice, 3: Wholesale return invoice, 4: Service invoice received, 5: Proforma invoice received, 6: Purchase return invoice, 7: Retail sales invoice, 8: Wholesale invoice, 9: Service invoice issued, 10: Proforma invoice issued, 13: Price difference invoice received, 14: Price difference invoice issued, 26: Farmer receipt) ‡ |
| `INVOICE_TRCODE_ADI` | varchar | 54 | Invoice type (as text) ‡ |
| `INVOICE_FICHENO` | varchar | 17 | Invoice number ‡ |
| `INVOICE_DATE_` | datetime |  | Invoice: date ‡ |
| `INVOICE_TIME_` | int |  | Invoice: time ‡ |
| `INVOICE_DOCODE` | varchar | 33 | Invoice: document number ‡ |
| `INVOICE_SPECODE` | varchar | 11 | Invoice: special code ‡ |
| `INVOICE_CYPHCODE` | varchar | 11 | Invoice: authorization code ‡ |
| `INVOICE_CLIENTREF` | int |  | Invoice: customer/vendor account reference ‡ |
| `INVOICE_RECVREF` | int |  | Invoice: reference of the debtor (delivery) account ‡ |
| `INVOICE_INPUT_ADDDISCOUNTS` | float |  | Invoice: additional discounts applied to the line (receipts) ‡ |
| `INVOICE_OUTPUT_ADDDISCOUNTS` | float |  | Invoice: additional discounts applied to the line (issues) ‡ |
| `INVOICE_INPUT_TOTALDISCOUNTS` | float |  | Invoice: total discounts (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALDISCOUNTS` | float |  | Invoice: total discounts (issues) ‡ |
| `INVOICE_INPUT_TOTALDISCOUNTED` | float |  | Invoice: line total of discounts (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALDISCOUNTED` | float |  | Invoice: line total of discounts (issues) ‡ |
| `INVOICE_INPUT_ADDEXPENSES` | float |  | Invoice: additional expenses applied to the line (receipts) ‡ |
| `INVOICE_OUTPUT_ADDEXPENSES` | float |  | Invoice: additional expenses applied to the line (issues) ‡ |
| `INVOICE_INPUT_TOTALEXPENSES` | float |  | Invoice: total expenses (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALEXPENSES` | float |  | Invoice: total expenses (issues) ‡ |
| `INVOICE_INPUT_TOTALDEPOZITO` | float |  | Invoice: total deposit (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALDEPOZITO` | float |  | Invoice: total deposit (issues) ‡ |
| `INVOICE_INPUT_TOTALPROMOTIONS` | float |  | Invoice: total promotions (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALPROMOTIONS` | float |  | Invoice: total promotions (issues) ‡ |
| `INVOICE_INPUT_TOTALVAT` | float |  | Invoice: total VAT (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALVAT` | float |  | Invoice: total VAT (issues) ‡ |
| `INVOICE_INPUT_GROSSTOTAL` | float |  | Invoice: total (receipts) ‡ |
| `INVOICE_OUTPUT_GROSSTOTAL` | float |  | Invoice: total (issues) ‡ |
| `INVOICE_INPUT_NETTOTAL` | float |  | Invoice: net total (receipts) ‡ |
| `INVOICE_OUTPUT_NETTOTAL` | float |  | Invoice: net total (issues) ‡ |
| `INVOICE_REPORTRATE` | float |  | Invoice: RC exchange rate ‡ |
| `INVOICE_INPUT_REPORTNET` | float |  | Invoice: RC amount (receipts) ‡ |
| `INVOICE_OUTPUT_REPORTNET` | float |  | Invoice: RC amount (issues) ‡ |
| `INVOICE_TRCURR` | smallint |  | Invoice: TC type ‡ |
| `INVOICE_TRRATE` | float |  | Invoice: transaction currency exchange rate ‡ |
| `INVOICE_INPUT_TRNET` | float |  | Invoice: transaction currency amount (receipts) ‡ |
| `INVOICE_OUTPUT_TRNET` | float |  | Invoice: transaction currency amount (issues) ‡ |
| `SHIPINFO_CODE` | varchar | 25 | Shipping address: code ‡ |
| `SHIPINFO_NAME` | varchar | 201 | Shipping address: description ‡ |
| `SHIPINFO_SPECODE` | varchar | 11 | Shipping address: special code ‡ |
| `SHIPINFO_CYPHCODE` | varchar | 11 | Shipping address: authorization code ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Warehouse: number ‡ |
| `CAPIWHOUSE_NAME` | varchar | 51 | Warehouse: name/description ‡ |
| `CAPIDIV_NR` | smallint |  | Division: number ‡ |
| `CAPIDIV_NAME` | varchar | 61 | Division: name/description ‡ |
| `CAPIDEPT_NR` | smallint |  | Department: number ‡ |
| `CAPIDEPT_NAME` | varchar | 61 | Department: name/description ‡ |
| `CLCARD_CODE` | varchar | 17 | Customer/vendor account code ‡ |
| `CLCARD_DEFINITION_` | varchar | 201 | Customer/vendor account title ‡ |
| `CLCARD_SPECODE` | varchar | 11 | Customer/vendor account: special code ‡ |
| `CLCARD_TAXOFFICE` | varchar | 31 | Customer/vendor account: tax office ‡ |
| `CLCARD_TAXNR` | varchar | 16 | Customer/vendor account: tax number ‡ |
| `CLCARD_CYPHCODE` | varchar | 11 | Customer/vendor account: authorization code ‡ |
| `CLCARD_INCHARGE` | varchar | 41 | Customer/vendor account: contact person ‡ |
| `CLCARD_ACTIVE` | smallint |  | Customer/vendor account: status (0: In use, 1: Not in use) ‡ |
| `CLCARD_ACTIVE_ADI` | varchar | 35 | Customer/vendor account: status (as text) ‡ |
| `CLCARD_CITY` | varchar | 21 | Customer/vendor account: city name ‡ |
| `CLCARD_TRADINGGRP` | varchar | 17 | Customer/vendor account: trading group ‡ |
| `CLCARD_CARDTYPE` | smallint |  | Customer/vendor account: card type (1: Customer, 2: Vendor, 3: Customer and vendor) ‡ |
| `CLCARD_CARDTYPE_ADI` | varchar | 40 | Customer/vendor account: card type (as text) ‡ |
| `PAYPLANS_CODE` | varchar | 17 | Payment plan code ‡ |
| `PAYPLANS_DEFINITION_` | varchar | 201 | Payment plan description ‡ |
| `PAYPLANS_SPECODE` | varchar | 11 | Payment plan: special code ‡ |
| `PAYPLANS_CYPHCODE` | varchar | 11 | Payment plan: authorization code ‡ |
| `PROJECT_CODE` | varchar | 101 | Project code ‡ |
| `PROJECT_NAME` | varchar | 101 | Project description ‡ |
| `EMCENTER_CODE` | varchar | 101 | Cost center: overhead code ‡ |
| `EMCENTER_DEFINITION_` | varchar | 101 | Cost center: overhead description ‡ |
| `SLSMAN_CODE` | varchar | 25 | Salesperson code ‡ |
| `SLSMAN_DEFINITION_` | varchar | 51 | Salesperson description ‡ |

## LV_XXX_SALES_ITEMS_TOTAL

Material transaction totals by material class, invoice type and time ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD` | int |  | Period number ‡ |
| `CLASS_CODE` | varchar | 25 | Material class: material card code ‡ |
| `ITEMS_STGRPCODE` | varchar | 25 | Material group code ‡ |
| `INVOICE_GRPCODE` | smallint |  | Invoice: group code (1: Purchase invoice; 2: Sales invoice) ‡ |
| `INVOICE_GRPCODE_TIPI` | varchar | 40 | Invoice: group code (as text) ‡ |
| `STLINE_CANCELLED` | smallint |  | Transaction: canceled (1: Yes, 0: No) ‡ |
| `STLINE_CANCELLED_AÇIKLAMA` | varchar | 43 | Transaction: canceled (as text) ‡ |
| `STLINE_BILLED` | smallint |  | Transaction: invoiced ‡ |
| `STLINE_BILLED_TIPI` | varchar | 49 | Transaction: invoiced (as text) ‡ |
| `STLINE_YEAR` | int |  | Year of the transaction date ‡ |
| `STLINE_QUARTER` | int |  | Quarter of the transaction date ‡ |
| `STLINE_HALF` | int |  | Half-year of the transaction date ‡ |
| `STLINE_MONTH` | int |  | Month of the transaction date ‡ |
| `STLINE_WEEK` | int |  | Week of the transaction date ‡ |
| `STLINE_DAY` | int |  | Day of the transaction date ‡ |
| `CAPIDIV_NR` | smallint |  | Division: number ‡ |
| `CAPIDEPT_NR` | smallint |  | Department: number ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Warehouse: number ‡ |
| `SLSMAN_CODE` | varchar | 25 | Salesperson code ‡ |
| `STLINE_INPUT_AMOUNT` | float |  | Transaction: quantity (receipts) ‡ |
| `STLINE_OUTPUT_AMOUNT` | float |  | Transaction: quantity (issues) ‡ |
| `STLINE_INPUT_PRICE` | float |  | Transaction: unit price (receipts) ‡ |
| `STLINE_OUTPUT_PRICE` | float |  | Transaction: unit price (issues) ‡ |
| `STLINE_INPUT_TOTAL` | float |  | Transaction: total (receipts) ‡ |
| `STLINE_OUTPUT_TOTAL` | float |  | Transaction: total (issues) ‡ |
| `STLINE_INPUT_DISTCOST` | float |  | Transaction: cost distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTCOST` | float |  | Transaction: cost distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTDISC` | float |  | Transaction: discount distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTDISC` | float |  | Transaction: discount distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTEXP` | float |  | Transaction: expense distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTEXP` | float |  | Transaction: expense distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTPROM` | float |  | Transaction: promotion distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTPROM` | float |  | Transaction: promotion distributed to the line (issues) ‡ |
| `STLINE_INPUT_VATAMNT` | float |  | Transaction: net VAT amount (receipts) ‡ |
| `STLINE_OUTPUT_VATAMNT` | float |  | Transaction: net VAT amount (issues) ‡ |
| `STLINE_INPUT_VATMATRAH` | float |  | Transaction: VAT base (receipts) ‡ |
| `STLINE_OUTPUT_VATMATRAH` | float |  | Transaction: VAT base (issues) ‡ |
| `STLINE_INPUT_OUTCOST` | float |  | Transaction: issue slip cost (receipts) ‡ |
| `STLINE_OUTPUT_OUTCOST` | float |  | Transaction: issue slip cost (issues) ‡ |
| `STLINE_INPUT_LINENET` | float |  | Transaction: net line total (receipts) ‡ |
| `STLINE_OUTPUT_LINENET` | float |  | Transaction: net line total (issues) ‡ |
| `STLINE_INPUT_DIFFPRCOST` | float |  | Transaction: price difference cost (receipts) ‡ |
| `STLINE_OUTPUT_DIFFPRCOST` | float |  | Transaction: price difference cost (issues) ‡ |
| `STLINE_INPUT_DIFFREPPRICE` | float |  | Transaction: total price difference (RC) (receipts) ‡ |
| `STLINE_OUTPUT_DIFFREPPRICE` | float |  | Transaction: total price difference (RC) (issues) ‡ |
| `STLINE_INPUT_DIFFPRCRCOST` | float |  | Transaction: RC cost arising from the price difference (receipts) ‡ |
| `STLINE_OUTPUT_DIFFPRCRCOST` | float |  | Transaction: RC cost arising from the price difference (issues) ‡ |

## LV_XXX_SALES_SERVICE

Service transaction lines with fields from the linked service card, invoice and customer/vendor account ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD` | int |  | Period number ‡ |
| `SRVCARD_ACTIVE` | smallint |  | Service card: 0: In use, 1: Not in use ‡ |
| `SRVCARD_ACTIVE_ADI` | varchar | 35 | Service card: 0: In use, 1: Not in use (as text) ‡ |
| `SRVCARD_CARDTYPE` | smallint |  | Service card: card type (1: Services received, 2: Services provided) ‡ |
| `SRVCARD_CODE` | varchar | 25 | Service card code ‡ |
| `SRVCARD_DEFINITION_` | varchar | 51 | Service card description ‡ |
| `SRVCARD_SPECODE` | varchar | 11 | Service card: special code ‡ |
| `SRVCARD_CYPHCODE` | varchar | 11 | Service card: authorization code ‡ |
| `UNITSETF_CODE` | varchar | 25 | Unit set code ‡ |
| `UNITSETF_NAME` | varchar | 51 | Unit set description ‡ |
| `UNITSETF_SPECODE` | varchar | 11 | Unit set: special code ‡ |
| `UNITSETF_CYPHCODE` | varchar | 11 | Unit set: authorization code ‡ |
| `UNITSETL_CODE` | varchar | 11 | Unit: unit code ‡ |
| `UNITSETL_NAME` | varchar | 51 | Unit: unit description ‡ |
| `STLINE_LOGICALREF` | int |  | Transaction: record number ‡ |
| `STLINE_LINETYPE` | smallint |  | Transaction: line type (0: Material; 1: Promotion; 2: Discount; 3: Expense; 4: Service; 5: Deposit; 6: Mixed package; 7: Mixed package line; 8: Fixed asset; 9: Additional material; 10: Material class; 11: Subcontracting) ‡ |
| `STLINE_SATIR_TURU` | varchar | 39 | Transaction: line type name ‡ |
| `STLINE_PREVLINEREF` | int |  | Transaction: parent material class line reference ‡ |
| `STLINE_PREVLINENO` | smallint |  | Transaction: parent material class line number ‡ |
| `STLINE_TRCODE` | smallint |  | Transaction: type of the linked slip (same codes as TRCODE in the STFICHE table) ‡ |
| `STLINE_DATE_` | datetime |  | Transaction: slip date ‡ |
| `STLINE_YEAR` | int |  | Year of the transaction date ‡ |
| `STLINE_HALF` | int |  | Half-year of the transaction date ‡ |
| `STLINE_QUARTER` | int |  | Quarter of the transaction date ‡ |
| `STLINE_MONTH` | int |  | Month of the transaction date ‡ |
| `STLINE_WEEK` | int |  | Week of the transaction date ‡ |
| `STLINE_DAY` | int |  | Day of the transaction date ‡ |
| `STLINE_FTIME` | int |  | Transaction: slip time ‡ |
| `STLINE_GLOBTRANS` | smallint |  | Transaction: (For discount, expense and promotion lines) Applied to the whole slip (1: General, 0: Detail) (1: Yes, 0: No) ‡ |
| `STLINE_SOURCEINDEX` | smallint |  | Transaction: source warehouse number ‡ |
| `STLINE_SOURCECOSTGRP` | smallint |  | Transaction: source warehouse cost group ‡ |
| `STLINE_DESTINDEX` | smallint |  | Transaction: destination warehouse number ‡ |
| `STLINE_DESTCOSTGRP` | smallint |  | Transaction: destination warehouse cost group ‡ |
| `STLINE_IOCODE` | smallint |  | Transaction: input/output code (1: Input; 2: Input from warehouse; 3: Output from warehouse; 4: Output) ‡ |
| `STLINE_IOCODE_TURU` | varchar | 33 | Transaction: input/output code (as text) ‡ |
| `STLINE_INVOICEREF` | int |  | Transaction: invoice reference ‡ |
| `STLINE_INVOICELNNO` | smallint |  | Transaction: invoice line number ‡ |
| `STLINE_CLIENTREF` | int |  | Transaction: customer/vendor account reference ‡ |
| `STLINE_ORDTRANSREF` | int |  | Transaction: order slip line logical reference ‡ |
| `STLINE_ORDFICHEREF` | int |  | Transaction: order slip reference ‡ |
| `STLINE_SPECODE` | varchar | 17 | Transaction: special code ‡ |
| `STLINE_DELVRYCODE` | varchar | 11 | Transaction: delivery code ‡ |
| `STLINE_INPUT_AMOUNT` | float |  | Transaction: quantity (receipts) ‡ |
| `STLINE_OUTPUT_AMOUNT` | float |  | Transaction: quantity (issues) ‡ |
| `STLINE_INPUT_PRICE` | float |  | Transaction: unit price (receipts) ‡ |
| `STLINE_OUTPUT_PRICE` | float |  | Transaction: unit price (issues) ‡ |
| `STLINE_INPUT_TOTAL` | float |  | Transaction: total (receipts) ‡ |
| `STLINE_OUTPUT_TOTAL` | float |  | Transaction: total (issues) ‡ |
| `STLINE_PRCURR` | smallint |  | Transaction: pricing currency type ‡ |
| `STLINE_INPUT_PRPRICE` | float |  | Transaction: price (pricing currency) (receipts) ‡ |
| `STLINE_OUTPUT_PRPRICE` | float |  | Transaction: price (pricing currency) (issues) ‡ |
| `STLINE_TRCURR` | smallint |  | Transaction: TC type ‡ |
| `STLINE_TRRATE` | float |  | Transaction currency exchange rate ‡ |
| `STLINE_REPORTRATE` | float |  | Transaction: RC exchange rate ‡ |
| `STLINE_INPUT_DISTCOST` | float |  | Transaction: cost distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTCOST` | float |  | Transaction: cost distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTDISC` | float |  | Transaction: discount distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTDISC` | float |  | Transaction: discount distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTEXP` | float |  | Transaction: expense distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTEXP` | float |  | Transaction: expense distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTPROM` | float |  | Transaction: promotion distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTPROM` | float |  | Transaction: promotion distributed to the line (issues) ‡ |
| `STLINE_DISCPER` | float |  | Transaction: discount percentage ‡ |
| `STLINE_LINEEXP` | varchar | 251 | Transaction: line description ‡ |
| `STLINE_UOMREF` | int |  | Transaction: unit reference ‡ |
| `STLINE_USREF` | int |  | Transaction: unit set reference ‡ |
| `STLINE_UINFO1` | float |  | Transaction: conversion factor ‡ |
| `STLINE_UINFO2` | float |  | Transaction: conversion factor ‡ |
| `STLINE_VATINC` | smallint |  | Transaction: VAT included/excluded (0: Excluded, 1: Included) ‡ |
| `STLINE_VAT` | float |  | Transaction: VAT ‡ |
| `STLINE_INPUT_VATAMNT` | float |  | Transaction: net VAT amount (receipts) ‡ |
| `STLINE_OUTPUT_VATAMNT` | float |  | Transaction: net VAT amount (issues) ‡ |
| `STLINE_INPUT_VATMATRAH` | float |  | Transaction: VAT base (receipts) ‡ |
| `STLINE_OUTPUT_VATMATRAH` | float |  | Transaction: VAT base (issues) ‡ |
| `STLINE_INPUT_OUTCOST` | float |  | Transaction: issue slip cost (receipts) ‡ |
| `STLINE_OUTPUT_OUTCOST` | float |  | Transaction: issue slip cost (issues) ‡ |
| `STLINE_CANCELLED` | smallint |  | Transaction: canceled (1: Yes, 0: No) ‡ |
| `STLINE_INPUT_LINENET` | float |  | Transaction: net line total (receipts) ‡ |
| `STLINE_OUTPUT_LINENET` | float |  | Transaction: net line total (issues) ‡ |
| `STLINE_INPUT_DIFFPRCOST` | float |  | Transaction: price difference cost (receipts) ‡ |
| `STLINE_OUTPUT_DIFFPRCOST` | float |  | Transaction: price difference cost (issues) ‡ |
| `STLINE_INPUT_DIFFREPPRICE` | float |  | Transaction: total price difference (RC) (receipts) ‡ |
| `STLINE_OUTPUT_DIFFREPPRICE` | float |  | Transaction: total price difference (RC) (issues) ‡ |
| `STLINE_INPUT_DIFFPRCRCOST` | float |  | Transaction: RC cost arising from the price difference (receipts) ‡ |
| `STLINE_OUTPUT_DIFFPRCRCOST` | float |  | Transaction: RC cost arising from the price difference (issues) ‡ |
| `INVOICE_CANCELLED` | smallint |  | Invoice: canceled ‡ |
| `INVOICE_CANCELLED_AÇIKLAMA` | varchar | 49 | Invoice: canceled (as text) ‡ |
| `INVOICE_GRPCODE` | smallint |  | Invoice: group code (1: Purchase invoice; 2: Sales invoice) ‡ |
| `INVOICE_GRPCODE_AÇIKLAMA` | varchar | 44 | Invoice: group code (as text) ‡ |
| `INVOICE_TRCODE` | smallint |  | Invoice type (1: Purchase invoice, 2: Retail sales return invoice, 3: Wholesale return invoice, 4: Service invoice received, 5: Proforma invoice received, 6: Purchase return invoice, 7: Retail sales invoice, 8: Wholesale invoice, 9: Service invoice issued, 10: Proforma invoice issued, 13: Price difference invoice received, 14: Price difference invoice issued, 26: Farmer receipt) ‡ |
| `INVOICE_TRCODE_ADI` | varchar | 54 | Invoice type (as text) ‡ |
| `INVOICE_FICHENO` | varchar | 17 | Invoice number ‡ |
| `INVOICE_DATE_` | datetime |  | Invoice: date ‡ |
| `INVOICE_TIME_` | int |  | Invoice: time ‡ |
| `INVOICE_DOCODE` | varchar | 33 | Invoice: document number ‡ |
| `INVOICE_SPECODE` | varchar | 11 | Invoice: special code ‡ |
| `INVOICE_CYPHCODE` | varchar | 11 | Invoice: authorization code ‡ |
| `INVOICE_CLIENTREF` | int |  | Invoice: customer/vendor account reference ‡ |
| `INVOICE_RECVREF` | int |  | Invoice: reference of the debtor (delivery) account ‡ |
| `INVOICE_INPUT_ADDDISCOUNTS` | float |  | Invoice: additional discounts applied to the line (receipts) ‡ |
| `INVOICE_OUTPUT_ADDDISCOUNTS` | float |  | Invoice: additional discounts applied to the line (issues) ‡ |
| `INVOICE_INPUT_TOTALDISCOUNTS` | float |  | Invoice: total discounts (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALDISCOUNTS` | float |  | Invoice: total discounts (issues) ‡ |
| `INVOICE_INPUT_TOTALDISCOUNTED` | float |  | Invoice: line total of discounts (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALDISCOUNTED` | float |  | Invoice: line total of discounts (issues) ‡ |
| `INVOICE_INPUT_ADDEXPENSES` | float |  | Invoice: additional expenses applied to the line (receipts) ‡ |
| `INVOICE_OUTPUT_ADDEXPENSES` | float |  | Invoice: additional expenses applied to the line (issues) ‡ |
| `INVOICE_INPUT_TOTALEXPENSES` | float |  | Invoice: total expenses (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALEXPENSES` | float |  | Invoice: total expenses (issues) ‡ |
| `INVOICE_INPUT_TOTALDEPOZITO` | float |  | Invoice: total deposit (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALDEPOZITO` | float |  | Invoice: total deposit (issues) ‡ |
| `INVOICE_INPUT_TOTALPROMOTIONS` | float |  | Invoice: total promotions (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALPROMOTIONS` | float |  | Invoice: total promotions (issues) ‡ |
| `INVOICE_INPUT_TOTALVAT` | float |  | Invoice: total VAT (receipts) ‡ |
| `INVOICE_OUTPUT_TOTALVAT` | float |  | Invoice: total VAT (issues) ‡ |
| `INVOICE_INPUT_GROSSTOTAL` | float |  | Invoice: total (receipts) ‡ |
| `INVOICE_OUTPUT_GROSSTOTAL` | float |  | Invoice: total (issues) ‡ |
| `INVOICE_INPUT_NETTOTAL` | float |  | Invoice: net total (receipts) ‡ |
| `INVOICE_OUTPUT_NETTOTAL` | float |  | Invoice: net total (issues) ‡ |
| `INVOICE_REPORTRATE` | float |  | Invoice: RC exchange rate ‡ |
| `INVOICE_INPUT_REPORTNET` | float |  | Invoice: RC amount (receipts) ‡ |
| `INVOICE_OUTPUT_REPORTNET` | float |  | Invoice: RC amount (issues) ‡ |
| `INVOICE_TRCURR` | smallint |  | Invoice: TC type ‡ |
| `INVOICE_TRRATE` | float |  | Invoice: transaction currency exchange rate ‡ |
| `INVOICE_INPUT_TRNET` | float |  | Invoice: transaction currency amount (receipts) ‡ |
| `INVOICE_OUTPUT_TRNET` | float |  | Invoice: transaction currency amount (issues) ‡ |
| `SHIPINFO_CODE` | varchar | 25 | Shipping address: code ‡ |
| `SHIPINFO_NAME` | varchar | 201 | Shipping address: description ‡ |
| `SHIPINFO_SPECODE` | varchar | 11 | Shipping address: special code ‡ |
| `SHIPINFO_CYPHCODE` | varchar | 11 | Shipping address: authorization code ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Warehouse: number ‡ |
| `CAPIWHOUSE_NAME` | varchar | 51 | Warehouse: name/description ‡ |
| `CAPIDIV_NR` | smallint |  | Division: number ‡ |
| `CAPIDIV_NAME` | varchar | 61 | Division: name/description ‡ |
| `CAPIDEPT_NR` | smallint |  | Department: number ‡ |
| `CAPIDEPT_NAME` | varchar | 61 | Department: name/description ‡ |
| `CLCARD_CODE` | varchar | 17 | Customer/vendor account code ‡ |
| `CLCARD_DEFINITION_` | varchar | 201 | Customer/vendor account title ‡ |
| `CLCARD_SPECODE` | varchar | 11 | Customer/vendor account: special code ‡ |
| `CLCARD_TAXOFFICE` | varchar | 31 | Customer/vendor account: tax office ‡ |
| `CLCARD_TAXNR` | varchar | 16 | Customer/vendor account: tax number ‡ |
| `CLCARD_CYPHCODE` | varchar | 11 | Customer/vendor account: authorization code ‡ |
| `CLCARD_INCHARGE` | varchar | 41 | Customer/vendor account: contact person ‡ |
| `CLCARD_ACTIVE` | smallint |  | Customer/vendor account: status (0: In use, 1: Not in use) ‡ |
| `CLCARD_ACTIVE_ADI` | varchar | 35 | Customer/vendor account: status (as text) ‡ |
| `CLCARD_CITY` | varchar | 21 | Customer/vendor account: city name ‡ |
| `CLCARD_TRADINGGRP` | varchar | 17 | Customer/vendor account: trading group ‡ |
| `CLCARD_CARDTYPE` | smallint |  | Customer/vendor account: card type (1: Customer, 2: Vendor, 3: Customer and vendor) ‡ |
| `CLCARD_CARDTYPE_ADI` | varchar | 40 | Customer/vendor account: card type (as text) ‡ |
| `PAYPLANS_CODE` | varchar | 17 | Payment plan code ‡ |
| `PAYPLANS_DEFINITION_` | varchar | 201 | Payment plan description ‡ |
| `PAYPLANS_SPECODE` | varchar | 11 | Payment plan: special code ‡ |
| `PAYPLANS_CYPHCODE` | varchar | 11 | Payment plan: authorization code ‡ |
| `PROJECT_CODE` | varchar | 101 | Project code ‡ |
| `PROJECT_NAME` | varchar | 101 | Project description ‡ |
| `EMCENTER_CODE` | varchar | 101 | Cost center: overhead code ‡ |
| `EMCENTER_DEFINITION_` | varchar | 101 | Cost center: overhead description ‡ |
| `SLSMAN_CODE` | varchar | 25 | Salesperson code ‡ |
| `SLSMAN_DEFINITION_` | varchar | 51 | Salesperson description ‡ |

## LV_XXX_SALES_SERVICE_TOTAL

Service transaction totals by service card, invoice type and time ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD` | int |  | Period number ‡ |
| `SRVCARD_CODE` | varchar | 25 | Service card code ‡ |
| `INVOICE_GRPCODE` | smallint |  | Invoice: group code (1: Purchase invoice; 2: Sales invoice) ‡ |
| `INVOICE_GRPCODE_TIPI` | varchar | 40 | Invoice: group code (as text) ‡ |
| `STLINE_CANCELLED` | smallint |  | Transaction: canceled (1: Yes, 0: No) ‡ |
| `STLINE_CANCELLED_AÇIKLAMA` | varchar | 43 | Transaction: canceled (as text) ‡ |
| `STLINE_YEAR` | int |  | Year of the transaction date ‡ |
| `STLINE_QUARTER` | int |  | Quarter of the transaction date ‡ |
| `STLINE_HALF` | int |  | Half-year of the transaction date ‡ |
| `STLINE_MONTH` | int |  | Month of the transaction date ‡ |
| `STLINE_WEEK` | int |  | Week of the transaction date ‡ |
| `STLINE_DAY` | int |  | Day of the transaction date ‡ |
| `CAPIDIV_NR` | smallint |  | Division: number ‡ |
| `CAPIDEPT_NR` | smallint |  | Department: number ‡ |
| `CAPIWHOUSE_NR` | smallint |  | Warehouse: number ‡ |
| `SLSMAN_CODE` | varchar | 25 | Salesperson code ‡ |
| `STLINE_INPUT_AMOUNT` | float |  | Transaction: quantity (receipts) ‡ |
| `STLINE_OUTPUT_AMOUNT` | float |  | Transaction: quantity (issues) ‡ |
| `STLINE_INPUT_PRICE` | float |  | Transaction: unit price (receipts) ‡ |
| `STLINE_OUTPUT_PRICE` | float |  | Transaction: unit price (issues) ‡ |
| `STLINE_INPUT_TOTAL` | float |  | Transaction: total (receipts) ‡ |
| `STLINE_OUTPUT_TOTAL` | float |  | Transaction: total (issues) ‡ |
| `STLINE_INPUT_DISTCOST` | float |  | Transaction: cost distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTCOST` | float |  | Transaction: cost distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTDISC` | float |  | Transaction: discount distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTDISC` | float |  | Transaction: discount distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTEXP` | float |  | Transaction: expense distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTEXP` | float |  | Transaction: expense distributed to the line (issues) ‡ |
| `STLINE_INPUT_DISTPROM` | float |  | Transaction: promotion distributed to the line (receipts) ‡ |
| `STLINE_OUTPUT_DISTPROM` | float |  | Transaction: promotion distributed to the line (issues) ‡ |
| `STLINE_INPUT_VATAMNT` | float |  | Transaction: net VAT amount (receipts) ‡ |
| `STLINE_OUTPUT_VATAMNT` | float |  | Transaction: net VAT amount (issues) ‡ |
| `STLINE_INPUT_VATMATRAH` | float |  | Transaction: VAT base (receipts) ‡ |
| `STLINE_OUTPUT_VATMATRAH` | float |  | Transaction: VAT base (issues) ‡ |
| `STLINE_INPUT_OUTCOST` | float |  | Transaction: issue slip cost (receipts) ‡ |
| `STLINE_OUTPUT_OUTCOST` | float |  | Transaction: issue slip cost (issues) ‡ |
| `STLINE_INPUT_LINENET` | float |  | Transaction: net line total (receipts) ‡ |
| `STLINE_OUTPUT_LINENET` | float |  | Transaction: net line total (issues) ‡ |
| `STLINE_INPUT_DIFFPRCOST` | float |  | Transaction: price difference cost (receipts) ‡ |
| `STLINE_OUTPUT_DIFFPRCOST` | float |  | Transaction: price difference cost (issues) ‡ |
| `STLINE_INPUT_DIFFREPPRICE` | float |  | Transaction: total price difference (RC) (receipts) ‡ |
| `STLINE_OUTPUT_DIFFREPPRICE` | float |  | Transaction: total price difference (RC) (issues) ‡ |
| `STLINE_INPUT_DIFFPRCRCOST` | float |  | Transaction: RC cost arising from the price difference (receipts) ‡ |
| `STLINE_OUTPUT_DIFFPRCRCOST` | float |  | Transaction: RC cost arising from the price difference (issues) ‡ |

## LV_XXX_XX_MULTIADDTAXLN

Amounts of multiple additional taxes applied to slip lines ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FICHEREF` | int |  | Slip reference ‡ |
| `LINEREF` | int |  | Quality control line reference ‡ |
| `ADDTAXREF` | int |  | Additional tax reference ‡ |
| `ADDTAXAMOUNT` | float |  | Additional tax amount ‡ |
| `ADDTAXAMOUNTX` | float |  | Additional tax amount (additional currency) ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](18-vergi-ve-beyanname.md#lg_xxx_addtax) |  |
