# e-Documents

[← Home](../README.md) · [Türkçe](../../moduller/17-e-belge.md) · 24 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_EINVOICEDET`](#lg_xxx_xx_einvoicedet) | e-invoice (e-Fatura) and e-delivery note ("e-İrsaliye") details * |
| [`LG_XXX_XX_EARCHIVEDET`](#lg_xxx_xx_earchivedet) | e-archive invoice ("e-Arşiv") details |
| [`LG_XXX_XX_EPRODUCERRECDET`](#lg_xxx_xx_eproducerrecdet) | e-farmer receipt (e-Müstahsil makbuzu) details * |
| [`LG_XXX_XX_ETRADESMANINVDET`](#lg_xxx_xx_etradesmaninvdet) | e-Self-employment/tradesman document details * |
| [`LG_XXX_XX_RESPONSEHISTORY`](#lg_xxx_xx_responsehistory) | e-Document response history * |
| [`LG_XXX_EBOOKINFO`](#lg_xxx_ebookinfo) | e-ledger (e-Defter) period information * |
| [`LG_XXX_EBOOKPARAMS`](#lg_xxx_ebookparams) | e-ledger (e-Defter) parameters * |
| [`LG_XXX_XX_EBOOKDETAILDOC`](#lg_xxx_xx_ebookdetaildoc) | e-ledger (e-Defter) document details |
| [`LG_XXX_XX_GIBACCFICHE`](#lg_xxx_xx_gibaccfiche) | GIB (Revenue Administration) Defter Beyan slips * |
| [`LG_XXX_XX_GIBACCFICHELN`](#lg_xxx_xx_gibaccficheln) | GIB (Revenue Administration) Defter Beyan slip lines * |
| [`LG_XXX_XX_EINVOICELOG`](#lg_xxx_xx_einvoicelog) | e-invoice (e-Fatura) matching records * |
| [`LG_XXX_XX_LDXRECDELREQ`](#lg_xxx_xx_ldxrecdelreq) | LDX record deletion requests * |
| [`LG_XXX_XX_SPECTEMPLATES`](#lg_xxx_xx_spectemplates) | Custom e-document design templates * |
| [`L_DRIVERS`](#l_drivers) | Drivers * |
| [`L_GIBDOCTYPE`](#l_gibdoctype) | GIB (Revenue Administration) document types * |
| [`L_GIBLINETYPE`](#l_giblinetype) | GIB (Revenue Administration) line types * |
| [`L_GIBRECTYPE`](#l_gibrectype) | GIB (Revenue Administration) record types * |
| [`L_GIBSUBRECTYPE`](#l_gibsubrectype) | GIB (Revenue Administration) record subtypes * |
| [`L_GIBDOCLINETYPEREL`](#l_gibdoclinetyperel) | Mapping of GIB document and line types * |
| [`L_GIBLINERECTYPEREL`](#l_giblinerectyperel) | Mapping of GIB line and record types * |
| [`L_GIBLNSBRCTYPREL`](#l_giblnsbrctyprel) | Mapping of GIB line and record subtypes * |
| [`L_GIBFAREGTYPE`](#l_gibfaregtype) | GIB (Revenue Administration) fixed asset types * |
| [`L_GIBOTHERPARAMS`](#l_gibotherparams) | Other GIB (Revenue Administration) parameters * |
| [`L_GIBMMPARAM`](#l_gibmmparam) | GIB (Revenue Administration) integration keys * |

## LG_XXX_XX_EINVOICEDET

e-invoice (e-Fatura) and e-delivery note ("e-İrsaliye") details *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INVOICEREF` | int |  | Invoice reference * |
| `STFREF` | int |  | Material slip reference * |
| `EINVOICETYP` | smallint |  | e-invoice (e-Fatura) type * |
| `PROFILEID` | smallint |  | e-Document scenario (profile) * |
| `ESTATUS` | smallint |  | e-Document status * |
| `ESTARTDATE` | datetime |  | Period start date * |
| `EENDDATE` | datetime |  | Period end date * |
| `EDESCRIPTION` | varchar |  | Period description * |
| `EDURATION` | float |  | Period duration * |
| `EDURATIONTYPE` | smallint |  | Period duration unit * |
| `TAXTYPE` | smallint |  | Tax type * |
| `TUNAME` | varchar |  | Tourist's first name * |
| `TUSURNAME` | varchar |  | Tourist's last name * |
| `TUPASSPORTNO` | varchar |  | Tourist's passport number * |
| `TUPASSPORTDATE` | datetime |  | Passport date * |
| `TUNATIONALITY` | varchar |  | Tourist's nationality * |
| `TUNATIONALITYNAME` | varchar |  | Tourist's nationality name * |
| `TUBANKNAME` | varchar |  | Tourist's bank name * |
| `TUBNACCOUNTNO` | varchar |  | Tourist's bank account number * |
| `TUBNBRANCH` | varchar |  | Tourist's bank branch * |
| `TUPAYMENTNOTE` | varchar |  | Tourist payment note * |
| `TUBNCURR` | varchar |  | Tourist's bank account currency * |
| `ADDR1` | varchar |  | Address line 1 * |
| `ADDR2` | varchar |  | Address line 2 * |
| `CITYCODE` | varchar |  | City code * |
| `CITY` | varchar |  | City * |
| `COUNTRYCODE` | varchar |  | Country code * |
| `COUNTRY` | varchar |  | Country * |
| `DISTRICTCODE` | varchar |  | Neighborhood code * |
| `DISTRICT` | varchar |  | Neighborhood name * |
| `TOWNCODE` | varchar |  | District code * |
| `TOWN` | varchar |  | District name * |
| `EXITTOWN` | varchar |  | Exit district * |
| `EXITGATECODE` | varchar |  | Exit gate code * |
| `EXITGATE` | varchar |  | Exit gate * |
| `AGENCYCODE` | varchar |  | Intermediary institution code * |
| `AGENCY` | varchar |  | Intermediary institution * |
| `EXITCOUNTRYCODE` | varchar |  | Exit country code * |
| `EXITCOUNTRY` | varchar |  | Exit country * |
| `TRANSPORTTYP` | smallint |  | Transport type * |
| `TRANSPORTTYPCODE` | varchar |  | Transport type code * |
| `TRANSPORTTYPNAME` | varchar |  | Transport type name * |
| `EXITDATE` | datetime |  | Exit date * |
| `EXITTIME` | int |  | Exit time * |
| `FLIGHTNUMBER` | varchar |  | Flight number * |
| `GUIDE` | varchar |  | Guide * |
| `TURETPRICE` | float |  | Tourist refund amount * |
| `SENDEINVCUSTOM` | smallint |  | Send the e-invoice (e-Fatura) to customs * |
| `EINVOICETYPSGK` | smallint |  | e-invoice (e-Fatura) type (SGK, Social Security Institution) * |
| `TAXPAYERCODE` | varchar |  | Taxpayer code * |
| `TAXPAYERNAME` | varchar |  | Taxpayer name * |
| `DOCUMENTNOSGK` | varchar |  | SGK (Social Security Institution) file/document number * |
| `DRIVERNAME1` | varchar |  | Driver's first name 1 * |
| `DRIVERNAME2` | varchar |  | Driver's first name 2 * |
| `DRIVERNAME3` | varchar |  | Driver's first name 3 * |
| `DRIVERSURNAME1` | varchar |  | Driver's last name 1 * |
| `DRIVERSURNAME2` | varchar |  | Driver's last name 2 * |
| `DRIVERSURNAME3` | varchar |  | Driver's last name 3 * |
| `DRIVERTCKNO1` | varchar |  | Driver's Turkish national ID number 1 * |
| `DRIVERTCKNO2` | varchar |  | Driver's Turkish national ID number 2 * |
| `DRIVERTCKNO3` | varchar |  | Driver's Turkish national ID number 3 * |
| `PLATENUM1` | varchar |  | License plate 1 * |
| `PLATENUM2` | varchar |  | License plate 2 * |
| `PLATENUM3` | varchar |  | License plate 3 * |
| `CHASSISNUM1` | varchar |  | Trailer/chassis number 1 * |
| `CHASSISNUM2` | varchar |  | Trailer/chassis number 2 * |
| `CHASSISNUM3` | varchar |  | Trailer/chassis number 3 * |
| `RESPONSECODE` | smallint |  | Response code * |
| `RESPONSESTATUS` | smallint |  | Response status * |
| `STATUSDESC` | varchar |  | Status description * |
| `RESPONSECODEDESP` | smallint |  | e-delivery note ("e-İrsaliye") response code * |
| `RESPONSESTATUSDESP` | smallint |  | e-delivery note ("e-İrsaliye") response status * |
| `STATUSDESCDESP` | varchar |  | e-delivery note ("e-İrsaliye") status description * |
| `ORDFCREF` | int |  | Order slip reference * |
| `CHAINDELIVERY` | smallint |  | Chain delivery * |
| `SELLERCLIENTREF` | int |  | Seller account reference * |
| `TAXNRTOPAY` | varchar |  | Tax identification number * |
| `TELCODE` | varchar |  | Phone area code * |
| `TELNR` | varchar |  | Phone number * |
| `ENRGPLATENUM` | varchar |  | Energy/charging vehicle license plate * |
| `ENRGCARID` | varchar |  | Energy/charging vehicle ID * |
| `CHRGBEGDATE` | datetime |  | Charging start date * |
| `CHRGBEGTIME` | int |  | Charging start time * |
| `CHRGENDDATE` | datetime |  | Charging end date * |
| `CHRGENDTIME` | int |  | Charging end time * |
| `ESURAPORID` | varchar |  | ESÜ (electric vehicle charging unit) report ID * |
| `ESURAPORIDDATE` | datetime |  | ESÜ (electric vehicle charging unit) report date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

