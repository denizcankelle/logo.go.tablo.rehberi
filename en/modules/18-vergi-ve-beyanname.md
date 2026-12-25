# Taxes and Tax Returns

[← Home](../README.md) · [Türkçe](../../moduller/18-vergi-ve-beyanname.md) · 10 tables

| Table | Description |
|---|---|
| [`LG_XXX_ADDTAX`](#lg_xxx_addtax) | Additional tax cards * |
| [`LG_XXX_ADDTAXLINE`](#lg_xxx_addtaxline) | Additional tax rate/amount lines * |
| [`LG_XXX_MULTIADDTAX`](#lg_xxx_multiaddtax) | Multiple additional taxes linked to a card * |
| [`LG_XXX_XX_MULTIADDTAXLN`](#lg_xxx_xx_multiaddtaxln) | Additional tax details of slip lines * |
| [`LG_XXX_DEDUCTLIMITS`](#lg_xxx_deductlimits) | VAT withholding limits * |
| [`LG_XXX_TAXDECLHDR`](#lg_xxx_taxdeclhdr) | Tax return headers * |
| [`LG_XXX_TAXDECLLINE`](#lg_xxx_taxdeclline) | Tax return lines * |
| [`LG_XXX_TAXDECLLINEACC`](#lg_xxx_taxdecllineacc) | Accounts linked to tax return lines * |
| [`L_TAXOFFICE`](#l_taxoffice) | Tax offices ‡ |
| [`LG_XXX_RETTAXPEGG`](#lg_xxx_rettaxpegg) | Purchase/sales matching for VAT refunds * |

## LG_XXX_ADDTAX

Additional tax cards *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TAXGROUPID` | varchar | 31 | Additional tax group ID * |
| `TAXCODE` | varchar | 31 | Additional tax code * |
| `TAXDEF` | varchar | 61 | Additional tax description * |
| `ADDTOCOST` | smallint |  | Additional tax cost * |
| `EFFECTKDV` | smallint |  | Affects the VAT base * |
| `INLINENET` | smallint |  | Included in the line net amount * |
| `GLOBALCODE` | varchar |  | Global code * |
| `CANTEFFECTCOST` | smallint |  | Does not affect cost * |
| `MULTIPLEADDTAX` | smallint |  | More than one additional tax * |
| `MULTIPLEORDERNO` | smallint |  | Multiple additional tax sequence number * |
| `EFFECTTAXVAL` | smallint |  | Affects the tax value * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_ADDTAXLINE

Additional tax rate/amount lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ADDTAXREF` | int |  | Additional tax reference * |
| `BEGDATE` | datetime |  | Start date * |
| `TAXTYPE` | smallint |  | Tax type (0: Rate; 1: Amount) * |
| `RATE` | float |  | Rate * |
| `AMOUNT` | float |  | Amount * |
| `UNITTYPE` | smallint |  | Unit type * |
| `UNITSETREF` | int |  | Unit set reference * |
| `UNITREF` | int |  | Unit reference * |
| `DISCAMOUNT` | float |  | Discount amount * |
| `EXCEPTRATE` | float |  | Exemption rate * |
| `EXCEPTAMOUNT` | float |  | Exemption amount * |
| `COLLECTRATE` | float |  | Collection rate * |
| `COLLECTAMOUNT` | float |  | Collection amount * |
| `FCSPECODE` | varchar |  | Slip special code * |
| `TRSPECODE` | varchar |  | Line special code * |
| `TRSPECODE2` | varchar |  | Line special code 2 * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](#lg_xxx_addtax) |  |
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_MULTIADDTAX

Multiple additional taxes linked to a card *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CARDTYPE` | smallint |  | Card type * |
| `CARDREF` | int |  | Card reference * |
| `ADDTAXREF` | int |  | Additional tax reference * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](#lg_xxx_addtax) | * |

## LG_XXX_XX_MULTIADDTAXLN

Additional tax details of slip lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHETYPE` | smallint |  | Slip type * |
| `FICHEREF` | int |  | Slip reference * |
| `LINEREF` | int |  | Quality control line reference * |
| `ADDTAXREF` | int |  | Additional tax reference * |
| `ADDTAXAMOUNT` | float |  | Additional tax amount * |
| `ADDTAXVATMATRAH` | float |  | Additional tax base * |
| `ADDTAXAMNTISUPD` | smallint |  | Current additional tax amount * |
| `VATMATRAH` | float |  | VAT base * |
| `ADDTAXRATE` | float |  | Additional tax rate * |
| `ADDTAXCONVFACT` | float |  | Additional tax conversion factor * |
| `ADDTAXDISCAMOUNT` | float |  | Additional tax discount amount * |
| `EXADDTAXAMNT` | float |  | Exempt additional tax amount * |
| `EXADDTAXRATE` | float |  | Exempt additional tax rate * |
| `EXADDTAXCONVF` | float |  | Exempt additional tax conversion factor * |
| `ADDTAXACCREF` | int |  | Additional tax G/L account reference * |
| `ADDTAXCENTERREF` | int |  | Additional tax cost center reference * |
| `EXADDTAXAREF` | int |  | Exempt additional tax G/L account reference * |
| `EXADDTAXCREF` | int |  | Exempt additional tax cost center reference * |
| `OTHRADDTAXAREF` | int |  | Other additional tax G/L account reference * |
| `OTHRADDTAXCREF` | int |  | Other additional tax cost center reference * |
| `ADDTAXAMOUNTX` | float |  | Additional tax amount (additional currency) * |
| `ADDTAXVATMATRAHX` | float |  | Additional tax VAT base (additional currency) * |
| `ADDTAXCONVFACTX` | float |  | Additional tax conversion factor (additional currency) * |
| `ADDTAXDISCAMOUNTX` | float |  | Additional tax discount amount (additional currency) * |
| `EXADDTAXAMNTX` | float |  | Exempt additional tax amount (additional currency) * |
| `EXADDTAXCONVFX` | float |  | Exempt additional tax conversion factor (additional currency) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](#lg_xxx_addtax) | * |
| `ADDTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXADDTAXAREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `EXADDTAXCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `OTHRADDTAXAREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `OTHRADDTAXCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_DEDUCTLIMITS

VAT withholding limits *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `DEDUCTLIMIT` | float |  | VAT withholding limit * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_TAXDECLHDR

Tax return headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TYP` | smallint |  | Type * |
| `TAXDECLNO` | varchar |  | Tax return number * |
| `TAXOFFCODE` | varchar |  | Tax office code * |
| `PERIODTYP` | smallint |  | Period type * |
| `PERIOD` | smallint |  | Period * |
| `MONTH_` | smallint |  | Month * |
| `YEAR_` | smallint |  | Year * |
| `BEGDT` | datetime |  | Start date * |
| `ENDDT` | datetime |  | End date * |
| `PAYERINF_TAXIDNR` | varchar |  | Taxpayer's tax identification number * |
| `PAYERINF_NAME` | varchar |  | Taxpayer name * |
| `PAYERINF_SURNAME` | varchar |  | Taxpayer's last name * |
| `PAYERINF_EMAILADD` | varchar |  | Taxpayer's e-mail address * |
| `PAYERINF_CITYTELCD` | varchar |  | Taxpayer's phone area code * |
| `PAYERINF_TELNR` | varchar |  | Taxpayer's phone number * |
| `PAYERINF_IDENNR` | varchar |  | Taxpayer's Turkish national ID number * |
| `PAYERINF_TRDREGISNR` | varchar |  | Taxpayer's trade registry number * |
| `PAYERINF_BAGKURNR` | varchar |  | Taxpayer's "Bağ-Kur" (social security for the self-employed) number * |
| `AGENTINF_TAXIDNR` | varchar |  | Legal representative's tax identification number * |
| `AGENTINF_NAME` | varchar |  | Legal representative's first name * |
| `AGENTINF_SURNAME` | varchar |  | Legal representative's last name * |
| `AGENTINF_EMAILADD` | varchar |  | Legal representative's e-mail address * |
| `AGENTINF_CITYTELCD` | varchar |  | Legal representative's phone area code * |
| `AGENTINF_TELNR` | varchar |  | Legal representative's phone number * |
| `AGENTINF_IDENNR` | varchar |  | Legal representative's Turkish national ID number * |
| `AGENTINF_TRDREGISNR` | varchar |  | Legal representative's trade registry number * |
| `AGENTINF_BAGKURNR` | varchar |  | Legal representative's "Bağ-Kur" (social security for the self-employed) number * |
| `PERINF_TAXIDNR` | varchar |  | Contact person's tax identification number * |
| `PERINF_NAME` | varchar |  | Contact person's first name * |
| `PERINF_SURNAME` | varchar |  | Contact person's last name * |
| `PERINF_EMAILADD` | varchar |  | Contact person's e-mail address * |
| `PERINF_CITYTELCD` | varchar |  | Contact person's phone area code * |
| `PERINF_TELNR` | varchar |  | Contact person's phone number * |
| `PERINF_IDENNR` | varchar |  | Contact person's Turkish national ID number * |
| `PERINF_TRDREGISNR` | varchar |  | Contact person's trade registry number * |
| `PERINF_BAGKURNR` | varchar |  | Contact person's "Bağ-Kur" (social security for the self-employed) number * |
| `PREPINF_TAXIDNR` | varchar |  | Preparer's tax identification number * |
| `PREPINF_NAME` | varchar |  | Preparer's first name * |
| `PREPINF_SURNAME` | varchar |  | Preparer's last name * |
| `PREPINF_EMAILADD` | varchar |  | Preparer's e-mail address * |
| `PREPINF_CITYTELCD` | varchar |  | Preparer's phone area code * |
| `PREPINF_TELNR` | varchar |  | Preparer's phone number * |
| `PREPINF_IDENNR` | varchar |  | Preparer's Turkish national ID number * |
| `PREPINF_TRDREGISNR` | varchar |  | Preparer's trade registry number * |
| `PREPINF_BAGKURNR` | varchar |  | Preparer's "Bağ-Kur" (social security for the self-employed) number * |
| `SENDINF_TAXIDNR` | varchar |  | Sender's tax identification number * |
| `SENDINF_NAME` | varchar |  | Sender's first name * |
| `SENDINF_SURNAME` | varchar |  | Sender's last name * |
| `SENDINF_EMAILADD` | varchar |  | Sender's e-mail address * |
| `SENDINF_CITYTELCD` | varchar |  | Sender's phone area code * |
| `SENDINF_TELNR` | varchar |  | Sender's phone number * |
| `SENDINF_IDENNR` | varchar |  | Sender's Turkish national ID number * |
| `SENDINF_TRDREGISNR` | varchar |  | Sender's trade registry number * |
| `SENDINF_BAGKURNR` | varchar |  | Sender's "Bağ-Kur" (social security for the self-employed) number * |
| `YMMINF_TAXIDNR` | varchar |  | Sworn-in CPA (YMM) tax identification number * |
| `YMMINF_NAME` | varchar |  | Sworn-in CPA (YMM) first name * |
| `YMMINF_SURNAME` | varchar |  | Sworn-in CPA (YMM) last name * |
| `YMMINF_EMAILADD` | varchar |  | Sworn-in CPA (YMM) e-mail address * |
| `YMMINF_CITYTELCD` | varchar |  | Sworn-in CPA (YMM) phone area code * |
| `YMMINF_TELNR` | varchar |  | Sworn-in CPA (YMM) phone number * |
| `YMMINF_IDENNR` | varchar |  | Sworn-in CPA (YMM) Turkish national ID number * |
| `YMMINF_TRDREGISNR` | varchar |  | Sworn-in CPA (YMM) trade registry number * |
| `YMMINF_BAGKURNR` | varchar |  | Sworn-in CPA (YMM) "Bağ-Kur" (social security for the self-employed) number * |
| `TAXDECLCHK` | smallint |  | Tax return flag * |
| `TAXDECLID` | smallint |  | Tax return ID * |
| `ORGLOGOID` | varchar |  | Source data center record * |
| `OTHSERVTOT` | float |  | Other services total * |
| `WORKERCNT` | smallint |  | Number of employees * |
| `ACTIVITYSUB` | varchar |  | Field of activity * |
| `ACTIVITYSUB2` | varchar |  | Field of activity 2 * |
| `PCTRIALTYP` | smallint |  | Provisional tax/trial balance type * |
| `TRANSFERSTATUS` | smallint |  | Transfer status * |
| `BMAILTO` | varchar |  | E-mail recipient * |
| `BMAILCC` | varchar |  | E-mail copy (CC) * |
| `BMAILBCC` | varchar |  | E-mail blind copy (BCC) * |
| `USERNR` | smallint |  | User number * |
| `TCVRGNO` | varchar |  | Turkish national ID/tax number * |
| `PATSAHDURUM` | smallint |  | Patent ownership status * |
| `TAXDECLRADIO` | smallint |  | Tax return option field * |
| `TAXDECLSGKCHK` | smallint |  | Tax return SGK (Social Security Institution) flag * |
| `TAXDECLAPHBCHK` | smallint |  | Monthly premium and service document (APHB) flag * |
| `TAXDECLBRANCHN` | varchar |  | Tax return branch number * |
| `BRANCH` | smallint |  | Division * |
| `TAXDECLM19` | smallint |  | Tax return article 19 field * |
| `TAXDECLM20` | smallint |  | Tax return article 20 field * |
| `TAXDECLVERS` | smallint |  | Tax return version * |
| `BEGMONTH` | smallint |  | Start month * |
| `KISTDT` | int |  | Short period date * |
| `KISTREASON` | smallint |  | Short period reason * |
| `BYNTYP` | smallint |  | Declaration type * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_TAXDECLLINE

Tax return lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TAXDECLREF` | int |  | Tax return reference * |
| `LISTTYP` | smallint |  | List type * |
| `LINENR` | int |  | Line number * |
| `TXTARR1 … TXTARR25` | varchar |  | Text field * (25 fields) * |
| `DTARR1` | datetime |  | Date field 1 * |
| `DTARR2` | datetime |  | Date field 2 * |
| `DTARR3` | datetime |  | Date field 3 * |
| `NUMARR1 … NUMARR15` | float |  | Numeric field * (15 fields) * |
| `INTARR1 … INTARR7` | smallint |  | Integer field * (7 fields) * |
| `ACCARR1_ITEMLEVEL` | smallint |  | Account line 1: line level * |
| `ACCARR1_ITEMTYPE` | smallint |  | Account line 1: line type * |
| `ACCARR1_ITEMCODE` | varchar |  | Account line 1: line code * |
| `ACCARR1_ITEMNAME` | varchar |  | Account line 1: line name * |
| `ACCARR1_BEGCODE` | varchar |  | Account line 1: start account code * |
| `ACCARR1_ENDCODE` | varchar |  | Account line 1: end account code * |
| `ACCARR1_ACCTYPE` | smallint |  | Account line 1: account type * |
| `ACCARR1_REMTYPE` | smallint |  | Account line 1: balance type * |
| `ACCARR1_TOTTYPE` | smallint |  | Account line 1: total type * |
| `ACCARR1_FORMULA` | varchar |  | Account line 1: formula * |
| `ACCARR1_TOTAL` | float |  | Account line 1: total * |
| `ACCARR2_ITEMLEVEL` | smallint |  | Account line 2: line level * |
| `ACCARR2_ITEMTYPE` | smallint |  | Account line 2: line type * |
| `ACCARR2_ITEMCODE` | varchar |  | Account line 2: line code * |
| `ACCARR2_ITEMNAME` | varchar |  | Account line 2: line name * |
| `ACCARR2_BEGCODE` | varchar |  | Account line 2: start account code * |
| `ACCARR2_ENDCODE` | varchar |  | Account line 2: end account code * |
| `ACCARR2_ACCTYPE` | smallint |  | Account line 2: account type * |
| `ACCARR2_REMTYPE` | smallint |  | Account line 2: balance type * |
| `ACCARR2_TOTTYPE` | smallint |  | Account line 2: total type * |
| `ACCARR2_FORMULA` | varchar |  | Account line 2: formula * |
| `ACCARR2_TOTAL` | float |  | Account line 2: total * |
| `ACCARR3_ITEMLEVEL` | smallint |  | Account line 3: line level * |
| `ACCARR3_ITEMTYPE` | smallint |  | Account line 3: line type * |
| `ACCARR3_ITEMCODE` | varchar |  | Account line 3: line code * |
| `ACCARR3_ITEMNAME` | varchar |  | Account line 3: line name * |
| `ACCARR3_BEGCODE` | varchar |  | Account line 3: start account code * |
| `ACCARR3_ENDCODE` | varchar |  | Account line 3: end account code * |
| `ACCARR3_ACCTYPE` | smallint |  | Account line 3: account type * |
| `ACCARR3_REMTYPE` | smallint |  | Account line 3: balance type * |
| `ACCARR3_TOTTYPE` | smallint |  | Account line 3: total type * |
| `ACCARR3_FORMULA` | varchar |  | Account line 3: formula * |
| `ACCARR3_TOTAL` | float |  | Account line 3: total * |
| `ACCARR4_ITEMLEVEL` | smallint |  | Account line 4: line level * |
| `ACCARR4_ITEMTYPE` | smallint |  | Account line 4: line type * |
| `ACCARR4_ITEMCODE` | varchar |  | Account line 4: line code * |
| `ACCARR4_ITEMNAME` | varchar |  | Account line 4: line name * |
| `ACCARR4_BEGCODE` | varchar |  | Account line 4: start account code * |
| `ACCARR4_ENDCODE` | varchar |  | Account line 4: end account code * |
| `ACCARR4_ACCTYPE` | smallint |  | Account line 4: account type * |
| `ACCARR4_REMTYPE` | smallint |  | Account line 4: balance type * |
| `ACCARR4_TOTTYPE` | smallint |  | Account line 4: total type * |
| `ACCARR4_FORMULA` | varchar |  | Account line 4: formula * |
| `ACCARR4_TOTAL` | float |  | Account line 4: total * |
| `ACCARR5_ITEMLEVEL` | smallint |  | Account line 5: line level * |
| `ACCARR5_ITEMTYPE` | smallint |  | Account line 5: line type * |
| `ACCARR5_ITEMCODE` | varchar |  | Account line 5: line code * |
| `ACCARR5_ITEMNAME` | varchar |  | Account line 5: line name * |
| `ACCARR5_BEGCODE` | varchar |  | Account line 5: start account code * |
| `ACCARR5_ENDCODE` | varchar |  | Account line 5: end account code * |
| `ACCARR5_ACCTYPE` | smallint |  | Account line 5: account type * |
| `ACCARR5_REMTYPE` | smallint |  | Account line 5: balance type * |
| `ACCARR5_TOTTYPE` | smallint |  | Account line 5: total type * |
| `ACCARR5_FORMULA` | varchar |  | Account line 5: formula * |
| `ACCARR5_TOTAL` | float |  | Account line 5: total * |
| `ACCARR6_ITEMLEVEL` | smallint |  | Account line 6: line level * |
| `ACCARR6_ITEMTYPE` | smallint |  | Account line 6: line type * |
| `ACCARR6_ITEMCODE` | varchar |  | Account line 6: line code * |
| `ACCARR6_ITEMNAME` | varchar |  | Account line 6: line name * |
| `ACCARR6_BEGCODE` | varchar |  | Account line 6: start account code * |
| `ACCARR6_ENDCODE` | varchar |  | Account line 6: end account code * |
| `ACCARR6_ACCTYPE` | smallint |  | Account line 6: account type * |
| `ACCARR6_REMTYPE` | smallint |  | Account line 6: balance type * |
| `ACCARR6_TOTTYPE` | smallint |  | Account line 6: total type * |
| `ACCARR6_FORMULA` | varchar |  | Account line 6: formula * |
| `ACCARR6_TOTAL` | float |  | Account line 6: total * |
| `ACCARR7_ITEMLEVEL` | smallint |  | Account line 7: line level * |
| `ACCARR7_ITEMTYPE` | smallint |  | Account line 7: line type * |
| `ACCARR7_ITEMCODE` | varchar |  | Account line 7: line code * |
| `ACCARR7_ITEMNAME` | varchar |  | Account line 7: line name * |
| `ACCARR7_BEGCODE` | varchar |  | Account line 7: start account code * |
| `ACCARR7_ENDCODE` | varchar |  | Account line 7: end account code * |
| `ACCARR7_ACCTYPE` | smallint |  | Account line 7: account type * |
| `ACCARR7_REMTYPE` | smallint |  | Account line 7: balance type * |
| `ACCARR7_TOTTYPE` | smallint |  | Account line 7: total type * |
| `ACCARR7_FORMULA` | varchar |  | Account line 7: formula * |
| `ACCARR7_TOTAL` | float |  | Account line 7: total * |
| `ACCARR8_ITEMLEVEL` | smallint |  | Account line 8: line level * |
| `ACCARR8_ITEMTYPE` | smallint |  | Account line 8: line type * |
| `ACCARR8_ITEMCODE` | varchar |  | Account line 8: line code * |
| `ACCARR8_ITEMNAME` | varchar |  | Account line 8: line name * |
| `ACCARR8_BEGCODE` | varchar |  | Account line 8: start account code * |
| `ACCARR8_ENDCODE` | varchar |  | Account line 8: end account code * |
| `ACCARR8_ACCTYPE` | smallint |  | Account line 8: account type * |
| `ACCARR8_REMTYPE` | smallint |  | Account line 8: balance type * |
| `ACCARR8_TOTTYPE` | smallint |  | Account line 8: total type * |
| `ACCARR8_FORMULA` | varchar |  | Account line 8: formula * |
| `ACCARR8_TOTAL` | float |  | Account line 8: total * |
| `ACCARR9_ITEMLEVEL` | smallint |  | Account line 9: line level * |
| `ACCARR9_ITEMTYPE` | smallint |  | Account line 9: line type * |
| `ACCARR9_ITEMCODE` | varchar |  | Account line 9: line code * |
| `ACCARR9_ITEMNAME` | varchar |  | Account line 9: line name * |
| `ACCARR9_BEGCODE` | varchar |  | Account line 9: start account code * |
| `ACCARR9_ENDCODE` | varchar |  | Account line 9: end account code * |
| `ACCARR9_ACCTYPE` | smallint |  | Account line 9: account type * |
| `ACCARR9_REMTYPE` | smallint |  | Account line 9: balance type * |
| `ACCARR9_TOTTYPE` | smallint |  | Account line 9: total type * |
| `ACCARR9_FORMULA` | varchar |  | Account line 9: formula * |
| `ACCARR9_TOTAL` | float |  | Account line 9: total * |
| `ACCARR10_ITEMLEVEL` | smallint |  | Account line 10: line level * |
| `ACCARR10_ITEMTYPE` | smallint |  | Account line 10: line type * |
| `ACCARR10_ITEMCODE` | varchar |  | Account line 10: line code * |
| `ACCARR10_ITEMNAME` | varchar |  | Account line 10: line name * |
| `ACCARR10_BEGCODE` | varchar |  | Account line 10: start account code * |
| `ACCARR10_ENDCODE` | varchar |  | Account line 10: end account code * |
| `ACCARR10_ACCTYPE` | smallint |  | Account line 10: account type * |
| `ACCARR10_REMTYPE` | smallint |  | Account line 10: balance type * |
| `ACCARR10_TOTTYPE` | smallint |  | Account line 10: total type * |
| `ACCARR10_FORMULA` | varchar |  | Account line 10: formula * |
| `ACCARR10_TOTAL` | float |  | Account line 10: total * |
| `ORGLOGOID` | varchar |  | Source data center record * |
| `TAXDECCHCK1` | smallint |  | Tax return line flag 1 * |
| `TAXDECCHCK2` | smallint |  | Tax return line flag 2 * |
| `TAXDECCHCK3` | smallint |  | Tax return line flag 3 * |
| `TAXDECCHCK4` | smallint |  | Tax return line flag 4 * |
| `COUNTRYCODE` | varchar |  | Country code * |
| `ITEMDEFS` | varchar |  | Material descriptions * |
| `ITEMAMOUNTS` | varchar |  | Material quantities * |
| `TAXASSESSMENTTYPE` | smallint |  | Assessment type * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_TAXDECLLINEACC

Accounts linked to tax return lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TAXDECLHDREF` | int |  | Tax return header reference * |
| `TAXDECLLNREF` | int |  | Tax return line reference * |
| `ACCOUNTREF` | int |  | G/L account reference * |
| `FIELDNR` | smallint |  | Field number * |
| `ISSUBACC` | smallint |  | Is a subaccount * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

## L_TAXOFFICE

Tax offices ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `ADDR1` | varchar |  | Address line 1 * |
| `ADDR2` | varchar |  | Address line 2 * |
| `CNTRNR` | int |  | Country number * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_RETTAXPEGG

Purchase/sales matching for VAT refunds *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TAXDECLREF` | int |  | Tax return reference * |
| `LINENR` | smallint |  | Line number * |
| `RETTYPE` | smallint |  | Refund type * |
| `PINVREF` | int |  | Purchase invoice reference * |
| `PLINEREF` | int |  | Purchase line reference * |
| `SINVREF` | int |  | Sales invoice reference * |
| `SLINEREF` | int |  | Sales line reference * |
| `ITEMREF` | int |  | Material card reference * |
| `AMOUNT` | float |  | Quantity/amount * |
| `TOTAL` | float |  | Total * |
| `TOTALVAT` | float |  | Total VAT * |
| `PINVDATE` | datetime |  | Purchase invoice date * |
| `PINVDOCODE` | varchar |  | Purchase invoice document number * |
| `PINVFICHENO` | varchar |  | Purchase invoice slip number * |
| `PPERIODNR` | int |  | Purchase period number * |
| `SPERIODNR` | int |  | Sales period number * |
| `EXPORTVATAMNT` | float |  | Export VAT amount * |
| `CUSTDOCNO` | varchar |  | GGB (customs import declaration) form number * |
| `RETTRANSCODE` | varchar |  | Refund transaction code * |
| `UOMREF` | int |  | Unit reference * |
| `CLIENTREF` | int |  | Customer/vendor account reference * |
| `PEXIMFCTYPE` | smallint |  | Purchase foreign trade slip type * |
| `SEXIMFCTYPE` | smallint |  | Sales foreign trade slip type * |
| `PLINETYPE` | smallint |  | Purchase line type * |
| `UPLOADTYPE` | varchar |  | Incurred VAT type * |
| `DOCDISPER` | int |  | Document deduction period * |
| `DOCUPLPER` | int |  | Document period in which the VAT was incurred * |
| `SMAINAMNT` | float |  | Sales main unit quantity * |
| `PAMOUNT` | float |  | Purchase quantity in the refund * |
| `VREGNUMBER` | varchar |  | Vehicle registration number * |
| `VIDENNUMBER` | varchar |  | Vehicle chassis number * |
| `TOTALBASEDSLP` | float |  | Supporting slip total * |
| `TOTALVATBASEDSLP` | float |  | Supporting slip VAT total * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
