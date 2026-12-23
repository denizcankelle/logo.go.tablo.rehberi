# Common Mistakes

[← Home](../README.md) · [Türkçe](../../go/sik-yapilan-hatalar.md)

## 1. Counting canceled records

Canceled slips stay in the table. When you calculate totals, add the `CANCELLED = 0` condition to both the header and the line.

## 2. Not separating line types

Besides materials, `STLINE` and `ORFLINE` also hold discount, expense, promotion and service lines. Use `LINETYPE = 0` in material reports. On a service line `STOCKREF` points to a service card, not a material.

## 3. Leaving out the module number

`CLFLINE.SOURCEFREF` and `PAYTRANS.FICHEREF` point to a different table in each module. A join without a `MODULENR` condition returns unrelated records that happen to have the same number.

```sql
-- Correct: only account transactions that come from invoices
SELECT f.FICHENO, h.AMOUNT
FROM LG_001_01_CLFLINE h
JOIN LG_001_01_INVOICE f ON f.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 4;
```

## 4. Adding the all-warehouses record again

In the `STINVTOT` and `GNTOTST` totals, `INVENNO = -1` is the total of all warehouses. If you sum without a warehouse condition, the stock comes out doubled.

## 5. Joining the invoice header to its lines and summing

When you join the header to the lines, `NETTOTAL` is repeated once per line.

```sql
-- Wrong: NETTOTAL is repeated on every line
SELECT SUM(f.NETTOTAL)
FROM LG_001_01_INVOICE f
JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF;

-- Correct
SELECT SUM(NETTOTAL)
FROM LG_001_01_INVOICE
WHERE TRCODE IN (7, 8, 9) AND CANCELLED = 0;
```

## 6. Not deducting returns

Returns are separate invoice types and their amounts are positive. For net sales, subtract returns (2, 3) from sales (`TRCODE` 7, 8, 9).

## 7. Ignoring the unit

`STLINE.AMOUNT` is in the unit selected on the line. To convert it to the main unit:

```sql
AMOUNT * UINFO2 / NULLIF(UINFO1, 0)
```

## 8. Forgetting the period

Tables that start with `LG_001_01_` hold only that period. In a report across years, add each period's table with `UNION ALL`. Take care not to count opening balance slips twice.

## 9. Missing the end date

Use a range that excludes the end, and write dates in the `'20260131'` format:

```sql
WHERE DATE_ >= '20260101' AND DATE_ < '20260201'
```

## 10. Looking for totals in the old tables

Old queries read totals from tables such as `LG_001_01_STINVTOT` or `LG_001_01_GNTOTCL`. According to the GO Plus release notes, these totals were moved to views: G/L in 2.14 (`EMUHTOT`), stock and services in 2.19 (`STINVTOT`, `STINVENS`, `VRNTINVTOT`, `VRNTINVENS`, `SRVTOT`, `SRVNUMS`), customer/vendor accounts in 2.34 (`GNTOTCL`, `CLTOTFIL`). The old tables are not deleted but are no longer written to, so a query can return old or empty results without an error. Use the view with the same name that starts with `LV_`:

```sql
SELECT INVENNO, SUM(ONHAND) AS STOCK
FROM LV_001_01_STINVTOT
WHERE INVENNO <> -1
GROUP BY INVENNO;
```

## 11. Running a Tiger query as it is

The tables GO and Tiger share have the same names, so most queries work in GO too. The tables of modules that GO does not have, such as production and distribution, may be empty or may not exist at all. Read the [differences from Tiger](differences-from-tiger.md) before you move a query.

## 12. Joining salespeople without filtering by company

`LG_SLSMAN` is shared by all companies. If you read the list directly without a `FIRMNR` condition, salespeople of other companies are returned too:

```sql
SELECT CODE, DEFINITION_
FROM LG_SLSMAN
WHERE FIRMNR = 1;
```

## 13. Assuming the report views exist in every installation

Views with Turkish column names, such as `LV_001_01_SALES_INV_TRX`, were seen in a source shared by GO and Tiger; we could not confirm that GO has them. Check that they exist before use:

```sql
SELECT name FROM sys.views WHERE name LIKE 'LV[_]001[_]%' ORDER BY name;
```

## 14. Writing directly to the database

When Logo saves a slip, it also updates the total and link tables. Adding or changing records with SQL can corrupt the totals. Use Logo's own import tools to write data, and connect with a read-only user for queries.