## LG_XXX_XX_EARCHIVEDET

e-archive invoice ("e-Arşiv") details

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INVOICEREF` | int |  | Invoice reference ‡ |
| `INSTALLMENTNUMBER` | varchar |  | Number of installments * |
| `EARCHIVESTATUS` | smallint |  | e-archive invoice ("e-Arşiv") status ‡ |
| `SENDMOD` | smallint |  | Sending method * |
| `INTSALESADDR` | varchar |  | Online sales address * |
| `INTPAYMENTDESC` | varchar |  | Online sales payment description * |
| `INTPAYMENTTYPE` | smallint |  | Online sales payment type * |
| `INTPAYMENTAGENT` | varchar |  | Online sales payment intermediary * |
| `INTPAYMENTDATE` | datetime |  | Online sales payment date * |
| `OCKSERIALNUMBER` | varchar |  | ÖKC (fiscal cash register) serial number * |
| `OCKZNUMBER` | varchar |  | ÖKC (fiscal cash register) Z report number * |
| `OCKFICHENUMBER` | varchar |  | ÖKC (fiscal cash register) receipt number * |
| `OCKFICHEDATE` | datetime |  | ÖKC (fiscal cash register) receipt date * |
| `STFREF` | int |  | Material slip reference * |
| `ISCOMP` | smallint |  | Is an institution * |
| `TAXNR` | varchar |  | Tax number * |
| `TCKNO` | varchar |  | Turkish national ID number * |
| `NAME` | varchar |  | Name/description * |
| `SURNAME` | varchar |  | Last name * |
| `DEFINITION_` | varchar |  | Description * |
| `ADDR1` | varchar |  | Address line 1 * |
| `ADDR2` | varchar |  | Address line 2 * |
| `CITYCODE` | varchar |  | City code * |
| `CITY` | varchar |  | City * |
| `COUNTRYCODE` | varchar |  | Country code * |
| `COUNTRY` | varchar |  | Country * |
| `POSTCODE` | varchar |  | Postal code * |
| `DISTRICTCODE` | varchar |  | Neighborhood code * |
| `DISTRICT` | varchar |  | Neighborhood name * |
| `TOWNCODE` | varchar |  | District code * |
| `TOWN` | varchar |  | District name * |
| `EMAILADDR` | varchar |  | E-mail address * |
| `ISPERCURR` | smallint |  | Sole proprietorship company * |
| `INSTEADOFDESP` | smallint |  | Serves as a delivery note * |
| `TAXOFFICE` | varchar |  | Tax office * |
| `TELCODES1` | varchar |  | Phone area code 1 * |
| `TELCODES2` | varchar |  | Phone area code 2 * |
| `TELNRS1` | varchar |  | Phone number 1 * |
| `TELNRS2` | varchar |  | Phone number 2 * |
| `OLDEARCHIVESTATUS` | smallint |  | Previous e-archive invoice ("e-Arşiv") status * |
| `DRIVERNAME1` | varchar |  | Driver's first name 1 * |
| `DRIVERNAME2` | varchar |  | Driver's first name 2 * |
| `DRIVERNAME3` | varchar |  | Driver's first name 3 * |
| `DRIVERSURNAME1` | varchar |  | Driver's last name 1 * |
| `DRIVERSURNAME2` | varchar |  | Driver's last name 2 * |
| `DRIVERSURNAME3` | varchar |  | Driver's last name 3 * |
| `DRIVERTCKNO1` | varchar |  | Driver's Turkish national ID number 1 * |
| `DRIVERTCKNO2` | varchar |  | Driver's Turkish national ID number 2 * |
| `DRIVERTCKNO3` | varchar |  | Driver's Turkish national ID number 3 * |
| `PLATENUM1` | varchar |  | License plate 1 * |
| `PLATENUM2` | varchar |  | License plate 2 * |
| `PLATENUM3` | varchar |  | License plate 3 * |
| `CHASSISNUM1` | varchar |  | Trailer/chassis number 1 * |
| `CHASSISNUM2` | varchar |  | Trailer/chassis number 2 * |
| `CHASSISNUM3` | varchar |  | Trailer/chassis number 3 * |
| `RESPONSECODE` | smallint |  | Response code * |
| `RESPONSESTATUS` | smallint |  | Response status * |
| `STATUSDESC` | varchar |  | Status description * |
| `ORDFCREF` | int |  | Order slip reference * |
| `CHAINDELIVERY` | smallint |  | Chain delivery * |
| `SELLERCLIENTREF` | int |  | Seller account reference * |
| `RESPONSECODEDESP` | smallint |  | e-delivery note ("e-İrsaliye") response code * |
| `RESPONSESTATUSDESP` | smallint |  | e-delivery note ("e-İrsaliye") response status * |
| `STATUSDESCDESP` | varchar |  | e-delivery note ("e-İrsaliye") status description * |
| `ENRGPLATENUM` | varchar |  | Energy/charging vehicle license plate * |
| `ENRGCARID` | varchar |  | Energy/charging vehicle ID * |
| `CHRGBEGDATE` | datetime |  | Charging start date * |
| `CHRGBEGTIME` | int |  | Charging start time * |
| `CHRGENDDATE` | datetime |  | Charging end date * |
| `CHRGENDTIME` | int |  | Charging end time * |
| `ESURAPORID` | varchar |  | ESÜ (electric vehicle charging unit) report ID * |
| `ESURAPORIDDATE` | datetime |  | ESÜ (electric vehicle charging unit) report date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

## LG_XXX_XX_EPRODUCERRECDET

e-farmer receipt (e-Müstahsil makbuzu) details *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INVOICEREF` | int |  | Invoice reference * |
| `EPRODRSTATUS` | smallint |  | e-farmer receipt (e-Müstahsil makbuzu) status * |
| `SENDMOD` | smallint |  | Sending method * |
| `STFREF` | int |  | Material slip reference * |
| `TAXNR` | varchar |  | Tax number * |
| `TCKNO` | varchar |  | Turkish national ID number * |
| `NAME` | varchar |  | Name/description * |
| `SURNAME` | varchar |  | Last name * |
| `DEFINITION_` | varchar |  | Description * |
| `ADDR1` | varchar |  | Address line 1 * |
| `ADDR2` | varchar |  | Address line 2 * |
| `CITYCODE` | varchar |  | City code * |
| `CITY` | varchar |  | City * |
| `COUNTRYCODE` | varchar |  | Country code * |
| `COUNTRY` | varchar |  | Country * |
| `POSTCODE` | varchar |  | Postal code * |
| `DISTRICTCODE` | varchar |  | Neighborhood code * |
| `DISTRICT` | varchar |  | Neighborhood name * |
| `TOWNCODE` | varchar |  | District code * |
| `TOWN` | varchar |  | District name * |
| `EMAILADDR` | varchar |  | E-mail address * |
| `ISCOMP` | smallint |  | Is an institution * |
| `DELIVERYDATE` | datetime |  | Date of delivery * |
| `RESPONSECODE` | smallint |  | Response code * |
| `RESPONSESTATUS` | smallint |  | Response status * |
| `STATUSDESC` | varchar |  | Status description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

