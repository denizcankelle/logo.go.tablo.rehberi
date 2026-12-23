# Differences Between GO and Tiger

[← Home](../README.md) · [Türkçe](../../go/tiger-farklari.md)

Only differences that can be confirmed from an open source are listed. Package contents change over time; see Logo's current pages before you decide what to buy. The information was checked in December 2026.

## Database

| Topic | Finding | Source |
|---|---|---|
| Shared structure | According to Logo, moving from GO 3 or a Tiger product to Tiger Wings only needs a company database update; Wings has no separate design | [Logo document](https://docs.logo.com.tr/x/UgeqBw) |
| Table names | All Logo tables in the GO 3 and GO Wings queries we examined are also in the Tiger guide | `LG_001_CLCARD`, `LG_001_01_STLINE` and others |
| Fields | Queries that write to a GO 3 database show the field lists of four tables: `STLINE`, `STFICHE`, `CLFICHE`, `CLFLINE`. Of 441 field rows compared with the Tiger guide, all but one have the same type; the exception is `STLINE.ABVATSTATUS` (int in GO 3) | [serkansonmez/LogoSQL](https://github.com/serkansonmez/LogoSQL) |
| Totals | GO 3 and GO Wings queries read stock, customer/vendor account and G/L totals from `LV_` views. The GO Plus release notes also say that the old total tables are no longer written to | [Common mistakes](common-mistakes.md), [LV views](../modules/25-lv-gorunumleri.md) |
| Shared release notes | The same database changes are announced together for Tiger 3, GO 3, Tiger Plus and GO Plus. For example, the `EMFLINEREF` field was added to bank, cash desk and account lines | [GO Plus 2.32 notes](https://www.logohizmetmerkezi.com/indirme-merkezi/logo-go-plus-2-32-0000-versiyonu-kullanima-sunuldu.html) |
| Database server | GO 3 and GO Wings run only on MS SQL Server; Tiger 3 also supports Oracle | [GO Wings](https://www.logo.com.tr/en/urun/logo-go-wings), [Tiger 3](https://www.logo.com.tr/en/urun/logo-tiger-3) |

A table can also contain fields of modules that GO does not have. For example, the `STLINE` table of GO 3 has production order and quality control fields. The presence of a field does not mean that the module is used in GO.

## User limit

| Product | Maximum users | Source |
|---|---|---|
| GO 3, GO Wings | 16 | [GO Wings price list](https://cdn.logo.com.tr/files/logocomtr//Uploads/Documents/logo-go-wings-fiyat-listesi.pdf), [GO 3 introduction](https://www.muhasebenews.com/?p=116719) |
| Tiger 3, Tiger Wings | 51 | [Tiger 3 price list](https://cdn.logo.com.tr/files/logocomtr/Uploads/Documents/logo-tiger-3-fiyat-listesi.pdf) |
| Tiger Wings Enterprise | No limit | [Logo document](https://docs.logo.com.tr/x/UgeqBw) |

## Modules

Sources: the price lists above for the main package and options, and Logo's release notes for product-level changes. The release notes state which products each change covers.

| Module | GO 3, GO Wings | Tiger 3, Tiger Wings | In this guide |
|---|---|---|---|
| Materials, orders, delivery notes, invoices | Yes | Yes | Yes |
| Customer/vendor accounts, checks/notes, cash desk, bank, credit cards | Yes | Yes | Yes |
| General ledger, fixed assets, inflation accounting, additional tax | Yes | Yes | Yes |
| Requisitions, installments | Yes | Requisitions yes; installments not listed separately | Yes |
| Serial/lot, storage locations, variants, projects, collateral, campaigns, bank loans, workflow tasks | Not listed separately in the main package, but release notes include GO products | Yes | Yes, most tables are marked `*` |
| e-Export transactions | Paid option | Foreign trade option (import and export) | Export tables only |
| e-Fatura (e-invoice), e-Arşiv (e-archive), e-İrsaliye (e-delivery note), e-Defter (e-ledger) | Paid option | Paid option | Yes |
| Vendor evaluation, reflection (cost allocation entries), record retention, record history, mobile notifications, scheduled tasks | Described in the GO 3 user manual (2016) | Yes | Yes, most tables are marked `*` |
| Quick production, bill of materials | Sources conflict: not in the price list or the GO 3 manual, and the related release notes do not cover GO; a partner page says GO 3 and GO Wings have a quick production slip | Yes | No. Not added because there is no conclusive source |
| Sales routes, budget, leasing, letters of credit | Not in the GO 3 manual | Yes | No |
| Distribution and packing | Not among the options; the related release notes do not cover GO | Paid option | No |
| Quotations | Not among the options; however, an application connected to a GO database queries the `PURCHOFFER` table | Paid option | Quotation header and lines only |
| Configuration management, financial consolidation | Not among the options | Paid option | No |
| Work orders, planning (MRP), quality control, maintenance | No | In the release notes, only for Enterprise products | No |
| Inward processing permits (DİİB) | The related release note does not cover GO | Yes | No |

Release notes used: [1](https://docs.logo.com.tr/x/5WUFAw), [2](https://docs.logo.com.tr/x/iRAFAw), [3](https://docs.logo.com.tr/x/gBQFAw), [4](https://docs.logo.com.tr/x/7wHABg), [5](https://docs.logo.com.tr/x/fgrGB), [6](https://docs.logo.com.tr/x/AhKqBw), [7](https://docs.logo.com.tr/x/DQHlBw).

## Versions

- GO Wings is the version of GO 3 that can also be used on the web ([source](https://www.muhasebenews.com/logo-go-wings/)).
- GO Plus is the product before GO 3. No GO Plus query was examined for this guide, but the tables and fields named in the GO Plus release notes were taken into account. Logo's CRM integration document shows the same company and period split as Tiger for GO Plus and GO 3 too ([source](https://docs.logo.com.tr/download/attachments/22805388/Logo%20CRM%20ERP%20Entegrasyon%20Yap%C4%B1s%C4%B1.pdf?api=v2)).
- Logo renamed its products in 2026. In December 2026 the English product address of GO Wings opens the Logo Edge T-Series page ([source](https://www.logo.com.tr/en/product/logo-go-wings)). The module table on that page is not the same as the GO Wings package; for example, production is a paid option in the Basic package. This guide is based on GO 3 and GO Wings.
