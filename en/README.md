[Türkçe](../README.md)

# Logo GO Tables

A reference to the tables of the Logo GO database, grouped by module. Logo GO is a Turkish ERP system for small and medium-sized businesses that runs on SQL Server. The guide is based on GO 3 and GO Wings; GO Plus users can also use it as a starting point. 398 tables and 11,337 fields (33 of the tables are `LV_` views) with their types, descriptions, relationships and indexes. 68 more payroll tables are listed by name and purpose.

> **Note:** Some of the descriptions were prepared with the help of AI. This project is not official Logo Yazılım documentation and may contain errors. Tables can change by version; check them in your own database before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/logo.go.tablo.rehberi/en/)** (works on phones too)

## Marks: read this first

There is no published open table list for GO, so a mark shows how each table and field is known. The marks are at the end of the table description and of each field description. They do not mean the same as the marks in the Tiger guide.

| Mark | Meaning | Tables |
|---|---|---|
| none | Seen in a query written for GO, in an application connected to a GO database, or in a GO release note | 81 |
| `‡` | Seen in Logo queries shared by GO and Tiger. These sources are written for both programs or do not say which one they are for; they do not count as proof for GO | 186 |
| `*` | Not seen in a GO source. Taken from the Tiger guide because GO has the module | 199 |
| `†` | Used only for fields: seen in GO, but the description was interpreted from the name | |

Tables marked `*` or `‡` are expected to exist in GO too, but verify them in your own database before use.

## Relation to the Tiger guide