## LG_XXX_XX_ETRADESMANINVDET

e-Self-employment/tradesman document details *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHEREF` | int |  | Slip reference * |
| `ETRADSTATUS` | smallint |  | e-Document status * |
| `GRPCODE` | smallint |  | Group code * |
| `SENDMOD` | smallint |  | Sending method * |
| `TAXNR` | varchar |  | Tax number * |
| `TCKNO` | varchar |  | Turkish national ID number * |
| `NAME` | varchar |  | Name/description * |
| `SURNAME` | varchar |  | Last name * |
| `DEFINITION_` | varchar |  | Description * |
| `ADDR1` | varchar |  | Address line 1 * |
| `ADDR2` | varchar |  | Address line 2 * |
| `CITYCODE` | varchar |  | City code * |
| `CITY` | varchar |  | City * |
| `COUNTRYCODE` | varchar |  | Country code * |
| `COUNTRY` | varchar |  | Country * |
| `POSTCODE` | varchar |  | Postal code * |
| `DISTRICTCODE` | varchar |  | Neighborhood code * |
| `DISTRICT` | varchar |  | Neighborhood name * |
| `TOWNCODE` | varchar |  | District code * |
| `TOWN` | varchar |  | District name * |
| `EMAILADDR` | varchar |  | E-mail address * |
| `ISCOMP` | smallint |  | Is an institution * |
| `RESPONSECODE` | smallint |  | Response code * |
| `RESPONSESTATUS` | smallint |  | Response status * |
| `STATUSDESC` | varchar |  | Status description * |

## LG_XXX_XX_RESPONSEHISTORY

e-Document response history *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DOCTYPE` | smallint |  | Document type * |
| `DOCREF` | int |  | Document reference * |
| `DATE_` | datetime |  | Date * |
| `TIME_` | int |  | Time * |
| `ESTATUS` | smallint |  | e-Document status * |
| `RESPONSECODE` | smallint |  | Response code * |
| `RESPONSESTATUS` | smallint |  | Response status * |
| `RESPONSEDESC` | varchar |  | Response description * |

