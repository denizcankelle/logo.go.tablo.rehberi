# Project

[← Home](../README.md) · [Türkçe](../../moduller/19-proje.md) · 1 tables

| Table | Description |
|---|---|
| [`LG_XXX_PROJECT`](#lg_xxx_project) | Project cards |

## LG_XXX_PROJECT

Project cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 17 | Project code |
| `NAME` | varchar | 51 | Project description ‡ |
| `SPECODE` | varchar | 11 | Project special code * |
| `CYPHCODE` | varchar | 11 | Project authorization code * |
| `ACTIVE` | smallint |  | Usage status (in use / not in use) * |
| `WFSTATUS` | int |  | Not in use * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `PRJRESPON` | varchar | 51 | Project contractor * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `IOCTRL` | smallint |  | Receipt/issue control * |
| `SPECODE2` | varchar |  | Special code 2 * |
| `SPECODE3` | varchar |  | Special code 3 * |
| `SPECODE4` | varchar |  | Special code 4 * |
| `SPECODE5` | varchar |  | Special code 5 * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`