This guide is based on the [Logo Tiger Table Guide](https://github.com/denizcankelle/tiger.tablo.rehberi/blob/main/en/README.md). GO and Tiger share most of their tables, but we did not assume this; the tables were compared with open GO sources.

- Production, planning, quality control, maintenance, distribution, budget, leasing and CRM tables were left out. You can find them in the Tiger guide.
- 276 fields that are not in the Tiger guide were added; 266 of them come from GO sources.
- The `LV_` views that totals are read from are collected [in a separate section](modules/25-lv-gorunumleri.md).

Details: [differences between GO and Tiger](guide/differences-from-tiger.md)

## Modules

| Module | Tables | Seen in GO | Shared `‡` | From Tiger `*` |
|---|---|---|---|---|
| [Material Management](modules/01-malzeme.md) | 24 | 11 | 7 | 6 |
| [Units, Barcodes and Variants](modules/02-birim-ve-varyant.md) | 14 | 6 | 4 | 4 |
| [Customer/vendor account](modules/03-cari.md) | 11 | 7 | 2 | 2 |
| [Invoice](modules/04-fatura.md) | 7 | 1 | 1 | 5 |
| [Orders, Requisitions and Quotations](modules/05-siparis-ve-talep.md) | 8 | 4 | 0 | 4 |
| [Prices, Sales Definitions and Campaigns](modules/06-satis-ve-fiyat.md) | 15 | 4 | 6 | 5 |
| [Service](modules/07-hizmet.md) | 4 | 4 | 0 | 0 |
| [Checks and Promissory Notes](modules/08-cek-ve-senet.md) | 4 | 3 | 0 | 1 |
| [Cash Desk](modules/09-kasa.md) | 5 | 1 | 2 | 2 |
| [Banking and Loans](modules/10-banka.md) | 10 | 5 | 1 | 4 |
| [Payments and Collections](modules/11-odeme.md) | 8 | 3 | 0 | 5 |
| [Collateral](modules/12-teminat.md) | 4 | 0 | 0 | 4 |
| [General Ledger](modules/13-muhasebe.md) | 24 | 5 | 4 | 15 |
| [Fixed Assets](modules/14-sabit-kiymet.md) | 8 | 0 | 2 | 6 |
| [Cost](modules/15-maliyet.md) | 5 | 0 | 1 | 4 |
| [Exports](modules/16-ihracat.md) | 8 | 0 | 0 | 8 |
| [e-Documents](modules/17-e-belge.md) | 24 | 2 | 0 | 22 |
| [Taxes and Tax Returns](modules/18-vergi-ve-beyanname.md) | 10 | 0 | 1 | 9 |
| [Project](modules/19-proje.md) | 1 | 1 | 0 | 0 |
| [Workflow, Approvals and Scheduled Tasks](modules/20-is-akisi.md) | 12 | 0 | 0 | 12 |
| [General Definitions](modules/21-genel-tanimlar.md) | 19 | 4 | 7 | 8 |
| [Documents, History and Report Design](modules/22-dokuman-ve-rapor.md) | 31 | 4 | 7 | 20 |
| [System and Administration](modules/23-sistem.md) | 56 | 5 | 8 | 43 |
| [Vendors and Vendor Evaluation](modules/24-tedarikci-degerlendirme.md) | 11 | 0 | 1 | 10 |
| [LV Views](modules/25-lv-gorunumleri.md) | 33 | 11 | 22 | 0 |
| [Payroll and Human Resources (Bordro Plus)](modules/26-bordro.md) | 110 | 0 | 110 | 0 |

## Other files

- [List of all tables](https://denizcankelle.github.io/logo.go.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables and codes](guide/tables.md)
- [Ready-made reports](reports/README.md): 21 reports, including aging, stock, account statement, open orders, trial balance, inventory turnover, purchasing performance, VAT check and sales by salesperson
- How to: [Logo GO: trial balance query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/logo-go-mizan.html)
- [Table relationships](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/logo-go.html))
- [Common mistakes](guide/common-mistakes.md)
- [Differences between GO and Tiger](guide/differences-from-tiger.md)
- [Checking against your own database](guide/verification.md)
- [Versions and changes](CHANGELOG.md)

Other guides: [Logo Tiger](https://github.com/denizcankelle/tiger.tablo.rehberi), [Netsis](https://github.com/denizcankelle/netsis.tablo.rehberi), [SAP S/4HANA](https://github.com/denizcankelle/sap.hana.tablo.rehberi)

Search all programs at once and compare tables: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- In table names `XXX` is the company number and `XX` is the period number: `LG_XXX_XX_INVOICE` → `LG_001_01_INVOICE`.
- The marks `*`, `‡` and `†` are explained [above](#marks-read-this-first). Some of the descriptions of fields marked `*` were interpreted only from the name.
- If the type is `-`, the type of the field is unknown.
- Names that start with `LV_` are views: `LV_XXX_XX_STINVTOT` → `LV_001_01_STINVTOT`. Totals are read from these views.
- Text lengths mostly come from old version documentation; they may be longer in newer versions.
- RC means reporting currency, TC means transaction currency.
- Fields whose names end in `REF` usually point to the `LOGICALREF` field of another table.
- The example queries only read data.

### Terms

| Logo term | In this guide |
|---|---|
| Cari hesap | Customer/vendor account |
| Fiş | Slip (a transaction document) |
| İrsaliye | Delivery note |
| İşyeri | Division |
| Ambar, stok yeri | Warehouse, storage location |
| Çek, senet, bordro | Check, promissory note, check/note slip |
| Muhasebeleştirme | Posting to the general ledger (G/L) |
| Tevkifat | VAT withholding |
| Stopaj | Withholding tax |
| Karma koli | Mixed package |
| Müstahsil makbuzu | Farmer receipt (issued when buying from a farmer) |

### System fields

These fields are common to many tables and are listed in a single line on the module pages.

| Field | Description |
|---|---|
| `SITEID` | Data center number |
| `RECSTATUS` | Record status |
| `ORGLOGICREF` | Reference of the original record |
| `CAPIBLOCK_CREATEDBY` | User who created the record |
| `CAPIBLOCK_CREADEDDATE` | Creation date (the field name is spelled this way in the database too) |
| `CAPIBLOCK_CREATEDHOUR`, `MIN`, `SEC` | Creation hour, minute, second |
| `CAPIBLOCK_MODIFIEDBY` | User who last modified the record |
| `CAPIBLOCK_MODIFIEDDATE` | Last modification date |
| `CAPIBLOCK_MODIFIEDHOUR`, `MIN`, `SEC` | Last modification hour, minute, second |

## Sources

Content sources:

- [denizcankelle/tiger.tablo.rehberi](https://github.com/denizcankelle/tiger.tablo.rehberi), Apache 2.0. The basis of the tables, fields and descriptions. Its sources: [ugurozpinar/Logo](https://github.com/ugurozpinar/Logo), Apache 2.0 ([license text](../lisanslar/Apache-2.0.txt)) and [canberkdoger/logo-tiger-araclar](https://github.com/canberkdoger/logo-tiger-araclar), MIT ([license text](../lisanslar/MIT-logo-tiger-araclar.txt))
- [wolcy97/logo-erp-rehberi](https://github.com/wolcy97/logo-erp-rehberi), Apache 2.0 ([license text](../lisanslar/Apache-2.0.txt)): column names and types of the `LV_` views. The descriptions were written here
- [serkansonmez/LogoSQL](https://github.com/serkansonmez/LogoSQL), GPL 3.0: used to check field names and codes in the payroll tables; no text or code was taken
- [Data transfer tables (November 2012)](https://www.sdmyazilim.com.tr/var/uploads/1500538501-aktarimlar.pdf), Logo: field names of 25 payroll tables only; descriptions were written here

Sources used to check what exists in GO (no code or text was taken):

- [serkansonmez/LogoSQL](https://github.com/serkansonmez/LogoSQL), GPL 3.0: table names, field names and types in queries that access a GO 3 database
- [hulyayildirim/LOGOYAZILIM_RAPORLAR](https://github.com/hulyayildirim/LOGOYAZILIM_RAPORLAR), no license stated: existence of table and field names in GO 3 queries
- Two GO Wings warehouse management projects with no stated license and a [GO 3 blog](https://www.tumblr.com/sonerorhan): existence of names only
- A desktop application and a web application connected to a GO database, no license stated: existence of names only
- [GO Plus release notes](https://www.logohizmetmerkezi.com/indirme-merkezi/logo-go-plus-2-32-0000-versiyonu-kullanima-sunuldu.html): added fields and views
- Logo's public product pages, price lists, release notes and GO 3 user manuals: module scope ([links](guide/differences-from-tiger.md))

Shared sources used for the `‡` mark (existence of names only):

- [mdrmz/Piksel_STDIO-LOGO-TIGER](https://github.com/mdrmz/Piksel_STDIO-LOGO-TIGER), [dogukankosan/UTSLogoEntegrasyon](https://github.com/dogukankosan/UTSLogoEntegrasyon), [sametzengins/Logo-ERP-Gelistirici-Rehberi](https://github.com/sametzengins/Logo-ERP-Gelistirici-Rehberi), all MIT; [wolcy97/logo-erp-rehberi](https://github.com/wolcy97/logo-erp-rehberi), Apache 2.0
- 12 Logo integration projects with no stated license and two web pages that list table names

## Contributing

If you have a GO database, the most valuable contribution is to run the [verification tool](guide/verification.md) and report whether the tables marked `*` exist in yours. For a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/logo.go.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real customer data, passwords or connection details.

English descriptions are kept in `ceviri/en.json`; the pages in `en/modules` are generated from it. After a change run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order.

## License

[Apache 2.0](../LICENSE). The notices of the source projects are in the [NOTICE](../NOTICE) file.

Logo, Logo GO and Tiger are trademarks of their respective owners. This project is not affiliated with Logo Yazılım.