## LG_XXX_EBOOKINFO

e-ledger (e-Defter) period information *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TYP` | smallint |  | Type * |
| `CONTROLNO` | varchar |  | Control number * |
| `DATEOFCREATE` | datetime |  | Creation date * |
| `PERMONTH` | smallint |  | Period month * |
| `PERYEAR` | smallint |  | Period year * |
| `FTELNRTYPE` | smallint |  | Company phone type * |
| `FTELCODE` | varchar |  | Company phone area code * |
| `FTELNR` | varchar |  | Company phone number * |
| `REPORTSTARTDATE` | datetime |  | Report start date * |
| `REPORTENDDATE` | datetime |  | Report end date * |
| `SMMTELNRTYPE` | smallint |  | CPA (SMM) phone type * |
| `SMMTELCODE` | varchar |  | CPA (SMM) phone area code * |
| `SMMTELNR` | varchar |  | CPA (SMM) phone number * |
| `BOOKSTATUS` | smallint |  | Ledger status * |
| `GENEXP1` | varchar |  | General description 1 * |
| `GENEXP2` | varchar |  | General description 2 * |
| `GENEXP3` | varchar |  | General description 3 * |
| `GENEXP4` | varchar |  | General description 4 * |
| `GENEXP5` | varchar |  | General description 5 * |
| `GENEXP6` | varchar |  | General description 6 * |
| `FILESIZE` | int |  | File size * |
| `CONTROLNOBEG` | varchar |  | Start control number * |
| `FILECOUNT` | smallint |  | Number of files * |
| `BRANCH` | smallint |  | Division * |
| `WITHTIMESTAMP` | smallint |  | Time-stamped * |
| `TIMESTAMPDATE` | datetime |  | Time stamp date * |
| `TIMESTAMPTIME` | int |  | Time stamp time * |
| `WITHGROUP` | smallint |  | Grouped by set * |
| `TAXNR` | varchar |  | Tax number * |
| `GROUPNO` | smallint |  | Group number * |
| `PARTLYSENT` | smallint |  | Sent in parts * |
| `SENDSTATUSSTR` | varchar |  | Sending status text * |
| `BJOURNALNO` | int |  | Start journal number * |
| `EJOURNALNO` | int |  | End journal number * |
| `BGLOBLINENO` | int |  | Start consecutive line no. * |
| `EGLOBLINENO` | int |  | End consecutive line no. * |
| `TOTALDEBIT` | float |  | Total debit * |
| `TOTALCREDIT` | float |  | Total credit * |
| `CURRTYPE` | smallint |  | Currency type * |
| `ORJREPSTARTDATE` | datetime |  | Original report start date * |
| `SENDINGCNT` | smallint |  | Sending count * |
| `BACKUPSTATUS` | smallint |  | Backup status * |
| `ACCVALUES1 … ACCVALUES10` | float |  | Account value * (10 fields) * |
| `JOURNALCOUNT` | int |  | Number of journal entries * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_EBOOKPARAMS

e-ledger (e-Defter) parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LINENR` | smallint |  | Line number * |
| `MODULENR` | smallint |  | Module number * |
| `TRANSTYPE1 … TRANSTYPE40` | smallint |  | Transaction type * (40 fields) * |
| `EINVTYPE1` | smallint |  | e-invoice (e-Fatura) type 1 * |
| `EINVTYPE2` | smallint |  | e-invoice (e-Fatura) type 2 * |
| `EINVTYPE3` | smallint |  | e-invoice (e-Fatura) type 3 * |
| `EINVTYPE4` | smallint |  | e-invoice (e-Fatura) type 4 * |
| `DOCNOFOREBOOK` | smallint |  | e-ledger (e-Defter) document number * |
| `DOCDATEFOREBOOK` | smallint |  | e-ledger (e-Defter) document date * |
| `DOCEXP` | varchar |  | Document description * |
| `PAYMTHD` | varchar |  | Payment method * |

