# Workflow, Approvals and Scheduled Tasks

[← Home](../README.md) · [Türkçe](../../moduller/20-is-akisi.md) · 12 tables

| Table | Description |
|---|---|
| [`LG_XXX_WORKFLOWCARD`](#lg_xxx_workflowcard) | Workflow cards * |
| [`LG_XXX_WORKFLOWLINE`](#lg_xxx_workflowline) | Workflow lines * |
| [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) | Workflow roles * |
| [`LG_XXX_WFLOWROLELN`](#lg_xxx_wflowroleln) | Users in a workflow role * |
| [`LG_XXX_WFTASK`](#lg_xxx_wftask) | Workflow tasks * |
| [`LG_XXX_WFTASKPER`](#lg_xxx_wftaskper) | Periodic task definitions * |
| [`LG_XXX_XX_APPROVAL`](#lg_xxx_xx_approval) | Approval records * |
| [`LG_XXX_XX_APPROVERS`](#lg_xxx_xx_approvers) | Approvers * |
| [`LG_XXX_XX_APPROVE`](#lg_xxx_xx_approve) | Period/division approvals * |
| [`LG_XXX_APPROVEUSER`](#lg_xxx_approveuser) | Users who will approve records * |
| [`LG_XXX_TSKSHELN`](#lg_xxx_tsksheln) | Scheduled task lines * |
| [`L_TSPROPS`](#l_tsprops) | Scheduled task report settings * |

## LG_XXX_WORKFLOWCARD

Workflow cards *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 25 | Code * |
| `NAME` | varchar | 51 | Name * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `WORKPLACE` | int |  | Division * |
| `ACTIONTYPE` | smallint |  | Transaction * |
| `ACTIVE` | smallint |  | In use / not in use * |
| `PRIORITY` | smallint |  | Priority * |
| `WFUSERNR` | smallint |  | User number * |
| `WFROLEREF` | int |  | Workflow role reference * |
| `CONDITION` | varchar | 251 | Condition * |
| `BEGDATE` | datetime |  | Start date * |
| `ENDDATE` | datetime |  | End date * |
| `TEXTINC` | smallint |  | Contains a detailed description * |
| `WFSTATUS` | int |  | Not in use * |
| `NEXTWFREF` | int |  | Next workflow reference * |
| `STATUSGRPA` | smallint |  | Status group A * |
| `STATUSGRPB` | smallint |  | Status group B * |
| `STATUSGRPC` | smallint |  | Status group C * |
| `STATUSGRPD` | smallint |  | Status group D * |
| `STATUSGRPE` | smallint |  | Status group E * |
| `STATUSGRPF` | smallint |  | Status group F * |
| `CARDTYPE` | smallint |  | Card type * |
| `MODULE_` | smallint |  | Module * |
| `PROCTYPE` | smallint |  | Transaction type * |
| `MSGTEMPREF` | int |  | Message template reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WFROLEREF` | [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) |  |

## LG_XXX_WORKFLOWLINE

Workflow lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `WFCARDREF` | int |  | Workflow reference * |
| `LINENR` | smallint |  | Line number * |
| `LEVEL_` | smallint |  | Level * |
| `USERNR` | smallint |  | User number * |
| `ROLEREF` | int |  | Workflow role reference * |
| `INFORM` | smallint |  | To be informed * |
| `TASKTIMEAMNT` | float |  | Task duration * |
| `TASKTIMEUNIT` | smallint |  | Time unit * |
| `DELAYSTATUS` | smallint |  | Delay status * |
| `SENDWARN` | smallint |  | Warn * |
| `WARNTYPE` | smallint |  | Warning type * |
| `WARNUSERNR` | smallint |  | Number of users to warn * |
| `WARNROLEREF` | int |  | Workflow role reference * |
| `CONDITION` | varchar | 251 | Condition * |
| `TASKTYPE` | smallint |  | Task type * |
| `TASKDEF` | varchar | 251 | Task description * |
| `PROCESSTYPE` | smallint |  | Transaction type * |
| `REMINDER` | smallint |  | Reminder * |
| `BMAILTO` | varchar |  | E-mail recipient * |
| `BMAILCC` | varchar |  | E-mail copy (CC) * |
| `BMAILBCC` | varchar |  | E-mail blind copy (BCC) * |
| `IMPORTANCE` | smallint |  | Priority level * |
| `NOTIFICATION` | smallint |  | Notification * |
| `EMAIL` | smallint |  | E-mail * |
| `SMS` | smallint |  | SMS * |
| `MSGTEMPREF` | int |  | Message template reference * |
| `MOBILE` | smallint |  | Mobile * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WFCARDREF` | [`LG_XXX_WORKFLOWCARD`](#lg_xxx_workflowcard) |  |
| `ROLEREF` | [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) |  |
| `WARNROLEREF` | [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) |  |

## LG_XXX_WFLOWROLE

Workflow roles *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar | 25 | Code * |
| `NAME` | varchar | 51 | Description * |
| `SPECODE` | varchar | 11 | Special code * |
| `CYPHCODE` | varchar | 11 | Authorization code * |
| `TEXTINC` | smallint |  | Contains a detailed description * |
| `WFSTATUS` | int |  | Not in use * |
| `CARDTYPE` | smallint |  | Card type * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_WFLOWROLELN

Users in a workflow role *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `LINENR` | smallint |  | Line number * |
| `WFROLEREF` | int |  | Workflow role reference * |
| `WFUSERNR` | smallint |  | User number * |
| `WFGRPNR` | smallint |  | Workflow group number * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WFROLEREF` | [`LG_XXX_WFLOWROLE`](#lg_xxx_wflowrole) |  |

## LG_XXX_WFTASK

Workflow tasks *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `CODE` | varchar |  | Code * |
| `WFCARDREF` | int |  | Workflow card reference * |
| `WFLINEREF` | int |  | Workflow line reference * |
| `LEVEL_` | smallint |  | Level * |
| `TASKDEF` | varchar |  | Task description * |
| `BEGDATE` | datetime |  | Start date * |
| `BEGTIME` | int |  | Start hour * |
| `ENDDATE` | datetime |  | End date * |
| `ENDTIME` | int |  | End hour * |
| `STATUS` | smallint |  | Status * |
| `COMPLETEDPER` | smallint |  | Completion percentage * |
| `USERNR` | smallint |  | User number * |
| `WFROLEREF` | int |  | Workflow role reference * |
| `TASKTYPE` | smallint |  | Task type * |
| `PROCESSTYPE` | smallint |  | Transaction type * |
| `PERTASKREF` | int |  | Periodic task reference * |
| `REMINDCOUNT` | int |  | Number of reminders * |
| `REMINDER` | smallint |  | Reminder * |
| `REMINDDATE` | datetime |  | Reminder date * |
| `REMINDTIME` | int |  | Reminder hour * |
| `REMINDDAY` | smallint |  | Reminder day * |
| `REMINDMINUTE` | smallint |  | Reminder minute * |
| `DEFINITION_` | varchar |  | Description * |
| `WORKPLACETYPE` | int |  | Division type * |
| `RECORDREF` | int |  | Record reference * |
| `RECORDPERIOD` | smallint |  | Record period * |
| `PARENTTASKREF` | int |  | Parent task reference * |
| `RECORDCUROP` | smallint |  | Current operation of the record * |
| `APPROVESTAT` | smallint |  | Approval status * |
| `WARNED` | smallint |  | Warned * |
| `TASKGRPNR` | smallint |  | Task group number * |
| `ACTENDDATE` | datetime |  | Actual end date * |
| `ACTENDTIME` | int |  | Actual end time * |
| `DELAYSTATUS` | smallint |  | Delay status * |
| `SENDWARN` | smallint |  | Warn * |
| `WARNTYPE` | smallint |  | Warning type * |
| `WARNUSERNR` | smallint |  | Number of the user to warn * |
| `WARNROLEREF` | int |  | Workflow role reference * |
| `WARNSENDED` | smallint |  | Warning sent * |
| `BEGINMAILGROUP` | varchar |  | Start e-mail group * |
| `ENDMAILGROUP` | varchar |  | End e-mail group * |
| `BEGINALERT` | smallint |  | Warn at the start * |
| `ENDALERT` | smallint |  | Warn at the end * |
| `REPEATTYPE` | smallint |  | Recurrence type * |
| `REPDATE` | datetime |  | Recurrence date * |
| `REPTIME` | int |  | Recurrence time * |
| `REPMONTH` | smallint |  | Recurrence month * |
| `REPDAY36` | smallint |  | Recurrence day 36 * |
| `REPDAY7` | smallint |  | Recurrence day 7 * |
| `REPDAY6` | smallint |  | Recurrence day 6 * |
| `REPYEARSPIN` | smallint |  | Recurrence interval (years) * |
| `REPMONTHSPIN` | smallint |  | Recurrence interval (months) * |
| `REPDAYSPIN` | smallint |  | Recurrence interval (days) * |
| `REPHOURSPIN` | smallint |  | Recurrence interval (hours) * |
| `REPMINSPIN` | smallint |  | Recurrence interval (minutes) * |
| `BEGINREPEATINGTIME` | int |  | Recurrence start time * |
| `BEGINREPEATINGDATE` | datetime |  | Recurrence start date * |
| `ENDREPEATINGTYPE` | smallint |  | Recurrence end type * |
| `ENDREPEATINGDATE` | datetime |  | Recurrence end date * |
| `ENDREPEATINGTIME` | int |  | Recurrence end time * |
| `ENDREPEATINGCOUNT` | smallint |  | Number of recurrences * |
| `PRIORITY` | smallint |  | Priority * |
| `TASKPARAMS` | int |  | Task parameters * |
| `WAITTIME` | smallint |  | Waiting time * |
| `CARDTYPE` | smallint |  | Card type * |
| `BMAILTO` | varchar |  | E-mail recipient * |
| `BMAILCC` | varchar |  | E-mail copy (CC) * |
| `BMAILBCC` | varchar |  | E-mail blind copy (BCC) * |
| `BMAILUSER` | varchar |  | Start e-mail users * |
| `BMAILROLE` | varchar |  | Start e-mail roles * |
| `EMAILTO` | varchar |  | E-mail recipient * |
| `EMAILCC` | varchar |  | E-mail copy (CC) * |
| `EMAILBCC` | varchar |  | E-mail blind copy (BCC) * |
| `EMAILROLE` | varchar |  | End e-mail roles * |
| `EMAILUSER` | varchar |  | End e-mail users * |
| `MAILTYPE` | smallint |  | E-mail type * |
| `ISSMS` | smallint |  | Send SMS * |
| `SENDMAILREPORT` | smallint |  | Send the report by e-mail * |
| `GUID` | varchar |  | Unique record identifier (GUID) * |
| `USESMS` | smallint |  | Use SMS * |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) * |
| `BEGTOTAL` | float |  | Start total * |
| `ENDTOTAL` | float |  | End total * |
| `PAYMENTS` | int |  | Payments * |
| `ARRIVALS` | int |  | Receipts * |
| `COLLECTIONS` | int |  | Collections * |
| `PROCUREMENTS` | int |  | Supply operations * |
| `SALESMANREF` | int |  | Salesperson reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |

## LG_XXX_WFTASKPER

Periodic task definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `PERIODTYPE` | smallint |  | Period type * |
| `PERIOD` | smallint |  | Period * |
| `WEEKDAYS` | smallint |  | Days of the week * |
| `MONTHDAYS` | smallint |  | Days of the month * |
| `PERIODENDDATE` | datetime |  | Period closing date * |
| `NONWORKDAYS` | smallint |  | Non-working days * |

## LG_XXX_XX_APPROVAL

Approval records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `DOCNR` | varchar |  | Document no. * |
| `GENEXP` | varchar |  | General description * |
| `DATE_` | datetime |  | Date * |
| `RECTYPE` | smallint |  | Record type * |
| `STATUS` | smallint |  | Status * |
| `APPROVED` | smallint |  | Approval status * |
| `TRANSREF` | int |  | Transaction reference * |
| `LINECOUNT` | smallint |  | Number of lines * |
| `SENDER` | varchar |  | Sender * |
| `EXPLAIN` | varchar |  | Description * |
| `FILENAME` | varchar |  | File name * |
| `TRCODE` | smallint |  | Transaction type * |
| `DOCREF` | int |  | Document reference * |
| `ATTRIBUTE` | smallint |  | Attribute * |
| `ERRORCODE` | smallint |  | Error code * |
| `TIME` | int |  | Time * |
| `SCROSS` | smallint |  | Cross-signature flag * |
| `SUBTYPE` | smallint |  | Subtype * |
| `DECRYPTED` | smallint |  | Decrypted * |
| `APPROVERGROUPREF` | int |  | Approver group reference * |
| `CUSTOMDATA1` | varchar |  | Custom data 1 * |
| `CUSTOMDATA2` | varchar |  | Custom data 2 * |
| `CUSTOMDATA3` | varchar |  | Custom data 3 * |
| `CUSTOMDATA4` | varchar |  | Custom data 4 * |
| `PLUGID` | smallint |  | Attachment ID * |
| `AUTOPACKREF` | int |  | Automatic package reference * |
| `OPTYPE` | smallint |  | 0: Insert 1: Update 2: Delete * |
| `DISPCOLOR` | smallint |  | Display color * |
| `ARPREF` | int |  | Customer/vendor account reference * |
| `ENVELOPETYPE` | smallint |  | Envelope type * |
| `CONFIRMRES` | smallint |  | Approval result * |
| `PROFILEID` | smallint |  | e-Document scenario (profile) * |
| `ENVELOPEREF` | int |  | Envelope reference * |
| `RESPCODE` | smallint |  | Response code * |
| `READFLAG` | smallint |  | Read flag * |
| `GBLABEL` | varchar |  | Sender unit label (GB, the sender's e-invoice alias) * |
| `PKLABEL` | varchar |  | Mailbox label (PK, the receiver's e-invoice alias) * |
| `APPRFLOWSTAT` | smallint |  | Approval flow status * |
| `APPRFLOWGRP` | smallint |  | Approval flow group * |
| `DOCDATE` | datetime |  | Document date * |
| `DOCTOTAL` | float |  | Document total * |
| `DOCEXPLAIN` | varchar |  | Document description * |
| `APPRFLOWACTION` | smallint |  | Approval flow operation * |
| `RESPONSECODE` | smallint |  | Response code * |
| `RESPONSEDESC` | varchar |  | Response description * |
| `ENVELOPEID` | varchar |  | Envelope ID * |
| `REFERENCEID` | varchar |  | Reference ID * |
| `SENDERTITLE` | varchar |  | Sender title * |
| `RESPONSESTATUS` | smallint |  | Response status * |
| `DESPMATCHINGSTAT` | smallint |  | Delivery note matching status * |
| `EMAILCOUNT` | smallint |  | Number of e-mails sent * |
| `SERVERREF` | int |  | Server record reference * |
| `PRINTCOUNT` | int |  | Print count * |
| `BRANCH` | smallint |  | Division * |
| `DATATYPE` | smallint |  | Data type * |
| `DATASIZE` | int |  | Data size * |
| `EARCREPREF` | int |  | e-archive invoice ("e-Arşiv") report reference * |
| `OTHERWORKSP` | smallint |  | Other workspace * |
| `GIBRESPONSE` | smallint |  | GIB (Revenue Administration) response * |
| `RCVRESPONSE` | smallint |  | Receiver response * |
| `LIFECYCLE` | smallint |  | Document life cycle * |
| `CURRENTDATE` | datetime |  | Operation date * |
| `CURRENTTIME` | int |  | Operation time of day * |
| `CYPHCODE` | varchar |  | Authorization code * |
| `EARCSENDMOD` | smallint |  | e-archive invoice ("e-Arşiv") sending method * |
| `CANCELLED` | smallint |  | Canceled * |
| `DOCTAXTOTAL` | float |  | Document tax total * |
| `DOCTAXEXCLUSIVETOTAL` | float |  | Document total excluding tax * |
| `DOCCURRENCY` | varchar |  | Document currency * |
| `SECONDKEY` | varchar |  | Second key * |
| `SENDDATE` | datetime |  | Sending date * |
| `REPORTNO` | varchar |  | Report number * |
| `REPORTSTAT` | smallint |  | Report status * |
| `REPORTSTATDESC` | varchar |  | Report status description * |
| `GENEXP2` | varchar |  | General description 2 * |
| `EDESPUSERTYP` | smallint |  | e-delivery note ("e-İrsaliye") user type * |
| `CLRETAILDEF` | varchar |  | Retail customer title * |
| `CLRETAILVKN` | varchar |  | Retail customer tax/ID number * |
| `CLRETAILEMAIL` | varchar |  | Retail customer e-mail * |
| `DESPSHIPDATE` | datetime |  | Dispatch date * |
| `DESPSHIPTIME` | int |  | Dispatch time * |
| `APPROVERUSER` | varchar |  | Approving user * |
| `USERNAME` | varchar |  | User name * |
| `EDOCTYPE` | smallint |  | e-Document type * |
| `DOCTOTALLOCAL` | float |  | Document total (local currency) * |
| `DEPARTMENT` | smallint |  | Department * |
| `FACTORY` | smallint |  | Factory * |
| `WAREHOUSE` | smallint |  | Warehouse * |
| `TEMPCODE` | varchar |  | Template code * |
| `EINVOICETYP` | smallint |  | e-invoice (e-Fatura) type * |
| `LDATA` | image |  | Binary data content * |

## LG_XXX_XX_APPROVERS

Approvers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `APPROVALREF` | int |  | Approval record reference * |
| `USERNAME` | varchar |  | User name * |
| `EXPLAIN` | varchar |  | Description * |
| `STATUS` | smallint |  | Status * |
| `DATE_` | datetime |  | Date * |
| `TIME_` | int |  | Time * |
| `USERID` | int |  | User ID * |

## LG_XXX_XX_APPROVE

Period/division approvals *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `BRANCHNR` | smallint |  | Division number * |
| `MODNR` | smallint |  | Module number * |
| `APPROVEDATE` | datetime |  | Lock/approval date * |
| `USERTYPE` | smallint |  | User type * |
| `USERNR` | smallint |  | User number * |

## LG_XXX_APPROVEUSER

Users who will approve records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `RECORDREF` | int |  | Record reference * |
| `RECORDTYPE` | smallint |  | Record type * |
| `USERNR` | smallint |  | User number * |
| `STATUS` | smallint |  | Status * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_TSKSHELN

Scheduled task lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TSLEVEL` | smallint |  | Task level * |
| `TSPROCESSNAME` | varchar |  | Process name * |
| `TSPROCESSID` | int |  | Process ID * |
| `TSPARAMS` | varchar |  | Task parameters * |
| `TSWAITTIME` | smallint |  | Waiting time * |
| `TSBEGINALERT` | smallint |  | Warn at the start * |
| `TSENDALERT` | smallint |  | Warn at the end * |
| `LINENR` | smallint |  | Line number * |
| `TASKREF` | int |  | Task reference * |
| `OLDTASK` | varchar |  | Previous task * |
| `APPROXTIME` | varchar |  | Approximate duration * |

## L_TSPROPS

Scheduled task report settings *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number * |
| `TSID` | varchar |  | Scheduled task ID * |
| `USECUSTOMDIR` | smallint |  | Use a custom folder * |
| `USEREPORTNAME` | smallint |  | Use the report name * |
| `CUSTOMDIR` | varchar |  | Custom folder * |
| `REPORTNAME` | varchar |  | Report name * |
| `FIRMNR` | smallint |  | Company number * |
| `USERNR` | smallint |  | User number * |
