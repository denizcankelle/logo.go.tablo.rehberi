# Ready-Made Reports

[← Home](../README.md) · [Türkçe](../../go/raporlar/README.md)

| Report | What it shows |
|---|---|
| [Customer/vendor aging](01-cari-yaslandirma.sql) | Open receivables split into 30/60/90 days by due date |
| [Overdue receivables](02-vadesi-gecen-alacaklar.sql) | Accounts with an overdue balance |
| [Stock by warehouse](03-ambar-bazinda-stok.sql) | Actual stock in each warehouse |
| [Profitability by material](04-malzeme-karliligi.sql) | Net sales, cost and profit percentage |
| [VAT list](05-kdv-listesi.sql) | VAT base and VAT by invoice type and rate |
| [Slow-moving stock](06-hareketsiz-stoklar.sql) | Materials without an issue for a long time |
| [Monthly sales](07-aylik-satis.sql) | Sales, returns and net sales by month |
| [Revenue by customer](08-musteri-ciro.sql) | Customer revenue and share of the total |
| [Customer/vendor balances](09-cari-bakiyeleri.sql) | Debit, credit and balance of customer/vendor accounts |
| [Open orders](10-acik-siparisler.sql) | Sales order lines waiting to be shipped |
| [Best-selling materials](11-en-cok-satanlar.sql) | Sales quantity and amount after returns |
| [Trial balance](12-mizan.sql) | Debit, credit and balance of G/L accounts |
| [Checks in portfolio](13-portfoydeki-cekler.sql) | Customer checks and notes on hand, by due date |
| [Bank account balances](14-banka-bakiyeleri.sql) | Money in, money out and balance of bank accounts |
| [Stock below level](15-seviye-altindaki-stoklar.sql) | Materials below the minimum or safety level |
| [Sales by salesperson](16-satis-elemani-satislari.sql) | Invoice count, sales, returns and net sales of each salesperson |
| [Customer/vendor account statement](17-cari-ekstre.sql) | Transactions of one account with the balance brought forward and a running balance |
| [Monthly G/L account activity](18-aylik-hesap-hareketleri.sql) | Debit and credit by account and month from the slip lines |
| [Inventory turnover](19-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](20-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [VAT check](21-kdv-kontrolu.sql) | Differences between recorded VAT and VAT calculated from the rate |

- `001` is the company number and `01` is the period number; change them to your own.
- Change the dates in the `DECLARE` lines at the top of each file.
- Stock and G/L totals are read from views whose names start with `LV_`. If an old version does not have the view, try `LG_`.
- All tables and fields in the reports were seen in GO sources; no field marked `*` or `‡` is used.
- The queries read only the period you choose. Earlier periods are not included unless there is an opening balance slip.
- The queries only read data.
- The queries were tested with made-up sample data, converted to a database other than SQL Server. Compare the results with your own GO reports before you rely on them.