## LG_XXX_XX_EBOOKDETAILDOC

e-ledger (e-Defter) document details

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `EMFICHEREF` | int |  | G/L slip reference † |
| `DOCUMENTTYPE` | smallint |  | Document type * |
| `EXPLAIN` | varchar |  | Description * |
| `DOCUMENTNR` | varchar |  | Document number * |
| `DOCUMENTDATE` | datetime |  | Document date * |
| `PAYTYPE` | varchar |  | Payment type * |
| `UNDOCUMENTED` | smallint |  | Without a document * |
| `NOPAYMENT` | smallint |  | Without payment * |
| `EMFLINEREF` | int |  | G/L line reference † |
| `MODULENR` | smallint |  | Module number * |
| `SOURCEFREF` | int |  | Slip reference in the specified module * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |

## LG_XXX_XX_GIBACCFICHE

GIB (Revenue Administration) Defter Beyan slips *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHENO` | varchar |  | Slip number * |
| `DATE_` | datetime |  | Date * |
| `DOCDATE` | datetime |  | Document date * |
| `SPECODE` | varchar |  | Special code * |
| `DOCODE` | varchar |  | Document number * |
| `TRCODE` | smallint |  | Transaction type * |
| `VATTOTAL` | float |  | VAT total * |
| `GROSSTOTAL` | float |  | Total * |
| `NETTOTAL` | float |  | Net total * |
| `GENEXP` | varchar |  | General description * |
| `TOTALACTIVE` | float |  | Total active * |
| `TOTALPASSIVE` | float |  | Not-in-use total * |
| `GIBDOCTYPREF` | int |  | GIB document type reference * |
| `GIBDOCSERIALNO` | varchar |  | GIB document serial number * |
| `GIBDOCROWNO` | varchar |  | GIB document sequence number * |
| `GIBCLCARDTYPE` | smallint |  | GIB customer/vendor account type * |
| `GIBCLCARDREF` | int |  | GIB customer/vendor account reference * |
| `GIBCLCARDNAME` | varchar |  | GIB customer/vendor account first name * |
| `GIBCLCARDSURNAME` | varchar |  | GIB customer/vendor account last name * |
| `GIBCREDITCARDTOTAL` | float |  | GIB credit card amount * |
| `GIBCOUNTRYREF` | int |  | GIB country reference * |
| `GIBID` | varchar |  | GIB ID * |
| `GIBSTATUS` | smallint |  | GIB status * |
| `SOURCEFICHEREF` | int |  | Source slip reference * |
| `SOURCEFICHETYPE` | smallint |  | Source slip type * |
| `PERIODICITYDOCREF` | int |  | Periodicity document reference * |

## LG_XXX_XX_GIBACCFICHELN

GIB (Revenue Administration) Defter Beyan slip lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FICHEREF` | int |  | Slip reference * |
| `ACCREF` | int |  | G/L account reference * |
| `VATACCREF` | int |  | VAT G/L account reference * |
| `TRCODE` | smallint |  | Transaction type * |
| `VATINCLUDE` | smallint |  | VAT included * |
| `LINENR` | smallint |  | Line number * |
| `SIGN` | smallint |  | Debit/credit sign * |
| `TOTAL` | float |  | Total * |
| `LINENET` | float |  | Net line total * |
| `VATRATE` | float |  | VAT rate * |
| `VATTOTAL` | float |  | VAT total * |
| `LINEEXP` | varchar |  | Line description * |
| `VATCALCDIFF` | float |  | VAT difference on the purchase invoice * |
| `GIBLINETYPREF` | int |  | GIB line type reference * |
| `GIBRECTYPREF` | int |  | GIB record type reference * |
| `GIBSUBRECTYPREF` | int |  | GIB record subtype reference * |
| `GIBINCMTAXREF` | int |  | GIB income tax withholding reference * |
| `GIBINCMTAXRATE` | float |  | GIB income tax withholding rate * |
| `GIBINCMTAXTOTAL` | float |  | GIB income tax withholding amount * |
| `GIBEXPSALESREF` | int |  | GIB export/exempt sale type reference * |
| `GIBPARTDEDUCTREF` | int |  | GIB partial VAT withholding type reference * |
| `GIBPARTDEDUCTRATE` | float |  | GIB partial VAT withholding rate * |
| `GIBPARTDEDUCTTOTAL` | float |  | GIB partial VAT withholding amount * |
| `GIBOTHEROPRREF` | int |  | GIB other transaction type reference * |
| `GIBPARTEXCEPTREF` | int |  | GIB partial exemption type reference * |
| `GIBFULLEXCEPTREF` | int |  | GIB full exemption type reference * |
| `NOVAT` | smallint |  | Without VAT * |
| `GIBPAYMENTTYPREF` | int |  | GIB payment type reference * |
| `GIBCUSTVATMATRAH` | float |  | GIB special VAT base * |
| `GIBCUSTSTOCKTOTAL` | float |  | GIB special base goods price * |
| `GIBCUSTEXTPAYMENT` | float |  | GIB special base additional payment * |
| `GIBID` | varchar |  | GIB ID * |
| `FAREGREF` | int |  | Fixed asset record reference * |
| `GIBFAREGEXPTYPREF` | int |  | GIB fixed asset expense type reference * |
| `GIBCOSTID` | varchar |  | GIB cost ID * |
| `GIBSALESQUANTITY` | float |  | GIB sales quantity * |
| `GIBFAREGSALESREF` | int |  | GIB fixed asset sale reference * |
| `PERIODICITY` | smallint |  | Periodicity * |
| `PARENTPERCTYGIBID` | varchar |  | GIB ID of the parent periodicity record * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](14-sabit-kiymet.md#lg_xxx_faregist) | * |

## LG_XXX_XX_EINVOICELOG

e-invoice (e-Fatura) matching records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `INVFCNO` | varchar |  | Invoice number * |
| `INVFCDATE` | datetime |  | Invoice date * |
| `STFCNO` | varchar |  | Delivery note number * |
| `STFCDATE` | datetime |  | Delivery note date * |
| `STFCNOIN` | varchar |  | Incoming delivery note number * |
| `STFCREF` | int |  | Material slip reference * |
| `ITEMCODE` | varchar |  | Material code * |
| `UOMCODE` | varchar |  | Unit code * |
| `AMOUNT` | float |  | Quantity/amount * |
| `ITEMREF` | int |  | Material card reference * |
| `UOMREF` | int |  | Unit reference * |
| `ERRORTYP` | smallint |  | Error type * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |

## LG_XXX_XX_LDXRECDELREQ

LDX record deletion requests *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DOCTYPE` | smallint |  | Document type * |
| `DOCREF` | int |  | Document reference * |
| `DOCTRCODE` | smallint |  | Document transaction type * |
| `DOCNUMBER` | varchar |  | Document number * |
| `DOCDATE` | datetime |  | Document date * |
| `DOCAUXCODE` | varchar |  | Document special code * |
| `DOCDESC` | varchar |  | Document description * |
| `ARPLID` | varchar |  | Customer/vendor account ID * |
| `ORGLOGOID` | varchar |  | Source data center record * |
| `PARAM1` | int |  | Parameter 1 * |
| `PARAM2` | varchar |  | Parameter 2 * |
| `PARAM3` | int |  | Parameter 3 * |
| `PARAM4` | varchar |  | Parameter 4 * |

## LG_XXX_XX_SPECTEMPLATES

Custom e-document design templates *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `HEADERREF` | int |  | Header reference * |
| `DOCTYPE` | smallint |  | Document type * |
| `EDOCTYPE` | smallint |  | e-Document type * |
| `SPECCODE` | varchar |  | Special code * |
| `TEMPLATENAME` | varchar |  | Template name * |
| `LDATA` | image |  | Binary data content * |

## L_DRIVERS

Drivers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TCNO` | varchar |  | Turkish national ID number * |
| `NAME` | varchar |  | Name/description * |
| `SURNAME` | varchar |  | Last name * |
| `PLATENUM` | varchar |  | License plate * |
| `CHASSISNUM` | varchar |  | Trailer/chassis number * |

## L_GIBDOCTYPE

GIB (Revenue Administration) document types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBCODE` | varchar |  | GIB code * |
| `GIBDEF` | varchar |  | GIB description * |
| `SIMPLEMETHOD` | smallint |  | Valid for the simplified method (basit usul) * |
| `IDACCOUNT` | smallint |  | Valid for the business account ledger * |
| `SELFEMP` | smallint |  | Valid for self-employment * |
| `FCTYPE` | smallint |  | Slip type * |
| `SERIALREQUIRED` | smallint |  | Serial number is mandatory * |

## L_GIBLINETYPE

GIB (Revenue Administration) line types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBCODE` | varchar |  | GIB code * |
| `GIBDEF` | varchar |  | GIB description * |
| `FCTYPE` | smallint |  | Slip type * |

## L_GIBRECTYPE

GIB (Revenue Administration) record types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBCODE` | varchar |  | GIB code * |
| `GIBDEF` | varchar |  | GIB description * |
| `FCTYPE` | smallint |  | Slip type * |
| `SUBRECUSETYPE` | smallint |  | Record subtype usage * |
| `CONSTSUBRECTYPREF` | int |  | Fixed record subtype reference * |

## L_GIBSUBRECTYPE

GIB (Revenue Administration) record subtypes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBCODE` | varchar |  | GIB code * |
| `GIBDEF` | varchar |  | GIB description * |
| `FCTYPE` | smallint |  | Slip type * |
| `RECGIBCODE` | varchar |  | GIB code of the record type * |
| `GIBID` | varchar |  | GIB ID * |
| `GIBCLIENTID` | varchar |  | GIB client ID * |
| `GIBRECTYPREF` | int |  | GIB record type reference * |
| `GIBUPDATE` | smallint |  | GIB update information * |

## L_GIBDOCLINETYPEREL

Mapping of GIB document and line types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBBOOKTYPE` | smallint |  | GIB ledger type * |
| `GIBDOCTYPREF` | int |  | GIB document type reference * |
| `GIBLINETYPREF` | int |  | GIB line type reference * |

## L_GIBLINERECTYPEREL

Mapping of GIB line and record types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBDOCLINETYPREF` | int |  | GIB document/line type reference * |
| `GIBRECTYPREF` | int |  | GIB record type reference * |

## L_GIBLNSBRCTYPREL

Mapping of GIB line and record subtypes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBLINERECTYPRELREF` | int |  | GIB line/record type mapping reference * |
| `GIBSUBRECTYPREF` | int |  | GIB record subtype reference * |

## L_GIBFAREGTYPE

GIB (Revenue Administration) fixed asset types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBCODE` | varchar |  | GIB code * |
| `NOTIFNO` | varchar |  | Communiqué number * |
| `ITEMNO` | varchar |  | Article number * |
| `GIBDEF` | varchar |  | GIB description * |
| `RATE` | float |  | Rate * |
| `YEAR_` | smallint |  | Year * |

## L_GIBOTHERPARAMS

Other GIB (Revenue Administration) parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBCODE` | varchar |  | GIB code * |
| `GIBDEF` | varchar |  | GIB description * |
| `FCTYPE` | smallint |  | Slip type * |
| `RATE` | float |  | Rate * |

## L_GIBMMPARAM

GIB (Revenue Administration) integration keys *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `GIBMMAPIKEY` | varchar |  | GIB API key * |
| `GIBMMAPISECRET` | varchar |  | GIB API secret key * |
