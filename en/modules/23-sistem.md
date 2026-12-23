# System and Administration

[← Home](../README.md) · [Türkçe](../../moduller/23-sistem.md) · 56 tables

| Table | Description |
|---|---|
| [`L_CAPIFIRM`](#l_capifirm) | Companies |
| [`L_CAPIPERIOD`](#l_capiperiod) | Fiscal periods |
| [`L_CAPIDIV`](#l_capidiv) | Divisions |
| [`L_CAPIDEPT`](#l_capidept) | Departments ‡ |
| [`L_CAPIFACTORY`](#l_capifactory) | Factories ‡ |
| [`L_CAPIWHOUSE`](#l_capiwhouse) | Warehouses |
| [`L_CAPIUSER`](#l_capiuser) | Users |
| [`L_CAPIGROUP`](#l_capigroup) | User groups * |
| [`L_CAPIROLE`](#l_capirole) | User roles * |
| [`L_CAPIRIGHT`](#l_capiright) | User/group permissions * |
| [`L_FIRMPARAMS`](#l_firmparams) | Company parameters * |
| [`LG_XXX_XX_TRANSAC`](#lg_xxx_xx_transac) | Period approval information ‡ |
| [`L_GOUSERS`](#l_gousers) | Active users connected to the program ‡ |
| [`L_NET`](#l_net) | Network lock information ‡ |
| [`L_CAPIDRIGHT`](#l_capidright) | Data access permissions * |
| [`L_CAPIROLEOBJ`](#l_capiroleobj) | Objects linked to roles * |
| [`L_CAPIROLETASK`](#l_capiroletask) | Tasks linked to roles * |
| [`L_CAPITERMINAL`](#l_capiterminal) | Terminals * |
| [`L_CAPISITE`](#l_capisite) | Data center (site) and license information * |
| [`L_CAPIVERS`](#l_capivers) | Database versions * |
| [`L_CAPIDEF`](#l_capidef) | System definition records (internal use) ‡ |
| [`L_CAPIDMCONN`](#l_capidmconn) | Document management links * |
| [`L_CAPIWEBCONN`](#l_capiwebconn) | Web links * |
| [`L_WEBPAGE`](#l_webpage) | Web page settings * |
| [`LG_XXX_APPPARAM`](#lg_xxx_appparam) | User interface parameters * |
| [`LG_XXX_GENMODP`](#lg_xxx_genmodp) | General module parameters * |
| [`LG_NTLCK`](#lg_ntlck) | Record locks * |
| [`LG_NET_XXX`](#lg_net_xxx) | Network lock information by company * |
| [`L_LOG`](#l_log) | System logs * |
| [`L_USERSDEF`](#l_usersdef) | User defaults * |
| [`L_MESSAGES`](#l_messages) | User messages * |
| [`L_MESSAGEATT`](#l_messageatt) | Message attachments * |
| [`L_SMS`](#l_sms) | SMS tasks * |
| [`L_SMSUSER`](#l_smsuser) | SMS users * |
| [`LG_XXX_MBLINFOUSER`](#lg_xxx_mblinfouser) | Mobile notification users * |
| [`LG_XXX_MBLINFOGROUP`](#lg_xxx_mblinfogroup) | Mobile notification groups * |
| [`LG_XXX_MBLINFUSRGRPLN`](#lg_xxx_mblinfusrgrpln) | Links between mobile notification users and groups * |
| [`L_CAPIUNIT`](#l_capiunit) | Units (organization) * |
| [`L_CAPIDO`](#l_capido) | System documents * |
| [`L_CAPIDOC`](#l_capidoc) | System documents (additional) * |
| [`L_CAPIEXTINFO`](#l_capiextinfo) | External system user information of the company * |
| [`L_CAPIPROG`](#l_capiprog) | Installed programs * |
| [`L_CAPISIGN`](#l_capisign) | System signature and version information * |
| [`L_CAPIUPDATE`](#l_capiupdate) | Update time * |
| [`L_CDBTMP`](#l_cdbtmp) | Temporary system records (internal use) ‡ |
| [`L_USERWINPREF`](#l_userwinpref) | User window preferences * |
| [`L_USERCOM`](#l_usercom) | Communication requests between users * |
| [`L_USERBLOBTABLE`](#l_userblobtable) | Binary data of the user * |
| [`L_BRWSSTAT`](#l_brwsstat) | List screen states * |
| [`L_STATUSINFO`](#l_statusinfo) | Status information * |
| [`L_ADLOGS`](#l_adlogs) | Active Directory logs * |
| [`L_LNGEXCLS`](#l_lngexcls) | Language equivalent records * |
| [`L_ORGDEFS`](#l_orgdefs) | Organization chart definitions * |
| [`L_ORGDOC`](#l_orgdoc) | Organization documents * |
| [`L_POSDEFS`](#l_posdefs) | Organization chart positions * |
| [`LG_XXX_LNOPASGN`](#lg_xxx_lnopasgn) | Mapping of BOM lines and operations ‡ |

## L_CAPIFIRM

Companies

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NR` | smallint |  | Number † |
| `NAME` | varchar |  | Name/description |
| `TITLE` | varchar |  | Title |
| `STREET` | varchar |  | Avenue * |
| `ROAD` | varchar |  | Street * |
| `DOORNR` | varchar |  | Building number * |
| `DISTRICT` | varchar |  | Neighborhood name * |
| `CITY` | varchar |  | City * |
| `COUNTRY` | varchar |  | Country * |
| `ZIPCODE` | varchar |  | Postal code * |
| `PHONE1` | varchar |  | Phone 1 * |
| `PHONE2` | varchar |  | Phone 2 * |
| `FAX` | varchar |  | Fax * |
| `TAXOFF` | varchar |  | Tax office * |
| `TAXNR` | varchar |  | Tax number * |
| `SECURNR` | varchar |  | Social security number * |
| `DIRECT` | varchar |  | Folder path * |
| `CPANAME` | varchar |  | Accountant's name * |
| `CPASTREET` | varchar |  | Accountant's avenue * |
| `CPAROAD` | varchar |  | Accountant's street * |
| `CPADOORNR` | varchar |  | Accountant's building number * |
| `CPADISTRICT` | varchar |  | Accountant's neighborhood * |
| `CPACITY` | varchar |  | Accountant's city * |
| `CPAPHONE` | varchar |  | Accountant's phone * |
| `CPATAXOFF` | varchar |  | Accountant's tax office * |
| `CPATAXNR` | varchar |  | Accountant's tax number * |
| `CPACHAMBNR` | varchar |  | Accountant's chamber registration number * |
| `BEGMON` | smallint |  | Start month * |
| `BEGDAY` | smallint |  | Start day * |
| `USEREXT` | int |  | Additional user information * |
| `PERNR` | smallint |  | Period number * |
| `COUNTOFLEG` | smallint |  | Number of legal records * |
| `CTABLE` | varchar |  | Statement name * |
| `WORKDAYFLGS1 … WORKDAYFLGS7` | smallint |  | Working day flag * (7 fields) * |
| `LOCALCTYP` | smallint |  | Local currency ‡ |
| `FIRMREPCURR` | smallint |  | Company reporting currency * |
| `SEPEXCHTABLE` | smallint |  | Use a separate exchange rate table * |
| `VATROUNDMTD` | smallint |  | VAT rounding method * |
| `FIRMEUVATNUMBER` | varchar |  | EU VAT number * |
| `MAJVERSNR` | smallint |  | Major version number * |
| `MINVERSNR` | smallint |  | Minor version number * |
| `RELVERSNR` | smallint |  | Release version number * |
| `ORGCHART` | int |  | Organization chart reference * |
| `LOCALCALDR` | smallint |  | Local calendar * |
| `FIRMLANG` | smallint |  | Company language * |
| `TAXOFFCODE` | varchar |  | Tax office code * |
| `CNTRYCODE` | varchar |  | Country code * |
| `LONGPERIODS` | smallint |  | Use long periods * |
| `LOGOID` | varchar |  | Logo ID * |
| `EMAILADDR` | varchar |  | E-mail address * |
| `WEBADDR` | varchar |  | Website address * |
| `MODDATE` | datetime |  | Modification date * |
| `MODTIME` | int |  | Modification hour * |
| `TRADEREGISNO` | varchar |  | Trade registry number * |
| `EMPLOYERNAME` | varchar |  | Employer's first name * |
| `EMPLOYERSURNAME` | varchar |  | Employer's last name * |
| `EMPLOYERIDTCNO` | varchar |  | Employer's Turkish national ID no. * |
| `EMPLOYEREMAIL` | varchar |  | Employer's e-mail * |
| `FIRMYTLSTATUS` | smallint |  | Company YTL (New Turkish Lira) conversion status * |
| `YTLSOURCEFIRM` | smallint |  | YTL (New Turkish Lira) conversion source company * |
| `ZUSATZNO` | varchar |  | Additional tax number (Germany) * |
| `TAXOFFSTATECD` | varchar |  | Tax office state/province code * |
| `TAXOFFSTATENM` | varchar |  | Tax office state/province name * |
| `STATECODE` | varchar |  | State code * |
| `STATENAME` | varchar |  | State name * |
| `CPAOCCUPATION` | varchar |  | Accountant's profession * |
| `CPAEXTENSION` | varchar |  | Accountant's extension number * |
| `CPAEMAIL` | varchar |  | Accountant's e-mail * |
| `CPASURNAME` | varchar |  | Accountant's last name * |
| `CPAIDTCNO` | varchar |  | Accountant's Turkish national ID no. * |
| `ACCOFFICECODE` | varchar |  | Accounting unit code * |
| `ADVANCEDPRODUCT` | smallint |  | Advanced product * |
| `BAGKURNR` | varchar |  | "Bağ-Kur" (social security for the self-employed) number * |
| `USERNAME` | varchar |  | User name * |
| `DBNAME` | varchar |  | Database name * |
| `PASSWORD` | varchar |  | Password * |
| `ACTAREA` | smallint |  | Line of business * |
| `SECTOR` | smallint |  | Sector * |
| `SRCCRITERIA` | varchar |  | Search criterion * |
| `CONSCODEREF` | int |  | Consulate code reference * |
| `TCELLAPPID` | varchar |  | Turkcell application ID * |
| `TCELLAPPPW` | varchar |  | Turkcell application password * |
| `DNCNSTLEN` | smallint |  | Fixed document number length * |
| `USESERVERDATE` | smallint |  | Use the server date * |
| `USECHANGELOG` | smallint |  | Use the change log * |
| `MOBUSERNAME` | varchar |  | Mobile user name * |
| `MOBPASSWORD` | varchar |  | Mobile password * |
| `MOBFIRMALIAS` | varchar |  | Mobile company short name * |
| `ACCEPTEINV` | smallint |  | Registered e-invoice (e-Fatura) user * |
| `EINVOICEID` | varchar |  | e-invoice (e-Fatura) serial code * |
| `PROFILEID` | varchar |  | e-Document scenario (profile) * |
| `USECOMMONPARAM` | smallint |  | Use shared parameters * |
| `PASSIVE` | smallint |  | Not in use * |
| `USERCODE` | varchar |  | User code * |
| `PAROLE` | varchar |  | Password * |
| `PASSWORDTAXDECL` | varchar |  | Tax return password * |
| `FIRMEMAILADDR` | varchar |  | Company e-mail address * |
| `FIRMTYPE` | smallint |  | Company type * |
| `NACECODE` | varchar |  | NACE code * |
| `CPACOUNTRY` | varchar |  | Accountant's country * |
| `CPAZIPCODE` | varchar |  | Accountant's postal code * |
| `CPAFAXNR` | varchar |  | Accountant's fax * |
| `CPACNTRYCODE` | varchar |  | Accountant's country code * |
| `USEEBOOK` | smallint |  | Uses e-ledger (e-Defter) * |
| `CONTRACTDESC` | varchar |  | Contract description * |
| `CONTRACTTYPE` | varchar |  | Contract type * |
| `CONTRACTDATE` | datetime |  | Contract date * |
| `CONTRACTNUMBER` | varchar |  | Contract number * |
| `HASHVERS` | varchar |  | Hash version * |
| `TIMESTAMPUSER` | varchar |  | Time stamp user * |
| `TIMESTAMPPASS` | varchar |  | Time stamp password * |
| `TIMESTAMPSERVER` | varchar |  | Time stamp server * |
| `USEPROXY` | smallint |  | Use a proxy * |
| `PTIMESTAMPUSER` | varchar |  | Proxy user * |
| `PTIMESTAMPPASS` | varchar |  | Proxy password * |
| `PTIMESTAMPHOST` | varchar |  | Proxy server * |
| `PTIMESTAMPPORT` | int |  | Proxy port * |
| `TIMESTAMPPORT` | int |  | Time stamp port * |
| `TIMESTAMPAPPPTH` | varchar |  | Time stamp application path * |
| `JGSERVERURL` | varchar |  | J-Guar server address * |
| `JGUSERNAME` | varchar |  | J-Guar user name * |
| `JGPASSWORD` | varchar |  | J-Guar password * |
| `JGCOMPANYNR` | int |  | J-Guar company number * |
| `JGPERIODNR` | int |  | J-Guar period number * |
| `JGHRFIRMCODE` | varchar |  | J-Guar human resources company code * |
| `DEDUCTLIMIT` | float |  | VAT withholding limit * |
| `POSTLABELCODE` | varchar |  | Mailbox label (PK, the receiver's e-invoice alias) * |
| `SENDERLABELCODE` | varchar |  | Sender unit label (GB, the sender's e-invoice alias) * |
| `EINVCONTTYPE` | smallint |  | e-invoice (e-Fatura) contract type * |
| `EBOOKCONTTYPE` | smallint |  | e-ledger (e-Defter) contract type * |
| `MERSISNO` | varchar |  | MERSIS (central trade registry system) number * |
| `OFFICALTITLE` | varchar |  | Official title * |
| `USEEARCHIVE` | smallint |  | Uses e-archive invoice ("e-Arşiv") * |
| `INTSALESADDR` | varchar |  | Online sales address * |
| `FAXUSERNAME` | varchar |  | Fax user name * |
| `FAXUSERKEY` | varchar |  | Fax user key * |
| `FAXEMAILADDR` | varchar |  | Fax e-mail address * |
| `EBOOKSTARTDATE` | datetime |  | e-ledger (e-Defter) start date * |
| `EBOOKCURRTYPE` | smallint |  | e-ledger (e-Defter) currency type * |
| `EARCENTSEND` | smallint |  | Send e-archive invoice ("e-Arşiv") through an integrator * |
| `EARCENTUSER` | varchar |  | e-archive invoice ("e-Arşiv") integrator user * |
| `EARCENTPASS` | varchar |  | e-archive invoice ("e-Arşiv") integrator password * |
| `EARCENTDEFADDR` | varchar |  | e-archive invoice ("e-Arşiv") integrator address * |
| `CPATITLE` | smallint |  | Accountant's title * |
| `ISEBOOKKEPTBYFIRM` | smallint |  | e-ledger (e-Defter) is kept by the company * |
| `ISYMMCONTRACTMADE` | smallint |  | Contract signed with a sworn-in CPA (YMM) * |
| `YMMNAME` | varchar |  | Sworn-in CPA (YMM) first name * |
| `YMMSURNAME` | varchar |  | Sworn-in CPA (YMM) last name * |
| `YMMCONTDESC` | varchar |  | Sworn-in CPA (YMM) contract description * |
| `YMMCONTTYPE` | varchar |  | Sworn-in CPA (YMM) contract type * |
| `YMMCONTDATE` | datetime |  | Sworn-in CPA (YMM) contract date * |
| `YMMCONTNUMBER` | varchar |  | Sworn-in CPA (YMM) contract number * |
| `LASTCONTROLNO` | int |  | Last control number * |
| `LASTJOURNALNO` | int |  | Last journal number * |
| `LASTGLOBLINENO` | int |  | Last consecutive line number * |
| `BACKUPEBOOKS` | smallint |  | Back up e-ledger (e-Defter) files * |
| `EINVCUSTOM` | smallint |  | Customs e-invoice (e-Fatura) usage * |
| `YMMPHONE` | varchar |  | Sworn-in CPA (YMM) phone * |
| `YMMFAXNR` | varchar |  | Sworn-in CPA (YMM) fax * |
| `YMMEMAIL` | varchar |  | Sworn-in CPA (YMM) e-mail * |
| `EINVOICETYPSGK` | smallint |  | e-invoice (e-Fatura) type (SGK, Social Security Institution) * |
| `TAXPAYERCODE` | varchar |  | Taxpayer code * |
| `TAXPAYERNAME` | varchar |  | Taxpayer name * |
| `YMMCHAMBNR` | varchar |  | Sworn-in CPA (YMM) chamber registration number * |
| `YMMTCNO` | varchar |  | Sworn-in CPA (YMM) Turkish national ID no. * |
| `YMMTAXNR` | varchar |  | Sworn-in CPA (YMM) tax number * |
| `USEEDESPATCH` | smallint |  | Uses e-delivery note ("e-İrsaliye") * |
| `POSTLABELCODEDESP` | varchar |  | e-delivery note ("e-İrsaliye") mailbox label * |
| `SENDERLABELCODEDESP` | varchar |  | e-delivery note ("e-İrsaliye") sender unit label * |
| `SHAALGORITHM` | smallint |  | SHA algorithm * |
| `USEEPRODUCERREC` | smallint |  | Uses e-farmer receipt (e-Müstahsil makbuzu) * |
| `USEETRADESMANINV` | smallint |  | Uses e-tradesman/self-employment document * |
| `CPAUSERNAME` | varchar |  | Accountant's user name * |
| `CPAKDSPASSWORD` | varchar |  | Accountant's KDS password * |
| `GETCPAFROMDIV` | smallint |  | Take the accountant from the division * |
| `LIQUIDATIONTYP` | smallint |  | Liquidation type * |
| `LIQUIDATINGDATE` | datetime |  | Liquidation date * |
| `LIQUIDATEDFIRM` | smallint |  | Company in liquidation * |
| `USEPAPERINV` | smallint |  | Uses paper invoices * |
| `CPATCKN` | smallint |  | Accountant's Turkish national ID no. * |
| `SHPAGNCOD` | varchar |  | Carrier code * |
| `USERCODE2` | varchar |  | User code 2 * |
| `PAROLE2` | varchar |  | Password 2 * |
| `PASSWORDTAXDECL2` | varchar |  | Tax return password 2 * |
| `EMUTENTSEND` | smallint |  | Send e-reconciliation (e-Mutabakat) through an integrator * |
| `EMUTENTUSER` | varchar |  | e-reconciliation (e-Mutabakat) integrator user * |
| `EMUTENTPASS` | varchar |  | e-reconciliation (e-Mutabakat) integrator password * |
| `EMUTENTDEFADDR` | varchar |  | e-reconciliation (e-Mutabakat) integrator address * |
| `GETWHREXCHCUR` | smallint |  | Exchange rate source * |
| `EXCHCURRTYPE` | smallint |  | Exchange rate type to retrieve * |
| `ISCCCLIENT` | smallint |  | Call center/cloud customer * |
| `WEBNAVISVCURL` | varchar |  | Web Navigator service address * |
| `ETURMOBTOKEN` | varchar |  | e-TÜRMOB access token * |
| `MMGIBBOOKINTEG` | smallint |  | Accountant's GIB ledger integration * |
| `MMGIBBOOKTYPE` | smallint |  | Accountant's GIB ledger type * |
| `MMGIBCLIENTID` | varchar |  | Accountant's GIB client ID * |
| `PAYERUSERNAME` | varchar |  | Payer system user name * |
| `MMGIBWORKTYPE` | smallint |  | Accountant's GIB working method * |
| `PAYERWHNR` | smallint |  | Payer warehouse number * |
| `PAYERPASSWORD` | varchar |  | Payer system password * |
| `UETDSUSERNAME` | varchar |  | U-ETDS (Turkish electronic transport monitoring system) user name * |
| `UETDSUSER` | smallint |  | U-ETDS (Turkish electronic transport monitoring system) usage * |
| `UETDSDEFADDR` | varchar |  | U-ETDS (Turkish electronic transport monitoring system) address * |
| `UETDSPASS` | varchar |  | U-ETDS (Turkish electronic transport monitoring system) password * |
| `FLOWADDR` | varchar |  | Flow address * |
| `ESVCENTAPIKEY` | varchar |  | e-Service integrator API key * |
| `EMAILSERVERPORT` | int |  | E-mail server port * |
| `EMAILPASS` | varchar |  | E-mail password * |
| `EMAILUSERNAME` | varchar |  | E-mail user name * |
| `USEFIRMEMAIL` | smallint |  | Use the company e-mail * |
| `SSLTYPE` | smallint |  | SSL type * |
| `USETLS` | smallint |  | Use TLS * |
| `CARGOPASSWORD` | varchar |  | Cargo password * |
| `CARGOUSERNAME` | varchar |  | Cargo user name * |
| `USEOFFICIALFIRMTITLE` | smallint |  | Use the official company title * |
| `EMAILADDRSMTP` | varchar |  | SMTP e-mail address * |
| `EMAILSERVERADDR` | varchar |  | E-mail server address * |
| `ORDCOMMITMENT` | smallint |  | Use order commitments * |
| `B2BUSERNAME2` | varchar |  | B2B user name * |
| `B2BPASSWORD1` | varchar |  | B2B password * |
| `B2BPASSWORD2` | varchar |  | B2B password * |
| `B2BADDRESS1` | varchar |  | B2B address * |
| `B2BADDRESS2` | varchar |  | B2B address * |
| `B2BUSERNAME1` | varchar |  | B2B user name * |

System fields: `SITEID`

## L_CAPIPERIOD

Fiscal periods

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `NR` | smallint |  | Number † |
| `FIRMNR` | smallint |  | Company number |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date ‡ |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) ‡ |
| `KEY1` | smallint |  | Key 1 * |
| `KEY2` | smallint |  | Key 2 * |
| `KEY3` | smallint |  | Key 3 * |
| `KEY4` | smallint |  | Key 4 * |
| `PERLOCALCTYPE` | smallint |  | Period local currency * |
| `PERREPCURR` | smallint |  | Period reporting currency * |

## L_CAPIDIV

Divisions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FIRMNR` | smallint |  | Company number |
| `NR` | smallint |  | Number † |
| `NAME` | varchar |  | Name/description |
| `STREET` | varchar |  | Avenue * |
| `ROAD` | varchar |  | Street * |
| `DOORNR` | varchar |  | Building number * |
| `DISTRICT` | varchar |  | Neighborhood name * |
| `CITY` | varchar |  | City * |
| `COUNTRY` | varchar |  | Country * |
| `ZIPCODE` | varchar |  | Postal code * |
| `PHONE` | varchar |  | Phone * |
| `FAX` | varchar |  | Fax * |
| `TAXOFF` | varchar |  | Tax office * |
| `TAXNR` | varchar |  | Tax number * |
| `SECURNR` | varchar |  | Social security number * |
| `USEREXT` | int |  | Additional user information * |
| `TAXOFFCODE` | varchar |  | Tax office code * |
| `CNTRYCODE` | varchar |  | Country code * |
| `MODDATE` | datetime |  | Modification date * |
| `MODTIME` | int |  | Modification hour * |
| `ISKURNR` | varchar |  | ISKUR (employment agency) number * |
| `FOUNDDATE` | datetime |  | Date founded * |
| `ISKURDEPT` | varchar |  | ISKUR (employment agency) branch * |
| `INDSECTOR` | varchar |  | Branch of industry * |
| `LOGOID` | varchar |  | Logo ID * |
| `SGKUSERNAME` | varchar |  | SGK (Social Security Institution) user name * |
| `SGKUSERCODE` | varchar |  | SGK (Social Security Institution) user code * |
| `SGKSYSPASS` | varchar |  | SGK (Social Security Institution) system password * |
| `DIVPASSWORD` | varchar |  | Division password * |
| `ISKURTCKNO` | varchar |  | ISKUR (employment agency) user's Turkish national ID no. * |
| `ISKURPASS` | varchar |  | ISKUR (employment agency) password * |
| `CSGBWORKCODE` | varchar |  | ÇSGB (Ministry of Labor and Social Security) industry code * |
| `CSGBFILENO` | varchar |  | ÇSGB (Ministry of Labor and Social Security) file number * |
| `PASSIVE` | smallint |  | Not in use * |
| `USEEINV` | smallint |  | Uses e-invoice (e-Fatura) * |
| `POSTLABELCODE` | varchar |  | Mailbox label (PK, the receiver's e-invoice alias) * |
| `SENDERLABELCODE` | varchar |  | Sender unit label (GB, the sender's e-invoice alias) * |
| `WEBADD` | varchar |  | Website address * |
| `EMAILADDR` | varchar |  | E-mail address * |
| `FIRMTYPE` | smallint |  | Company type * |
| `NACECODE` | varchar |  | NACE code * |
| `USEEBOOK` | smallint |  | Uses e-ledger (e-Defter) * |
| `TRADEREGISNO` | varchar |  | Trade registry number * |
| `MERSISNO` | varchar |  | MERSIS (central trade registry system) number * |
| `TITLE` | varchar |  | Title * |
| `EBOOKFILENO` | smallint |  | e-ledger (e-Defter) file number * |
| `USEEARCHIVE` | smallint |  | Uses e-archive invoice ("e-Arşiv") * |
| `INTSALESADDR` | varchar |  | Online sales address * |
| `EBOOKSTARTDATE` | datetime |  | e-ledger (e-Defter) start date * |
| `EBOOKDIVNAME` | varchar |  | e-ledger (e-Defter) branch name * |
| `EBOOKFIRMNAME` | varchar |  | e-ledger (e-Defter) company name * |
| `EBOOKFIRMTITLE` | varchar |  | e-ledger (e-Defter) company title * |
| `EBOOKCURRTYPE` | smallint |  | e-ledger (e-Defter) currency type * |
| `EARCENTSEND` | smallint |  | Send e-archive invoice ("e-Arşiv") through an integrator * |
| `EARCENTUSER` | varchar |  | e-archive invoice ("e-Arşiv") integrator user * |
| `EARCENTPASS` | varchar |  | e-archive invoice ("e-Arşiv") integrator password * |
| `EARCENTDEFADDR` | varchar |  | e-archive invoice ("e-Arşiv") integrator address * |
| `LASTCONTROLNO` | int |  | Last control number * |
| `LASTJOURNALNO` | int |  | Last journal number * |
| `LASTGLOBLINENO` | int |  | Last consecutive line number * |
| `BACKUPEBOOKS` | smallint |  | Back up e-ledger (e-Defter) files * |
| `EINVCUSTOM` | smallint |  | Customs e-invoice (e-Fatura) usage * |
| `EINVOICETYPSGK` | smallint |  | e-invoice (e-Fatura) type (SGK, Social Security Institution) * |
| `TAXPAYERCODE` | varchar |  | Taxpayer code * |
| `TAXPAYERNAME` | varchar |  | Taxpayer name * |
| `CPATITLE` | smallint |  | Accountant's title * |
| `CPAIDTCNO` | varchar |  | Accountant's Turkish national ID no. * |
| `CPANAME` | varchar |  | Accountant's name * |
| `CPASURNAME` | varchar |  | Accountant's last name * |
| `CPASTREET` | varchar |  | Accountant's avenue * |
| `CPAROAD` | varchar |  | Accountant's street * |
| `CPADOORNR` | varchar |  | Accountant's building number * |
| `CPADISTRICT` | varchar |  | Accountant's neighborhood * |
| `CPACITY` | varchar |  | Accountant's city * |
| `CPAPHONE` | varchar |  | Accountant's phone * |
| `CPATAXOFF` | varchar |  | Accountant's tax office * |
| `CPATAXNR` | varchar |  | Accountant's tax number * |
| `CPACHAMBNR` | varchar |  | Accountant's chamber registration number * |
| `CPAEMAIL` | varchar |  | Accountant's e-mail * |
| `CPAUSERCODE` | varchar |  | Accountant's user code * |
| `CPAPAROLE` | varchar |  | Accountant's password * |
| `CPAPASSWORDTAXDECL` | varchar |  | Accountant's tax return password * |
| `CPACNTRYCODE` | varchar |  | Accountant's country code * |
| `CPACOUNTRY` | varchar |  | Accountant's country * |
| `CPAZIPCODE` | varchar |  | Accountant's postal code * |
| `CPAFAXNR` | varchar |  | Accountant's fax * |
| `CPACONTRACTDESC` | varchar |  | Accountant's contract description * |
| `CPACONTRACTTYPE` | varchar |  | Accountant's contract type * |
| `CPACONTRACTDATE` | datetime |  | Accountant's contract date * |
| `CPACONTRACTNUMBER` | varchar |  | Accountant's contract number * |
| `CPAISEBOOKKEPTBYFIRM` | smallint |  | e-ledger (e-Defter) is kept by the company (accountant) * |
| `CPAISYMMCONTRACTMADE` | smallint |  | Contract signed with a sworn-in CPA (YMM) (accountant) * |
| `CPAYMMNAME` | varchar |  | Sworn-in CPA (YMM) first name * |
| `CPAYMMCONTDESC` | varchar |  | Sworn-in CPA (YMM) contract description * |
| `CPAYMMCONTTYPE` | varchar |  | Sworn-in CPA (YMM) contract type * |
| `CPAYMMPHONE` | varchar |  | Sworn-in CPA (YMM) phone * |
| `CPAYMMEMAIL` | varchar |  | Sworn-in CPA (YMM) e-mail * |
| `CPAYMMSURNAME` | varchar |  | Sworn-in CPA (YMM) last name * |
| `CPAYMMCONTDATE` | datetime |  | Sworn-in CPA (YMM) contract date * |
| `CPAYMMCONTNUMBER` | varchar |  | Sworn-in CPA (YMM) contract number * |
| `CPAYMMFAXNR` | varchar |  | Sworn-in CPA (YMM) fax * |
| `USEEDESPATCH` | smallint |  | Uses e-delivery note ("e-İrsaliye") * |
| `POSTLABELCODEDESP` | varchar |  | e-delivery note ("e-İrsaliye") mailbox label * |
| `SENDERLABELCODEDESP` | varchar |  | e-delivery note ("e-İrsaliye") sender unit label * |
| `USEEPRODUCERREC` | smallint |  | Uses e-farmer receipt (e-Müstahsil makbuzu) * |
| `USEETRADESMANINV` | smallint |  | Uses e-tradesman/self-employment document * |
| `EARCHIVETYPE` | smallint |  | e-archive invoice ("e-Arşiv") type * |
| `USEPAPERINV` | smallint |  | Uses paper invoices * |
| `TRADEREGCODE` | smallint |  | Trade registry code * |
| `LOCATIONTYPE` | smallint |  | Settlement type * |
| `LOCBRANCHCODE` | varchar |  | Local branch code * |
| `LOCBRANCHADDRESSNR` | varchar |  | Local branch address number * |
| `PROPERTYSTATUS` | smallint |  | Ownership status * |
| `ISCCCLIENT` | smallint |  | Call center/cloud customer * |
| `EBOOKFIRMOFFTITLE` | varchar |  | e-ledger (e-Defter) official company title * |
| `USEOFFICIALFIRMTITLE` | smallint |  | Use the official company title * |
| `EMPLOYERIDTCNO` | varchar |  | Employer's Turkish national ID no. * |
| `EMPLOYEREMAIL` | varchar |  | Employer's e-mail * |
| `EMPLOYERNAME` | varchar |  | Employer's first name * |
| `EMPLOYERSURNAME` | varchar |  | Employer's last name * |

System fields: `SITEID`

## L_CAPIDEPT

Departments ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FIRMNR` | smallint |  | Company number ‡ |
| `NR` | smallint |  | Number ‡ |
| `NAME` | varchar |  | Name/description ‡ |
| `USEREXT` | int |  | Additional user information * |
| `MODDATE` | datetime |  | Modification date * |
| `MODTIME` | int |  | Modification hour * |
| `PASSIVE` | smallint |  | Not in use * |
| `NETFLAG` | varchar |  | Network flag * |

## L_CAPIFACTORY

Factories ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FIRMNR` | smallint |  | Company number * |
| `NR` | smallint |  | Number * |
| `NAME` | varchar |  | Name/description * |
| `DIVISNR` | smallint |  | Division number * |
| `USEREXT` | int |  | Additional user information * |
| `MODDATE` | datetime |  | Modification date * |
| `MODTIME` | int |  | Modification hour * |

System fields: `SITEID`

## L_CAPIWHOUSE

Warehouses

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FIRMNR` | smallint |  | Company number |
| `NR` | smallint |  | Number † |
| `NAME` | varchar |  | Name/description |
| `DIVISNR` | smallint |  | Division number † |
| `FACTNR` | smallint |  | Factory number * |
| `COSTGRP` | smallint |  | Cost group ‡ |
| `USEREXT` | int |  | Additional user information * |
| `MODDATE` | datetime |  | Modification date * |
| `MODTIME` | int |  | Modification hour * |
| `VIRTUALINVEN` | smallint |  | Virtual warehouse * |
| `LONGITUDE` | varchar |  | Longitude * |
| `LATITUTE` | varchar |  | Latitude * |
| `ADDR1` | varchar |  | Address line 1 * |
| `ADDR2` | varchar |  | Address line 2 * |
| `TOWNCODE` | varchar |  | District code * |
| `TOWN` | varchar |  | District name * |
| `DISTRICTCODE` | varchar |  | Neighborhood code * |
| `DISTRICT` | varchar |  | Neighborhood name * |
| `CITYCODE` | varchar |  | City code * |
| `CITY` | varchar |  | City * |
| `COUNTRYCODE` | varchar |  | Country code * |
| `COUNTRY` | varchar |  | Country * |
| `TELCODES1` | varchar |  | Phone area code 1 * |
| `TELCODES2` | varchar |  | Phone area code 2 * |
| `TELNRS1` | varchar |  | Phone number 1 * |
| `TELNRS2` | varchar |  | Phone number 2 * |
| `TELEXTNUMS1` | varchar |  | Internal phone 1 * |
| `TELEXTNUMS2` | varchar |  | Internal phone 2 * |
| `EMAILADDR` | varchar |  | E-mail address * |
| `SHPAGNCOD` | varchar |  | Carrier code * |
| `AREACODE` | smallint |  | Area code * |
| `POSTCODE` | varchar |  | Postal code * |

System fields: `SITEID`

## L_CAPIUSER

Users

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NR` | smallint |  | Number † |
| `NAME` | varchar |  | Name/description |
| `KEY_` | varchar |  | Key * |
| `GROUPS1 … GROUPS100` | smallint |  | User groups the user belongs to * (100 fields) * |
| `FIRMNR` | smallint |  | Company number * |
| `LANG` | smallint |  | Language * |
| `OPTIONS` | smallint |  | Options * |
| `BLOCKED` | smallint |  | Blocked status * |
| `LOGFLAG` | smallint |  | Logging flag * |
| `INTFRES` | varchar |  | Interface source * |
| `EMAILA` | varchar |  | E-mail address * |
| `DEFROLE` | smallint |  | Default role * |
| `ROLES1 … ROLES5` | smallint |  | Role * (5 fields) * |
| `USEREXT` | int |  | Additional user information * |
| `UNIFLOG` | smallint |  | Single session flag * |
| `DMCONN` | smallint |  | Document management link * |
| `WEBCONN` | smallint |  | Web link * |
| `EXTROLES1 … EXTROLES5` | smallint |  | Additional role * (5 fields) * |
| `SELLER` | smallint |  | Salesperson user * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `DIVNR` | smallint |  | Division number * |
| `DEPTNR` | smallint |  | Department number * |
| `WHNR` | smallint |  | Warehouse number * |
| `KEYCDATE` | datetime |  | Password change date * |
| `DISABLED` | smallint |  | Disabled * |
| `PRCLIMITGRP` | smallint |  | Price limit group * |
| `BUDGETADMIN` | smallint |  | Budget manager * |
| `PREVKEY1` | varchar |  | Previous key 1 * |
| `PREVKEY2` | varchar |  | Previous key 2 * |
| `FOCUSADMIN` | smallint |  | Focus administrator * |
| `BLOCKEDTHEME` | smallint |  | Theme change blocked * |
| `FACTNR` | smallint |  | Factory number * |
| `ACTIVEDIRECTORYUSER` | smallint |  | Active Directory user * |
| `ADUSERCANNOTMODIFY` | smallint |  | Active Directory user cannot be changed * |
| `SINGLESIGNON` | smallint |  | Single sign-on * |
| `WORKSPACE` | smallint |  | Workspace * |
| `LOCALCALDR` | smallint |  | Local calendar * |
| `FORCERELOGIN` | smallint |  | Force re-login * |
| `FAILEDLOGINS` | smallint |  | Number of failed logins * |
| `PHONENO` | varchar |  | Phone number * |
| `LOGINBLCKCNT` | smallint |  | Number of login blocks * |
| `USERNAME` | varchar |  | User name * |
| `USERSURNAME` | varchar |  | User's last name * |
| `MOBILSECURITYCODE` | varchar |  | Mobile security code * |
| `FORCERELOGINMSG` | varchar |  | Forced re-login message * |
| `DONTSHOWLOGOBIPAGE` | smallint |  | Do not show the Logo BI page * |
| `ONLYOBJECT` | smallint |  | Object permission only * |
| `OBJECTFULLRIGHT` | smallint |  | Full permission on the object * |
| `FAXUSERNAME` | varchar |  | Fax user name * |
| `FAXUSERKEY` | varchar |  | Fax user key * |
| `FAXUSEREMAIL` | varchar |  | Fax user's e-mail * |
| `KEY_MD5` | varchar |  | Key hash (MD5) * |
| `ACCESSTYPE` | smallint |  | Access type * |
| `USERTYPE` | smallint |  | User type * |
| `KVKKUSER` | smallint |  | KVKK (Turkish personal data protection law) user * |
| `USRPROJECTCODE` | varchar |  | User project code * |
| `SELLERADMIN` | smallint |  | Sales manager * |
| `IDMTRANSFERRED` | smallint |  | Transferred to IDM * |
| `USEIDMUSER` | smallint |  | Use the IDM user * |
| `IDMLOGINNAME` | varchar |  | IDM user name * |
| `PAYROLLUSERNAME` | varchar |  | Payroll user name * |
| `PAYROLLUSERKEY` | varchar |  | Payroll user key * |
| `IDMUSERID` | varchar |  | IDM user ID * |
| `FLOWUSERNAME` | varchar |  | Flow user name * |
| `LIMITADMIN` | smallint |  | Limit manager * |
| `B2BUSERNAME` | varchar |  | B2B user name * |

## L_CAPIGROUP

User groups *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NR` | smallint |  | Number * |
| `NAME` | varchar |  | Name/description * |
| `SUPERFLG` | smallint |  | Administrator group * |

## L_CAPIROLE

User roles *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NR` | smallint |  | Number * |
| `NAME` | varchar |  | Name/description * |
| `CUSTTABLE` | varchar |  | Special permission table * |

## L_CAPIRIGHT

User/group permissions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TYP` | smallint |  | Type * |
| `OWNER` | smallint |  | Owner * |
| `ID` | smallint |  | Identifier * |
| `ITEM` | smallint |  | Item * |
| `RIGHTS` | image |  | Permissions * |

## L_FIRMPARAMS

Company parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FIRMNR` | smallint |  | Company number * |
| `MODULENR` | smallint |  | Module number * |
| `GROUPNR` | smallint |  | Group number * |
| `CODE` | varchar |  | Code * |
| `VALUE` | varchar |  | Value * |

## LG_XXX_XX_TRANSAC

Period approval information ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `APPRDATES1 … APPRDATES20` | int |  | Approval date (20 fields) * |
| `LASTJNDATE` | datetime |  | Last journal date * |
| `LASTJNUMBER` | int |  | Last journal no. * |
| `PERIODNR` | smallint |  | Period number * |
| `PERIODBEGDATE` | datetime |  | Period start day * |
| `PERIODENDDATE` | datetime |  | Period closing date * |

## L_GOUSERS

Active users connected to the program ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `USRNR` | smallint |  | User no. * |
| `TERMNR` | smallint |  | Terminal no. * |
| `LLOGINDATE` | datetime |  | Program login date * |
| `LLOGINTIME` | int |  | Program login time * |
| `LLOGOUTDATE` | datetime |  | Program logout date * |
| `LLOGOUTTIME` | int |  | Program logout time * |
| `ABNTERMS` | int |  | Internal use * |
| `TDEFERRORS` | int |  | Internal use * |

## L_NET

Network lock information ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LOCKSTR` | varchar |  | Lock description * |
| `COUNTER` | int |  | Counter * |

## L_CAPIDRIGHT

Data access permissions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TYP` | smallint |  | Type * |
| `OWNER` | smallint |  | Owner * |
| `ID` | smallint |  | Identifier * |
| `ITEM` | smallint |  | Item * |
| `ACSKEY` | varchar |  | Access key * |

## L_CAPIROLEOBJ

Objects linked to roles *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ROLENR` | smallint |  | Role number * |
| `OBJTYP` | smallint |  | Object type * |
| `APPID` | smallint |  | Application ID * |
| `MDLID` | smallint |  | Module ID * |
| `OBJID` | int |  | Object ID * |

## L_CAPIROLETASK

Tasks linked to roles *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `ROLENR` | smallint |  | Role number * |
| `TASKID` | int |  | Task ID * |

## L_CAPITERMINAL

Terminals *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NR` | smallint |  | Number * |
| `CODE` | varchar |  | Code * |
| `TATTRIB` | int |  | Terminal attribute * |
| `USERNR` | smallint |  | User number * |
| `PRNNR1` | smallint |  | Printer number 1 * |
| `PRNNR2` | smallint |  | Printer number 2 * |
| `PRNFILES1 … PRNFILES5` | varchar |  | Printer file * (5 fields) * |
| `NAME` | varchar |  | Name/description * |
| `USEREXT` | int |  | Additional user information * |
| `TASKCODE` | smallint |  | Task code * |
| `GATEWAYADDR` | varchar |  | Gateway address * |
| `KEY_` | varchar |  | Key * |
| `PROGID` | smallint |  | Program ID * |
| `SERIAL` | int |  | Serial number * |
| `LICENCESTR` | varchar |  | License information * |
| `TERMINFO` | varchar |  | Terminal information * |
| `TERMTYPE` | smallint |  | Terminal type * |

## L_CAPISITE

Data center (site) and license information *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NAME` | varchar |  | Name/description * |
| `CURFLG` | smallint |  | Valid record * |
| `PROGID` | smallint |  | Program ID * |
| `SERIAL` | int |  | Serial number * |
| `LICENCESTR` | varchar |  | License information * |

System fields: `SITEID`

## L_CAPIVERS

Database versions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NR` | smallint |  | Number * |
| `FIRMNR` | smallint |  | Company number * |
| `MAJDBVERS` | smallint |  | Database major version * |
| `MINDBVERS` | smallint |  | Database minor version * |
| `RELDBVERS` | smallint |  | Database release version * |

## L_CAPIDEF

System definition records (internal use) ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Physical address * |
| `TYP` | smallint |  | Internal use * |
| `OWNER` | smallint |  | Internal use * |
| `ID` | smallint |  | Internal use * |
| `LDATA` | image |  | Internal use * |

## L_CAPIDMCONN

Document management links *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NR` | smallint |  | Number * |
| `CONNTYPE` | smallint |  | Link type * |
| `USERNAME` | varchar |  | User name * |
| `PASSWORD` | varchar |  | Password * |
| `ROOTDIR` | varchar |  | Root folder * |
| `WORKSPACE` | varchar |  | Workspace * |
| `SAVEROOTDIR` | varchar |  | Record root folder * |
| `BASEURL` | varchar |  | Base address (URL) * |
| `PORT` | varchar |  | Port * |
| `WEBLINK` | varchar |  | Web link * |
| `TYPEOFUSE` | smallint |  | Usage type * |

## L_CAPIWEBCONN

Web links *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NR` | smallint |  | Number * |
| `USERNAME` | varchar |  | User name * |
| `PASSWORD` | varchar |  | Password * |

## L_WEBPAGE

Web page settings *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `FIRMNR` | smallint |  | Company number * |
| `STATUS` | smallint |  | Status * |
| `FINTABUSAGE` | smallint |  | Financial statement usage * |
| `COMMUSAGE` | smallint |  | Contact page usage * |
| `REFUSAGE` | smallint |  | References page usage * |
| `ITEMUSAGE` | smallint |  | Material page usage * |
| `ANNUSAGE` | smallint |  | Announcement page usage * |
| `CAMPUSAGE` | smallint |  | Campaign page usage * |
| `IMAGEINC` | smallint |  | Has an image * |
| `WFSTATUS` | int |  | Workflow status * |
| `SUBDOMAINNAME` | varchar |  | Subdomain * |
| `FIRMINFO` | varchar |  | Company information * |
| `TAXNR` | varchar |  | Tax number * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_APPPARAM

User interface parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `USERNR` | smallint |  | User number * |
| `TOPTENTYPE` | smallint |  | Top 10 list type * |
| `TOPTENINTERVAL` | float |  | Top 10 list range * |
| `ITEMTREEVIEW` | smallint |  | Material tree view * |
| `CLTREEVIEW` | smallint |  | Customer/vendor account tree view * |
| `BDGTTREEVIEW` | smallint |  | Budget tree view * |
| `PAYDATETYPE` | smallint |  | Payment date type * |
| `ITMCHARVIEW` | smallint |  | Material characteristic view * |
| `VARCHARVIEW` | smallint |  | Variant characteristic view * |
| `ITMLIVEAPPLY` | smallint |  | Apply the material filter instantly * |
| `VARLIVEAPPLY` | smallint |  | Apply the variant filter instantly * |
| `SRVTREEVIEW` | smallint |  | Service tree view * |
| `BTTMSPRDTGRPH` | smallint |  | Bottom chart: sales products * |
| `BTTMPPRDTGRPH` | smallint |  | Bottom chart: purchase products * |
| `BTTMCLGRPH` | smallint |  | Bottom chart: customer/vendor account * |
| `BTTMCUSTGRPH` | smallint |  | Bottom chart: customer * |
| `GNRLSALESGRPH` | smallint |  | General sales chart * |

## LG_XXX_GENMODP

General module parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `MODULENR` | smallint |  | Module number * |
| `LEVEL_` | smallint |  | Level * |
| `PARENTREF` | int |  | Parent record reference * |
| `OWNERREF` | int |  | Reference of the record it is linked to * |
| `INDEX_` | int |  | Sequence * |
| `IVALUE` | int |  | Integer value * |

## LG_NTLCK

Record locks *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LOCKSTR` | varchar |  | Lock information * |
| `COUNTER` | int |  | Number of inspections * |
| `SESSIONCODE` | varchar |  | Session code * |
| `PROGRAMNAME` | varchar |  | Program name * |

## LG_NET_XXX

Network lock information by company *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LOCKSTR` | varchar |  | Internal use * |
| `COUNTER` | int |  | Internal use * |

## L_LOG

System logs *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LOGTYPE` | smallint |  | Log type * |
| `LINENR` | int |  | Line number * |
| `LINETYPE` | smallint |  | Line type * |
| `LINEEXP` | varchar |  | Line description * |
| `MSGNUM1` | int |  | Message number 1 * |
| `MSGNUM2` | int |  | Message number 2 * |
| `SESSIONCODE` | varchar |  | Session code * |

## L_USERSDEF

User defaults *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `USERNR` | smallint |  | User number * |
| `FIRMNR` | smallint |  | Company number * |
| `DIVNR` | smallint |  | Division number * |
| `DEPTNR` | smallint |  | Department number * |
| `FACTNR` | smallint |  | Factory number * |
| `WHNR` | smallint |  | Warehouse number * |
| `LINENR` | smallint |  | Line number * |

## L_MESSAGES

User messages *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PRIORITY` | smallint |  | Priority * |
| `READFLAG` | smallint |  | Read flag * |
| `SENDEDCOPY` | smallint |  | Sent copy * |
| `DATE_` | datetime |  | Date * |
| `FROMUSERNR` | smallint |  | Sending user number * |
| `FROMUSER` | varchar |  | Sending user * |
| `TOUSERNR` | smallint |  | Receiving user number * |
| `TOUSER` | varchar |  | Receiving user * |
| `SUBJECT` | varchar |  | Subject * |
| `TIME_` | int |  | Time * |
| `LDATA` | image |  | Binary data content * |
| `RELATEDNO` | varchar |  | Related record number * |
| `FIRMNR` | smallint |  | Company number * |
| `RELATEDTYP` | smallint |  | Related record type * |
| `CARDTYPE` | smallint |  | Card type * |
| `RELATEDREF` | int |  | Related record reference * |
| `OPERATIONMSG` | varchar |  | Operation message * |
| `OPERATIONTYP` | smallint |  | Transaction type * |

## L_MESSAGEATT

Message attachments *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `MESSAGEREF` | int |  | Message reference * |
| `ATTIDX` | smallint |  | Attachment order * |
| `FILENAME` | varchar |  | File name * |
| `FILESIZE` | float |  | File size * |
| `LDATA` | image |  | Binary data content * |

## L_SMS

SMS tasks *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `BEGDATE` | datetime |  | Start date * |
| `BEGTIME` | int |  | Start hour * |
| `STATUS` | smallint |  | Status * |
| `USERNR` | smallint |  | User number * |
| `DEFINITION_` | varchar |  | Description * |
| `REPEATTYPE` | smallint |  | Recurrence type * |
| `REPDATE` | datetime |  | Recurrence date * |
| `REPTIME` | int |  | Recurrence time * |
| `REPMONTH` | smallint |  | Recurrence month * |
| `REPDAY36` | smallint |  | Recurrence day 36 * |
| `CARDTYPE` | smallint |  | Card type * |
| `MISSEDSMSCOUNT` | smallint |  | Number of unsent SMS messages * |
| `SMSSERVICE` | smallint |  | SMS service * |
| `SENDEDSMSCOUNT` | smallint |  | Number of sent SMS messages * |
| `SMSFIRMS` | varchar |  | SMS companies * |
| `SUPPLIERCODE` | varchar |  | Supplier code * |
| `SMSUSERS` | varchar |  | SMS users * |
| `SMSLOCK` | smallint |  | SMS lock * |
| `ISSMS` | smallint |  | Send SMS * |
| `LASTSMSDAY` | datetime |  | Last SMS date * |
| `GRPCODE` | varchar |  | Group code * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## L_SMSUSER

SMS users *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `NAME` | varchar |  | Name/description * |
| `SURNAME` | varchar |  | Last name * |
| `TELONE` | varchar |  | Phone 1 * |
| `ACTIVESTATUS` | smallint |  | Enabled status * |
| `SUPPLIERCONFIRMED` | smallint |  | Approved by the provider * |

## LG_XXX_MBLINFOUSER

Mobile notification users *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `USERTYPE` | smallint |  | User type * |
| `CARDREF` | int |  | Card reference * |
| `NAME` | varchar |  | Name/description * |
| `SURNAME` | varchar |  | Last name * |
| `PHONENUMBER` | varchar |  | Phone number * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `MBLTYPE` | int |  | Mobile type * |
| `TCKNO` | varchar |  | Turkish national ID number * |

## LG_XXX_MBLINFOGROUP

Mobile notification groups *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `NAME` | varchar |  | Name/description * |
| `SPECODE` | varchar |  | Special code * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `GROUPID` | varchar |  | Group ID * |
| `MBLTYPE` | int |  | Mobile type * |

## LG_XXX_MBLINFUSRGRPLN

Links between mobile notification users and groups *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `MBLINFUSERREF` | int |  | Mobile notification user reference * |
| `MBLINFGROUPREF` | int |  | Mobile notification group reference * |
| `LINENR` | smallint |  | Line number * |
| `MBLTYPE` | smallint |  | Mobile type * |

## L_CAPIUNIT

Units (organization) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FIRMNR` | smallint |  | Company number |
| `NR` | smallint |  | Number * |
| `NAME` | varchar |  | Name/description |
| `USEREXT` | int |  | Additional user information * |
| `MODDATE` | datetime |  | Modification date * |
| `MODTIME` | int |  | Modification hour * |
| `PASSIVE` | smallint |  | Not in use * |
| `NETFLAG` | varchar |  | Network flag * |

## L_CAPIDO

System documents *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record reference |
| `INFOTYP` | smallint |  | Information type * |
| `INFOREF` | int |  | Information record reference * |
| `DOCTYP` | int |  | Kind of document * |
| `DOCNR` | int |  | Document no. * |
| `LDATA` | image |  | Binary data content * |

## L_CAPIDOC

System documents (additional) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record reference |
| `INFOTYP` | smallint |  | Information type * |
| `INFOREF` | int |  | Information record reference * |
| `DOCTYP` | int |  | Kind of document * |
| `DOCNR` | int |  | Document no. * |
| `LDATA` | image |  | Binary data content * |

## L_CAPIEXTINFO

External system user information of the company *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FIRMNR` | smallint |  | Company number |
| `TYP` | smallint |  | Type |
| `LINENR` | smallint |  | Line number |
| `DEFAULT_` | smallint |  | Default * |
| `USERNAME` | varchar |  | User name |
| `PASSWORD` | varchar |  | Password * |
| `SUBSCRIBER` | varchar |  | Subscriber * |
| `SENDERDEF` | varchar |  | Sender description * |
| `COUNTRYTYPE` | smallint |  | Destination country type |

## L_CAPIPROG

Installed programs *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `NAME` | varchar |  | Name/description |
| `PROGID` | smallint |  | Program ID * |
| `SERIAL` | int |  | Serial number * |
| `VERSION` | smallint |  | Version * |
| `KEYCHG` | smallint |  | Password change required * |
| `KEYPERD` | smallint |  | Password change interval * |
| `KEYWARN` | smallint |  | Password expiry warning * |
| `MINKEYLEN` | smallint |  | Minimum password length * |
| `MINALPHALEN` | smallint |  | Minimum number of letters * |
| `MINNUMLEN` | smallint |  | Minimum number of digits * |
| `LASTKEYUSE` | smallint |  | Last key usage * |
| `TYP` | smallint |  | Type |
| `MAXFAILEDLOGINS` | smallint |  | Maximum number of failed logins * |
| `FORCEUPLOWERCASE` | smallint |  | Upper/lower case required * |
| `SUPERVISORCHK` | smallint |  | Administrator control * |

## L_CAPISIGN

System signature and version information *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SIGN` | varchar |  | Debit/credit sign |
| `VERS` | int |  | Version * |
| `KEY1` | smallint |  | Key 1 * |
| `KEY2` | smallint |  | Key 2 * |
| `KEY3` | smallint |  | Key 3 * |
| `KEY4` | smallint |  | Key 4 * |
| `WEBACC` | varchar |  | Web access * |
| `WEBSERVER` | varchar |  | Web server * |
| `MTYPE` | smallint |  | Machine type * |
| `OTHERPRGPATH` | varchar |  | Other program path * |
| `ESLIBRARY` | smallint |  | e-Signature library * |
| `NOTUSEHINT` | smallint |  | Do not use hints * |
| `USESITEBTERM` | smallint |  | Use a data center per terminal * |
| `LCONNUSER` | varchar |  | Logo Connect user * |
| `LCONNUSERPASS` | varchar |  | Logo Connect password * |
| `WEBLINK` | varchar |  | Web link * |
| `EMAILSERVERADDR` | varchar |  | E-mail server address * |
| `EMAILADDR` | varchar |  | E-mail address |
| `EMAILUSERNAME` | varchar |  | E-mail user name * |
| `EMAILPASS` | varchar |  | E-mail password * |
| `EMAILSERVERPORT` | int |  | E-mail server port * |
| `USETLS` | smallint |  | Use TLS * |
| `SSLTYPE` | smallint |  | SSL type * |
| `LDBBACKUPUSER` | varchar |  | Cloud backup user * |
| `LDBBACKUPUSERPASS` | varchar |  | Cloud backup password * |
| `LDBBACKUPDOMAIN` | varchar |  | Cloud backup domain name * |
| `LDBBACKUPDOMAINIP` | varchar |  | Cloud backup domain IP address * |
| `LDBBACKUPDATASETID` | varchar |  | Cloud backup dataset ID * |
| `LDBBACKUPDATASETNAME` | varchar |  | Cloud backup dataset name * |
| `LDBBACKUPEXECAVREG` | smallint |  | Cloud backup run record * |
| `LDBBACKUPWEBSRVURL` | varchar |  | Cloud backup web service address * |
| `LDBBACKUPREPORTLINK` | varchar |  | Cloud backup report link * |
| `TIGERHR` | smallint |  | Tiger HR usage * |
| `MAXDOPNR` | smallint |  | Maximum degree of parallelism (MAXDOP) * |
| `LICCHECKDATE` | datetime |  | License check date * |
| `TIGERHRABSENCE` | smallint |  | Tiger HR leave usage * |
| `EBOOKVERS` | int |  | e-ledger (e-Defter) version * |
| `EBEYANNAMEVERS` | int |  | e-tax return (e-Beyanname) version * |

## L_CAPIUPDATE

Update time *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATE_` | datetime |  | Date |
| `HR` | smallint |  | Time * |
| `MIN_` | smallint |  | Minute * |
| `SEC` | smallint |  | Second * |
| `MSEC` | smallint |  | Millisecond * |
| `UPDATES` | varchar |  | Updates * |

## L_CDBTMP

Temporary system records (internal use) ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Physical address |
| `MODULE_` | int |  | Internal use |
| `INFOTYPE` | smallint |  | Internal use |
| `OBJID` | int |  | Internal use |
| `INSTID` | int |  | Internal use |
| `LDATA` | image |  | Internal use |

## L_USERWINPREF

User window preferences *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `USERNR` | smallint |  | User number |
| `FORMID` | smallint |  | Form ID * |
| `TYP` | smallint |  | Type |

## L_USERCOM

Communication requests between users *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SENDERUSERNR` | smallint |  | Sending user number * |
| `RECEIVERUSERNR` | smallint |  | Receiving user number * |
| `COMTYPE` | smallint |  | Communication type * |
| `STATUS` | smallint |  | Status |
| `REQUESTDATE` | varchar |  | Request date * |
| `STARTDATE` | varchar |  | Start date |
| `CONFIRMDATE` | varchar |  | Approval date * |
| `INFO` | varchar |  | Information * |

## L_USERBLOBTABLE

Binary data of the user *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `USERNR` | smallint |  | User number |
| `TYP` | smallint |  | Type |
| `LDATA` | image |  | Binary data content * |

## L_BRWSSTAT

List screen states *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `OWNER` | smallint |  | Owner * |
| `BRWNR` | smallint |  | List screen number * |
| `DOCTYPE` | smallint |  | Document type |
| `ACTIVATED` | smallint |  | Enabled * |
| `CURREF` | int |  | Reference of the selected record * |
| `IDXNR` | smallint |  | Sort index number * |
| `STATTYPE` | smallint |  | Status type * |

## L_STATUSINFO

Status information *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `INFOTYP` | smallint |  | Information type * |
| `NR` | smallint |  | Number * |
| `DESCRIPTION` | varchar |  | Description |
| `FROMWHERE` | smallint |  | Source |
| `LDATA` | image |  | Binary data content * |

## L_ADLOGS

Active Directory logs *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ADUSER` | varchar |  | Active Directory user * |
| `ADDATE` | varchar |  | Date * |
| `ADTIME` | varchar |  | Time * |
| `ADMSG` | varchar |  | Message * |
| `ADINFO` | varchar |  | Information * |

## L_LNGEXCLS

Language equivalent records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DOCID` | int |  | Document ID * |
| `DOCREF` | int |  | Document reference |
| `FIELDID` | int |  | Field ID * |
| `LANGID` | smallint |  | Language ID * |
| `FIELDCONT` | varchar |  | Field content * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_ORGDEFS

Organization chart definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CHARTID` | int |  | Organization chart ID * |
| `REVDATE` | datetime |  | Validity/revision date |
| `ENDDATE` | datetime |  | End date |
| `CODE` | varchar |  | Code |
| `EXP` | varchar |  | Description * |
| `GROUPING` | smallint |  | Grouping * |

## L_ORGDOC

Organization documents *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record reference |
| `INFOTYP` | smallint |  | Information type * |
| `INFOREF` | int |  | Information record reference * |
| `DOCTYP` | int |  | Kind of document * |
| `DOCNR` | int |  | Document no. * |
| `LDATA` | image |  | Binary data content * |

## L_POSDEFS

Organization chart positions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CHARTREF` | int |  | Organization chart reference * |
| `WORKID` | int |  | Position ID * |
| `UPID` | int |  | Parent position ID * |
| `BEGDATE` | datetime |  | Start date |
| `DEPTNR` | smallint |  | Department number * |
| `CODE` | varchar |  | Code |
| `EXP` | varchar |  | Description * |
| `UNITNR` | smallint |  | Unit number |
| `ASSISTANT` | smallint |  | Assistant position * |
| `EXPCENTER` | varchar |  | Cost center * |

## LG_XXX_LNOPASGN

Mapping of BOM lines and operations ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BOMREVREF` | int |  | Product BOM revision reference |
| `BOMLINEREF` | int |  | Product BOM line reference |
| `ROUTINGREF` | int |  | Production routing reference |
| `ROUTLINEREF` | int |  | Production routing line reference |
| `ITEMREF` | int |  | Material card reference |
| `UOMREF` | int |  | Unit reference |
| `AMOUNT` | float |  | Quantity |
| `WFSTATUS` | int |  | Not in use |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
