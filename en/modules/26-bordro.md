# Payroll and Human Resources (Bordro Plus)

[← Home](../README.md) · [Türkçe](../../moduller/26-bordro.md) · 110 tables

| Table | Description |
|---|---|
| [`LH_XXX_PERSON`](#lh_xxx_person) | Employee records ‡ |
| [`LH_XXX_PNTCARD`](#lh_xxx_pntcard) | Timesheet cards: payroll result of an employee for one period ‡ |
| [`LH_XXX_PNTLINE`](#lh_xxx_pntline) | Timesheet lines: working time, additional payments, deductions and statutory deductions ‡ |
| [`LH_XXX_ASSIGN`](#lh_xxx_assign) | Employee position and wage assignments ‡ |
| [`LH_XXX_PERFIN`](#lh_xxx_perfin) | Employee financial information (bank, IBAN, social security status) ‡ |
| [`LH_XXX_PERIDINF`](#lh_xxx_peridinf) | Employee identity card information ‡ |
| [`LH_XXX_FAMILY`](#lh_xxx_family) | Employee family members ‡ |
| [`LH_XXX_CONTACT`](#lh_xxx_contact) | Contact information (address, phone) ‡ |
| [`LH_XXX_ROLLPAR`](#lh_xxx_rollpar) | Payroll parameters ‡ |
| [`LH_XXX_LAWPAR`](#lh_xxx_lawpar) | Legal parameters (statutory rates and amounts by validity period) ‡ |
| [`LH_XXX_TYPEDEF`](#lh_xxx_typedef) | Type definitions ‡ |
| [`LH_XXX_LAWCHG`](#lh_xxx_lawchg) | Changes in the laws and incentives that apply to an employee ‡ |
| [`LH_XXX_QUALFDEF`](#lh_xxx_qualfdef) | Qualification definitions ‡ |
| [`LH_XXX_EDOCMLIST`](#lh_xxx_edocmlist) | Employee list of the withholding and social security declaration ‡ |
| [`LH_XXX_UNIONDEF`](#lh_xxx_uniondef) | Trade union definitions ‡ |
| [`LH_XXX_PAYELEM`](#lh_xxx_payelem) | General working parameters ‡ |
| [`LH_XXX_FIRMPAR`](#lh_xxx_firmpar) | Company working parameters ‡ |
| [`LH_XXX_WORKFLAG`](#lh_xxx_workflag) | Links of working time types ‡ |
| [`LH_XXX_USERTAB`](#lh_xxx_usertab) | User and legal parameter tables ‡ |
| [`LH_XXX_DEFAULT`](#lh_xxx_default) | Default value definitions ‡ |
| [`LH_XXX_QCODE`](#lh_xxx_qcode) | User-defined codes ‡ |
| [`LH_XXX_PERHIST`](#lh_xxx_perhist) | Employee record history ‡ |
| [`LH_XXX_PEREXPR`](#lh_xxx_perexpr) | Employee work experience ‡ |
| [`LH_XXX_PWORKFLG`](#lh_xxx_pworkflg) | Employee payment and deduction links ‡ |
| [`LH_XXX_HEALTH`](#lh_xxx_health) | Health records ‡ |
| [`LH_XXX_RELATION`](#lh_xxx_relation) | Employee relationships ‡ |
| [`LH_XXX_TRANS`](#lh_xxx_trans) | TTF lines ‡ |
| [`LH_XXX_PERJOBD`](#lh_xxx_perjobd) | Employee job descriptions ‡ |
| [`LH_XXX_PERQUALF`](#lh_xxx_perqualf) | Employee qualifications ‡ |
| [`LH_XXX_PERFIXR`](#lh_xxx_perfixr) | Fixed assets given to employees ‡ |
| [`LH_XXX_PERSPECD`](#lh_xxx_perspecd) | Employee special days ‡ |
| [`LH_XXX_PNTTEMP`](#lh_xxx_pnttemp) | Timesheet calculation templates ‡ |
| [`LH_XXX_PNTDEFS`](#lh_xxx_pntdefs) | Timesheet defaults ‡ |
| [`LH_XXX_PDEFLINE`](#lh_xxx_pdefline) | Timesheet default lines ‡ |
| [`LH_XXX_PAYPERD`](#lh_xxx_payperd) | Payroll periods ‡ |
| [`LH_XXX_PERDPAYM`](#lh_xxx_perdpaym) | Period payments ‡ |
| [`LH_XXX_LOANDEF`](#lh_xxx_loandef) | Loan definitions ‡ |
| [`LH_XXX_PERLOAN`](#lh_xxx_perloan) | Employee loan tracking records ‡ |
| [`LH_XXX_JOBDESC`](#lh_xxx_jobdesc) | Job descriptions ‡ |
| [`LH_XXX_JOBDLINE`](#lh_xxx_jobdline) | Job description lines ‡ |
| [`LH_XXX_POSJOBDL`](#lh_xxx_posjobdl) | Job descriptions of positions ‡ |
| [`LH_XXX_RANKDEF`](#lh_xxx_rankdef) | Grade and step definitions ‡ |
| [`LH_XXX_STAFF`](#lh_xxx_staff) | Staff position definitions ‡ |
| [`LH_XXX_CARPLANS`](#lh_xxx_carplans) | Career plans ‡ |
| [`LH_XXX_PERFDEF`](#lh_xxx_perfdef) | Performance definitions ‡ |
| [`LH_XXX_PERFPERD`](#lh_xxx_perfperd) | Periodic performance reviews ‡ |
| [`LH_XXX_PERFLN`](#lh_xxx_perfln) | Performance review lines ‡ |
| [`LH_XXX_EDUCDEF`](#lh_xxx_educdef) | Training definitions ‡ |
| [`LH_XXX_EDUCPLAN`](#lh_xxx_educplan) | Training plan detail lines ‡ |
| [`LH_XXX_EDUCPRE`](#lh_xxx_educpre) | Training prerequisites ‡ |
| [`LH_XXX_EDUCREG`](#lh_xxx_educreg) | Training records ‡ |
| [`LH_XXX_PEREDUC`](#lh_xxx_pereduc) | Employee training records ‡ |
| [`LH_XXX_EDUCEVAL`](#lh_xxx_educeval) | Training evaluations ‡ |
| [`LH_XXX_INSTDEF`](#lh_xxx_instdef) | Instructor definitions ‡ |
| [`LH_XXX_EDUCPLC`](#lh_xxx_educplc) | Training location definitions ‡ |
| [`LH_XXX_EDUCREQ`](#lh_xxx_educreq) | Training requests ‡ |
| [`LH_XXX_EDUCQLF`](#lh_xxx_educqlf) | Qualifications linked to trainings ‡ |
| [`LH_XXX_REMINDER`](#lh_xxx_reminder) | Reminders ‡ |
| [`LH_XXX_FIXREG`](#lh_xxx_fixreg) | Fixed asset definitions ‡ |
| [`LH_XXX_EXPENSE`](#lh_xxx_expense) | Expense records ‡ |
| [`LH_XXX_SPECDAY`](#lh_xxx_specday) | Special day definitions ‡ |
| [`LH_XXX_APPRJ`](#lh_xxx_apprj) | Recruitment projects ‡ |
| [`LH_XXX_APPRJLN`](#lh_xxx_apprjln) | Recruitment project steps ‡ |
| [`LH_XXX_APNOTICE`](#lh_xxx_apnotice) | Application and announcement plans ‡ |
| [`LH_XXX_APPWORKS`](#lh_xxx_appworks) | Jobs applied for ‡ |
| [`LH_XXX_PERREQ`](#lh_xxx_perreq) | Open position requests ‡ |
| [`LH_XXX_APPRJREQ`](#lh_xxx_apprjreq) | Staffing needs of a recruitment project ‡ |
| [`LH_XXX_APPNOM`](#lh_xxx_appnom) | Applications to a project ‡ |
| [`LH_XXX_APPLET`](#lh_xxx_applet) | Saved letters ‡ |
| [`LH_XXX_GENINFO`](#lh_xxx_geninfo) | General information ‡ |
| [`LH_XXX_ERROR`](#lh_xxx_error) | Error records of maintenance operations ‡ |
| [`LH_XXX_EDUCREL`](#lh_xxx_educrel) | Training relations ‡ |
| [`LH_XXX_PERDDEF`](#lh_xxx_perddef) | Performance period definitions ‡ |
| [`LH_XXX_PERFGRD`](#lh_xxx_perfgrd) | Performance review grades ‡ |
| [`LH_XXX_FISERV`](#lh_xxx_fiserv) | Actual and nominal service periods ‡ |
| [`LH_XXX_PERAWARD`](#lh_xxx_peraward) | Employee awards and penalties ‡ |
| [`LH_XXX_PERPAY`](#lh_xxx_perpay) | Employee payment and deduction lines ‡ |
| [`LH_XXX_STAFFENT`](#lh_xxx_staffent) | Staff and position cards ‡ |
| [`LH_XXX_STAFHIST`](#lh_xxx_stafhist) | Staff and position history ‡ |
| [`LH_XXX_PERFTRGT`](#lh_xxx_perftrgt) | Performance target groups ‡ |
| [`LH_XXX_PNTLNDET`](#lh_xxx_pntlndet) | Timesheet difference detail lines ‡ |
| [`LH_XXX_DIFFCARD`](#lh_xxx_diffcard) | Adjustment (difference) cards ‡ |
| [`LH_XXX_JOBFAMLY`](#lh_xxx_jobfamly) | Job families ‡ |
| [`LH_XXX_JOBFAMLN`](#lh_xxx_jobfamln) | Job family members ‡ |
| [`LH_XXX_CARMATRX`](#lh_xxx_carmatrx) | Career matrix ‡ |
| [`LH_XXX_CPTRGLN`](#lh_xxx_cptrgln) | Career plan targets ‡ |
| [`LH_XXX_CPINTSLN`](#lh_xxx_cpintsln) | Initial competency levels in career plans ‡ |
| [`LH_XXX_CPEDUCLN`](#lh_xxx_cpeducln) | Development activities in career plans ‡ |
| [`LH_XXX_CPQLFLN`](#lh_xxx_cpqlfln) | Competency development in career plans ‡ |
| [`LH_XXX_CPINTLN`](#lh_xxx_cpintln) | Career plan interviews ‡ |
| [`LH_XXX_CARSUGS`](#lh_xxx_carsugs) | Career suggestions ‡ |
| [`LH_XXX_PERFSUM`](#lh_xxx_perfsum) | Performance summary ‡ |
| [`LH_XXX_ACTIVITY`](#lh_xxx_activity) | Activity definitions ‡ |
| [`LH_XXX_VACGROUP`](#lh_xxx_vacgroup) | Leave group definitions ‡ |
| [`LH_XXX_VACGRPLN`](#lh_xxx_vacgrpln) | Leave group lines ‡ |
| [`LH_XXX_CRITCGRP`](#lh_xxx_critcgrp) | Critical group definitions ‡ |
| [`LH_XXX_CRIGRPLN`](#lh_xxx_crigrpln) | Critical group lines ‡ |
| [`LH_XXX_TIMEPLAN`](#lh_xxx_timeplan) | Time planning records ‡ |
| [`LH_XXX_ACTPLNLN`](#lh_xxx_actplnln) | Leave and activity plan lines ‡ |
| [`LH_XXX_VACTRANS`](#lh_xxx_vactrans) | Leave carried over between years ‡ |
| [`LH_XXX_WORKDAYS`](#lh_xxx_workdays) | Working days ‡ |
| [`LH_XXX_EDUCFIRM`](#lh_xxx_educfirm) | Training institutions ‡ |
| [`LH_XXX_APPNTCLN`](#lh_xxx_appntcln) | Interview and test lines of job applications ‡ |
| [`LH_XXX_WORKCAL`](#lh_xxx_workcal) | Work calendars ‡ |
| [`LH_XXX_WORKCALLN`](#lh_xxx_workcalln) | Work calendar lines ‡ |
| [`LH_XXX_SIMINFO`](#lh_xxx_siminfo) | Comparable employee information ‡ |
| [`LH_XXX_PRJREG`](#lh_xxx_prjreg) | Project tracking records ‡ |
| [`LH_XXX_PRJPLNLN`](#lh_xxx_prjplnln) | Project activity lines ‡ |
| [`LH_XXX_RIGHTGRP`](#lh_xxx_rightgrp) | Authorization group definitions ‡ |
| [`LH_XXX_RIGHTGLN`](#lh_xxx_rightgln) | Authorization group lines ‡ |

## LH_XXX_PERSON

Employee records ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record number ‡ |
| `CODE` | varchar |  | Employee number ‡ |
| `NAME` | varchar |  | Name ‡ |
| `SURNAME` | varchar |  | Last name ‡ |
| `PREFIX` | - |  | Academic title ‡ |
| `TYP` | smallint |  | Employee status (1: Active, 2: Former employee, 3: Applicant) ‡ |
| `SEX` | smallint |  | Gender (1: Male, 2: Female) ‡ |
| `STATUS` | smallint |  | Marital status (1: Single, 2: Married, 3: Widowed) ‡ |
| `EDUCATION` | smallint |  | Education level; codes may differ by version ‡ |
| `BIRTHDATE` | datetime |  | Date of birth ‡ |
| `INDATE` | datetime |  | Hire date ‡ |
| `FIRMINDATE` | datetime |  | Date of joining the company ‡ |
| `OUTDATE` | datetime |  | Termination date ‡ |
| `FIRMNR` | smallint |  | Company number ‡ |
| `DEPTNR` | smallint |  | Department number ‡ |
| `UNITNR` | smallint |  | Unit number ‡ |
| `SSKNO` | varchar |  | Social security number ‡ |
| `TTFNO` | varchar |  | Turkish national ID number ‡ |
| `LOCNR` | smallint |  | Division number ‡ |
| `MIDNAME` | varchar |  | Middle name ‡ |
| `TITLE` | varchar |  | Title ‡ |
| `APPDATE` | datetime |  | Application date ‡ |
| `SPECODE` | - |  | Special code ‡ |
| `SPECIALCODE` | - |  | Second special code ‡ |

## LH_XXX_PNTCARD

Timesheet cards: payroll result of an employee for one period ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record number ‡ |
| `PERREF` | int |  | Linked employee record (PERSON.LREF) ‡ |
| `PERNAME` | - |  | Employee's full name ‡ |
| `FIRMNR` | smallint |  | Company number ‡ |
| `LOCNR` | smallint |  | Division number ‡ |
| `PERDBEG` | datetime |  | Start date of the payroll period ‡ |
| `MNR` | - |  | Payroll month ‡ |
| `ACTDATE` | datetime |  | Termination date ‡ |
| `SSKMDAYREASON` | - |  | Reason for missing social security days ‡ |
| `WAGE_WAGE` | - |  | Wage ‡ |
| `WAGE_CLCTYPE` | smallint |  | Wage type (1: Net, 2: Gross) ‡ |
| `BALN_GROSSWAGE` | - |  | Gross wage ‡ |
| `BALN_DAYGROSSWAGE` | - |  | Daily gross wage ‡ |
| `BALN_HOURGROSSWAGE` | - |  | Hourly gross wage ‡ |
| `BALN_WORKS_PTD` | - |  | Regular working time earnings of the period ‡ |
| `BALN_ADDWORKS_PTD` | - |  | Overtime total of the period ‡ |
| `BALN_ADDPAYMS_PTD` | - |  | Additional payments total of the period ‡ |
| `BALN_PAYMENTS_PTD` | - |  | Total gross earnings of the period ‡ |
| `BALN_SSKNDAY_PTD` | - |  | Social security days of the period ‡ |
| `BALN_SSKNBASE_PTD` | - |  | Social security base of the period ‡ |
| `BALN_SSKNBASEWG_PTD` | - |  | Part of the social security base that comes from wages ‡ |
| `BALN_SSKNBASEAP_PTD` | - |  | Part of the social security base that comes from additional payments ‡ |
| `BALN_SSKNONTRNSAP_PTD` | - |  | Additional payments not carried over to the next month ‡ |
| `BALN_SSKABASE_PTD` | - |  | Work accident insurance base ‡ |
| `BALN_SSKADAY_PTD` | - |  | Work accident insurance days ‡ |
| `BALN_SSKAPRMDIFF` | - |  | Employee accident premium paid by the employer ‡ |
| `BALN_SSKPRIMGOV` | - |  | Premium discount under Law 5510 paid by the Treasury ‡ |
| `BALN_SSKPRIMGOVDEPLAW` | - |  | Premium discount under the incentive law ‡ |
| `BALN_SSKPRIMUNEMP` | - |  | Disabled employee premium discount under Law 4857 ‡ |
| `BALN_TTFEXCLTOT` | - |  | Total social security base of the payroll ‡ |
| `BALN_TAXNBASE_PTD` | - |  | Income tax base of the period ‡ |
| `BALN_TAXNBASE_YTD` | - |  | Year-to-date income tax base ‡ |
| `BALN_TAXNORM` | - |  | Income tax (before the minimum living allowance) ‡ |
| `BALN_TAXNORM_YTD` | - |  | Year-to-date income tax ‡ |
| `BALN_TAXFIX` | - |  | Fixed income tax ‡ |
| `BALN_TAXDISC_PTD` | - |  | Employee deductions subtracted from the tax base ‡ |
| `BALN_MINWAGEDISC` | - |  | Minimum living allowance ‡ |
| `BALN_MINWAGEDISC_PTD` | - |  | Minimum living allowance of the period ‡ |
| `BALN_STAMP` | - |  | Stamp tax ‡ |
| `BALN_STAMPBASE_PTD` | - |  | Stamp tax base of the period ‡ |
| `BALN_LAWDEDUCTS_PTD` | - |  | Statutory deductions of the period ‡ |
| `BALN_ADDDDCTEPLE_PTD` | - |  | Additional deductions of the period (employee) ‡ |
| `BALN_SECEPLE_PTD` | - |  | Employee share of social security contributions ‡ |
| `BALN_SECEPLR_PTD` | - |  | Employer share of social security contributions ‡ |
| `BALN_AUTOINDPEND_PTD` | - |  | Mandatory private pension deduction ‡ |
| `BALN_ROUNDDIFF_PTD` | - |  | Rounding difference ‡ |
| `BALN_NETWAGE` | - |  | Net entitlement ‡ |
| `BALN_NETDESERVE` | - |  | Net amount payable ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_PNTLINE

Timesheet lines: working time, additional payments, deductions and statutory deductions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PREF` | int |  | Linked timesheet card (PNTCARD.LREF) ‡ |
| `PERREF` | int |  | Linked employee record (PERSON.LREF) ‡ |
| `PERDBEG` | datetime |  | Start date of the payroll period ‡ |
| `TYP` | smallint |  | Line type (0: Totals, 1: Regular time, 2: Overtime, 4: Additional payment, 5: Additional deduction, 6: Statutory deduction) ‡ |
| `NR` | smallint |  | Item number within the type (regular time 1: Normal day, 2: Weekly holiday, 3: Public holiday, 6: Unpaid leave, 7: Sick leave; statutory deduction 4, 5, 7: Social security, 6: Unemployment, 41-44: Income tax) ‡ |
| `DAY_` | - |  | Day ‡ |
| `HOUR_` | - |  | Time ‡ |
| `GROSSAM` | - |  | Gross amount ‡ |
| `NETAM` | - |  | Net amount; employee share for statutory deductions ‡ |
| `TAXEXCL` | - |  | Employer share for statutory deductions ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PREF` | [`LH_XXX_PNTCARD`](#lh_xxx_pntcard) |  |
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_ASSIGN

Employee position and wage assignments ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERREF` | int |  | Linked employee record (PERSON.LREF) ‡ |
| `TITLE` | varchar |  | Job title ‡ |
| `WAGE_WAGE` | - |  | Wage amount ‡ |
| `WAGE_CLCTYPE` | smallint |  | Wage type (1: Net, 2: Gross) ‡ |
| `ENDDATE` | datetime |  | End date of the assignment; empty for the current one ‡ |
| `MWDISCREF` | - |  | Link to the minimum living allowance definition ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_PERFIN

Employee financial information (bank, IBAN, social security status) ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERREF` | int |  | Linked employee record (PERSON.LREF) ‡ |
| `IBANNO` | varchar |  | IBAN ‡ |
| `SSKSTATUS` | - |  | Social security status (1: Normal, 2: Retired) ‡ |
| `EXPCENTER` | - |  | Cost center ‡ |
| `PRJREF` | int |  | Project link ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_PERIDINF

Employee identity card information ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record number ‡ |
| `IDTCNO` | varchar |  | Turkish national ID number ‡ |
| `DADDY` | - |  | Father's name ‡ |
| `MUMMY` | - |  | Mother's name ‡ |
| `BIRTHPLACE` | - |  | Place of birth ‡ |
| `BIRTHDATE` | datetime |  | Date of birth ‡ |
| `BLOODGROUP` | - |  | Blood group (1: 0 Rh+, 2: 0 Rh-, 3: A Rh+, 4: A Rh-, 5: B Rh+, 6: B Rh-, 7: AB Rh+, 8: AB Rh-) ‡ |
| `SERIALNO` | - |  | Identity card series ‡ |
| `NO_` | - |  | Identity card number ‡ |
| `CITY` | - |  | Province of registration ‡ |
| `TOWN` | - |  | District of registration ‡ |
| `VILLAGE` | - |  | Village or neighborhood of registration ‡ |
| `BOOK` | - |  | Volume number ‡ |
| `PAGE` | - |  | Page number ‡ |
| `ROW_` | - |  | Register row number ‡ |
| `GIVENPLACE` | - |  | Place of issue ‡ |
| `GIVENREASON` | - |  | Reason for issue ‡ |
| `GIVENDATE` | datetime |  | Date of issue ‡ |
| `NATIONALITY` | - |  | Nationality ‡ |
| `MILTSTATUS` | - |  | Military service status (1: Deferred, 2: Discharged, 3: Exempt) ‡ |
| `MILTTERMDATE` | datetime |  | Date of military discharge ‡ |
| `DRIVINGCLASS` | - |  | Driving license class ‡ |
| `PROFESSION` | - |  | Profession ‡ |

## LH_XXX_FAMILY

Employee family members ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record number ‡ |
| `PERREF` | int |  | Linked employee record (PERSON.LREF) ‡ |
| `RELATION` | smallint |  | Relationship (0: The employee) ‡ |
| `IDREF` | int |  | Identity information record (PERIDINF.LREF) ‡ |
| `LDATA` | - |  | Photo ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |
| `IDREF` | [`LH_XXX_PERIDINF`](#lh_xxx_peridinf) |  |

## LH_XXX_CONTACT

Contact information (address, phone) ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CARDREF` | int |  | Linked family member record (FAMILY.LREF) ‡ |
| `TYP` | smallint |  | Contact type (1: Address, 2: Home phone, 3: Mobile phone) ‡ |
| `EXP1` | - |  | Address text or phone number ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LH_XXX_FAMILY`](#lh_xxx_family) |  |

## LH_XXX_ROLLPAR

Payroll parameters ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IBANNO` | varchar |  | IBAN of the company ‡ |

## LH_XXX_LAWPAR

Legal parameters (statutory rates and amounts by validity period) ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BEGDATE` | datetime |  | Start of validity ‡ |
| `ENDDATE` | datetime |  | End of validity; may be empty for the current record ‡ |

## LH_XXX_TYPEDEF

Type definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record number ‡ |
| `TYP` | smallint |  | Definition type ‡ |
| `NR` | smallint |  | Number within the type ‡ |
| `EXP` | - |  | Description ‡ |
| `DESC_` | - |  | Additional description ‡ |
| `STATIC` | - |  | Built-in definition flag ‡ |
| `NETFLAG` | - |  | Net flag ‡ |

## LH_XXX_LAWCHG

Changes in the laws and incentives that apply to an employee ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERREF` | int |  | Linked employee record (PERSON.LREF) ‡ |
| `SSKDISCLAW` | - |  | Social security incentive law; 0 means none ‡ |
| `ENDDATE` | datetime |  | End date; empty for the current record ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |

## LH_XXX_QUALFDEF

Qualification definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record number ‡ |
| `CODE` | varchar |  | Qualification code ‡ |
| `NAME` | varchar |  | Qualification name ‡ |

## LH_XXX_EDOCMLIST

Employee list of the withholding and social security declaration ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record number ‡ |
| `FIRMNR` | smallint |  | Company number ‡ |
| `LOCNR` | smallint |  | Division number ‡ |
| `PNTYEAR` | - |  | Payroll year ‡ |
| `PNTMONTH` | - |  | Payroll month ‡ |
| `DOCREASON` | - |  | Nature of the document (original or additional) ‡ |
| `SSKDOCTYP` | - |  | Social security document type ‡ |
| `SSKDISCLAW` | - |  | Social security incentive law ‡ |
| `IDTCNO` | varchar |  | Turkish national ID number ‡ |
| `SSKNO` | varchar |  | Social security number ‡ |
| `NAME` | varchar |  | Name ‡ |
| `SURNAME` | varchar |  | Last name ‡ |
| `TOTSSKNDAY` | - |  | Social security days ‡ |
| `TOTSSKNBASE_WG` | - |  | Social security base from wages ‡ |
| `TOTSSKNBASE_AP` | - |  | Social security base from additional payments ‡ |
| `INDAY` | - |  | Day of hire ‡ |
| `INMONTH` | - |  | Month of hire ‡ |
| `OUTDAY` | - |  | Day of termination ‡ |
| `OUTMONTH` | - |  | Month of termination ‡ |
| `OUTREASON` | - |  | Reason for termination ‡ |
| `SGKMDAYCOUNT` | - |  | Number of missing days ‡ |
| `SSKMDAYREASON` | - |  | Reason for missing social security days ‡ |
| `JOBCODE` | - |  | Occupation code ‡ |
| `CITYCODE` | - |  | Province code ‡ |
| `EMPLOYERNUMBER` | - |  | Subcontractor number * |
| `MINWAGEDISC` | - |  | Minimum living allowance ‡ |
| `TAXNBASE` | - |  | Income tax base ‡ |
| `TAXDISC` | - |  | Income tax withheld ‡ |

## LH_XXX_UNIONDEF

Trade union definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IBANNO` | varchar |  | IBAN of the trade union ‡ |

## LH_XXX_PAYELEM

General working parameters ‡

## LH_XXX_FIRMPAR

Company working parameters ‡

## LH_XXX_WORKFLAG

Links of working time types ‡

## LH_XXX_USERTAB

User and legal parameter tables ‡

## LH_XXX_DEFAULT

Default value definitions ‡

## LH_XXX_QCODE

User-defined codes ‡

## LH_XXX_PERHIST

Employee record history ‡

## LH_XXX_PEREXPR

Employee work experience ‡

## LH_XXX_PWORKFLG

Employee payment and deduction links ‡

## LH_XXX_HEALTH

Health records ‡

## LH_XXX_RELATION

Employee relationships ‡

## LH_XXX_TRANS

TTF lines ‡

## LH_XXX_PERJOBD

Employee job descriptions ‡

## LH_XXX_PERQUALF

Employee qualifications ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `POINT` | float |  | Current level of the employee ‡ |
| `PARM1` | float |  | Current reading level ‡ |
| `PARM2` | float |  | Current writing level ‡ |
| `PARM3` | float |  | Current speaking level ‡ |

## LH_XXX_PERFIXR

Fixed assets given to employees ‡

## LH_XXX_PERSPECD

Employee special days ‡

## LH_XXX_PNTTEMP

Timesheet calculation templates ‡

## LH_XXX_PNTDEFS

Timesheet defaults ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIRMNR` | smallint |  | Company number ‡ |
| `DATE_` | datetime |  | Date of the defaults ‡ |
| `CODE` | varchar |  | Defaults code ‡ |
| `EXP` | varchar |  | Description ‡ |
| `CURRDATEOP` | smallint |  | How the exchange rate date is chosen ‡ |
| `ACTIVE` | smallint |  | Whether it is in use ‡ |

## LH_XXX_PDEFLINE

Timesheet default lines ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TYP` | smallint |  | Timesheet parameter type ‡ |
| `NR` | smallint |  | Parameter number ‡ |
| `INCLUDE` | smallint |  | Whether it is included in the calculation ‡ |
| `CLCTYPE` | smallint |  | Calculation method ‡ |
| `OPTYPE` | smallint |  | Payment type ‡ |
| `AMOUNT` | varchar |  | Amount formula ‡ |
| `COEFF` | varchar |  | Coefficient formula ‡ |
| `DAY_` | varchar |  | Day formula ‡ |
| `HOUR_` | varchar |  | Hour formula ‡ |
| `BOSSPAY` | varchar |  | Employer share formula ‡ |

## LH_XXX_PAYPERD

Payroll periods ‡

## LH_XXX_PERDPAYM

Period payments ‡

## LH_XXX_LOANDEF

Loan definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | varchar |  | Loan definition code ‡ |

## LH_XXX_PERLOAN

Employee loan tracking records ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIRMNR` | smallint |  | Company number ‡ |
| `DEPTNR` | smallint |  | Department number ‡ |
| `LOCNR` | smallint |  | Division number ‡ |
| `DUEDATE` | datetime |  | Due date ‡ |
| `PAYTYPE` | smallint |  | Payment type ‡ |
| `DEBIT` | float |  | Debit amount ‡ |
| `CURRTYPE` | smallint |  | Currency type ‡ |
| `NOTENUM` | smallint |  | Number of installments ‡ |
| `NOTEAMOUNT` | float |  | Instalment amount ‡ |
| `REQAMOUNT` | float |  | Requested amount ‡ |
| `APPAMOUNT` | float |  | Approved amount ‡ |
| `STATUS` | smallint |  | Loan status ‡ |

## LH_XXX_JOBDESC

Job descriptions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | varchar |  | Job description code ‡ |
| `NAME` | varchar |  | Job description name ‡ |
| `EXP` | varchar |  | Description ‡ |
| `TYP` | smallint |  | Job description type ‡ |

## LH_XXX_JOBDLINE

Job description lines ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRTYP` | smallint |  | List the line belongs to ‡ |
| `TYP` | smallint |  | Qualification type ‡ |
| `GROUP_` | varchar |  | Qualification group ‡ |
| `POINT` | float |  | Expected qualification value ‡ |
| `WEIGHT` | float |  | Weight in the evaluation ‡ |
| `PERFWEIGHT` | float |  | Weight in performance ‡ |
| `IMPORTANT` | smallint |  | Importance of the qualification ‡ |
| `RISC` | float |  | Risk value ‡ |
| `FREQ` | smallint |  | Number of recurrences ‡ |
| `PERFNOTE` | smallint |  | Full score ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_POSJOBDL

Job descriptions of positions ‡

## LH_XXX_RANKDEF

Grade and step definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | varchar |  | Grade and step code ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_STAFF

Staff position definitions ‡

## LH_XXX_CARPLANS

Career plans ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | varchar |  | Career plan code ‡ |
| `EXP` | varchar |  | Description ‡ |
| `STATUS` | smallint |  | Plan status ‡ |
| `VALID` | smallint |  | Whether the plan is valid ‡ |

## LH_XXX_PERFDEF

Performance definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TYP` | smallint |  | Definition type: criterion or award ‡ |
| `CODE` | varchar |  | Definition code ‡ |
| `NAME` | varchar |  | Definition name ‡ |
| `GRPCODE` | varchar |  | Group code ‡ |
| `GRADETYPE` | smallint |  | Evaluation type ‡ |
| `VALIDDATE` | datetime |  | Validity date ‡ |
| `EXP1` | varchar |  | Description ‡ |

## LH_XXX_PERFPERD

Periodic performance reviews ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD1` | datetime |  | Period start date ‡ |
| `PERIOD2` | datetime |  | Period end date ‡ |
| `EVALDATE` | datetime |  | Evaluation date ‡ |
| `RESULT` | float |  | Overall performance score ‡ |
| `RESULTH` | float |  | Target evaluation result ‡ |
| `RESULTY` | float |  | Competency evaluation result ‡ |
| `RESULTG` | float |  | Duty and responsibility result ‡ |
| `MODRESULT` | float |  | Adjusted overall score ‡ |
| `STATUS` | smallint |  | Evaluation status ‡ |
| `AWARDSTAT` | smallint |  | Award or penalty status ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_PERFLN

Performance review lines ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EVALDATE` | datetime |  | Evaluation date ‡ |
| `GROUP_` | varchar |  | Evaluation group ‡ |
| `RESULT` | float |  | Evaluation result ‡ |
| `SUCCRATE` | float |  | Success rate ‡ |
| `WEIGHT` | smallint |  | Weight within the period ‡ |
| `TARGET` | float |  | Target value ‡ |
| `VALUE_` | float |  | Achieved value ‡ |
| `CURRENT_` | float |  | Current level ‡ |
| `EXPECT` | float |  | Expected level ‡ |
| `STATUS` | smallint |  | Evaluation status ‡ |
| `APPROVAL` | smallint |  | Approval status ‡ |
| `AWARDSTAT` | smallint |  | Award or penalty status ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_EDUCDEF

Training definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | varchar |  | Training definition code ‡ |
| `NAME` | varchar |  | Training name ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_EDUCPLAN

Training plan detail lines ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LNNR` | smallint |  | Plan line number ‡ |
| `TYP` | smallint |  | Line type: definition or record ‡ |
| `DAYTIME` | smallint |  | Training day ‡ |
| `ELAPSEDTIME` | smallint |  | Training duration ‡ |
| `TIMETYPE` | smallint |  | Duration unit ‡ |
| `STARTHOUR` | int |  | Start hour ‡ |
| `ENDHOUR` | int |  | End hour ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_EDUCPRE

Training prerequisites ‡

## LH_XXX_EDUCREG

Training records ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | varchar |  | Training record code ‡ |
| `BEGDATE` | datetime |  | Training start date ‡ |
| `STATUS` | smallint |  | Training status ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_PEREDUC

Employee training records ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BEGDATE` | datetime |  | Training start date ‡ |
| `GRADE` | smallint |  | Grade the employee received ‡ |
| `ATTENDTYPE` | smallint |  | Attendance type ‡ |
| `EDUCSTATUS` | smallint |  | Training attendance status ‡ |
| `EXAMSTATUS` | smallint |  | Exam attendance status ‡ |
| `RESULT` | smallint |  | Training result ‡ |
| `STATUS` | smallint |  | Record status ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_EDUCEVAL

Training evaluations ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TYP` | smallint |  | Line type ‡ |
| `BEGDATE` | datetime |  | Record start date ‡ |
| `GRADE` | smallint |  | Overall grade ‡ |
| `TOTDAYS` | float |  | Total working days ‡ |
| `TOTHOURS` | float |  | Total working hours ‡ |
| `TOTAL` | float |  | Total working fee ‡ |
| `CURRTYPE` | smallint |  | Currency type ‡ |
| `COSTTYPE` | smallint |  | Fee type ‡ |
| `STATUSTYPE` | smallint |  | Actual or planned record ‡ |
| `NOTES1` | varchar |  | Comment ‡ |

## LH_XXX_INSTDEF

Instructor definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | varchar |  | Instructor code ‡ |
| `NAME` | varchar |  | Instructor first name ‡ |
| `SURNAME` | varchar |  | Instructor surname ‡ |

## LH_XXX_EDUCPLC

Training location definitions ‡

## LH_XXX_EDUCREQ

Training requests ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRIORITY` | smallint |  | Priority of the request ‡ |
| `APPROVE` | smallint |  | Approval status ‡ |
| `STATUS` | smallint |  | Request status ‡ |
| `SOURCE` | smallint |  | Reason for the request ‡ |
| `BEGDATE` | datetime |  | Planned start date ‡ |
| `ENDDATE` | datetime |  | Planned end date ‡ |

## LH_XXX_EDUCQLF

Qualifications linked to trainings ‡

## LH_XXX_REMINDER

Reminders ‡

## LH_XXX_FIXREG

Fixed asset definitions ‡

## LH_XXX_EXPENSE

Expense records ‡

## LH_XXX_SPECDAY

Special day definitions ‡

## LH_XXX_APPRJ

Recruitment projects ‡

## LH_XXX_APPRJLN

Recruitment project steps ‡

## LH_XXX_APNOTICE

Application and announcement plans ‡

## LH_XXX_APPWORKS

Jobs applied for ‡

## LH_XXX_PERREQ

Open position requests ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIRMNR` | smallint |  | Company number ‡ |
| `CODE` | varchar |  | Open position code ‡ |
| `REQNUM` | smallint |  | Number of people requested ‡ |
| `PRJNUM` | smallint |  | Number of people assigned to the project ‡ |
| `WORKINNUM` | smallint |  | Number of people hired ‡ |
| `EVALDATE` | datetime |  | Operation date ‡ |
| `STATUS` | smallint |  | Request status ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_APPRJREQ

Staffing needs of a recruitment project ‡

## LH_XXX_APPNOM

Applications to a project ‡

## LH_XXX_APPLET

Saved letters ‡

## LH_XXX_GENINFO

General information ‡

## LH_XXX_ERROR

Error records of maintenance operations ‡

## LH_XXX_EDUCREL

Training relations ‡

## LH_XXX_PERDDEF

Performance period definitions ‡

## LH_XXX_PERFGRD

Performance review grades ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIRSTRANGE` | float |  | Lower bound of the range ‡ |
| `LASTRANGE` | float |  | Upper bound of the range ‡ |
| `GRADE` | varchar |  | Grade value ‡ |
| `GRADEDEF` | varchar |  | Grade definition ‡ |
| `POINT` | float |  | Points ‡ |
| `FORMULA1` | varchar |  | Amount or formula ‡ |

## LH_XXX_FISERV

Actual and nominal service periods ‡

## LH_XXX_PERAWARD

Employee awards and penalties ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | varchar |  | Award or penalty code ‡ |
| `NAME` | varchar |  | Award or penalty name ‡ |

## LH_XXX_PERPAY

Employee payment and deduction lines ‡

## LH_XXX_STAFFENT

Staff and position cards ‡

## LH_XXX_STAFHIST

Staff and position history ‡

## LH_XXX_PERFTRGT

Performance target groups ‡

## LH_XXX_PNTLNDET

Timesheet difference detail lines ‡

## LH_XXX_DIFFCARD

Adjustment (difference) cards ‡

## LH_XXX_JOBFAMLY

Job families ‡

## LH_XXX_JOBFAMLN

Job family members ‡

## LH_XXX_CARMATRX

Career matrix ‡

## LH_XXX_CPTRGLN

Career plan targets ‡

## LH_XXX_CPINTSLN

Initial competency levels in career plans ‡

## LH_XXX_CPEDUCLN

Development activities in career plans ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACTDESC` | varchar |  | Activity description ‡ |
| `PLANNEDDATE` | datetime |  | Planned date ‡ |
| `ACTEDUCSTAT` | smallint |  | Activity status ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_CPQLFLN

Competency development in career plans ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRGPOINT` | float |  | Target level ‡ |
| `REALPOINT` | float |  | Achieved level ‡ |
| `TRGRDPOINT` | float |  | Target reading level ‡ |
| `TRGWRPOINT` | float |  | Target writing level ‡ |
| `TRGSPPOINT` | float |  | Target speaking level ‡ |
| `REALRDPOINT` | float |  | Achieved reading level ‡ |
| `REALWRPOINT` | float |  | Achieved writing level ‡ |
| `REALSPPOINT` | float |  | Achieved speaking level ‡ |

## LH_XXX_CPINTLN

Career plan interviews ‡

## LH_XXX_CARSUGS

Career suggestions ‡

## LH_XXX_PERFSUM

Performance summary ‡

## LH_XXX_ACTIVITY

Activity definitions ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record number ‡ |
| `EXP` | - |  | Activity name, such as "Yıllık izin" (annual leave) ‡ |

## LH_XXX_VACGROUP

Leave group definitions ‡

## LH_XXX_VACGRPLN

Leave group lines ‡

## LH_XXX_CRITCGRP

Critical group definitions ‡

## LH_XXX_CRIGRPLN

Critical group lines ‡

## LH_XXX_TIMEPLAN

Time planning records ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLANDATE` | datetime |  | Planning date ‡ |
| `STATUS` | smallint |  | Plan status ‡ |
| `EXP` | varchar |  | Description ‡ |

## LH_XXX_ACTPLNLN

Leave and activity plan lines ‡

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERREF` | int |  | Linked employee record (PERSON.LREF) ‡ |
| `ACTIVITYREF` | int |  | Activity record (ACTIVITY.LREF) ‡ |
| `PERIOD` | - |  | Duration in days ‡ |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](#lh_xxx_person) |  |
| `ACTIVITYREF` | [`LH_XXX_ACTIVITY`](#lh_xxx_activity) |  |

## LH_XXX_VACTRANS

Leave carried over between years ‡

## LH_XXX_WORKDAYS

Working days ‡

## LH_XXX_EDUCFIRM

Training institutions ‡

## LH_XXX_APPNTCLN

Interview and test lines of job applications ‡

## LH_XXX_WORKCAL

Work calendars ‡

## LH_XXX_WORKCALLN

Work calendar lines ‡

## LH_XXX_SIMINFO

Comparable employee information ‡

## LH_XXX_PRJREG

Project tracking records ‡

## LH_XXX_PRJPLNLN

Project activity lines ‡

## LH_XXX_RIGHTGRP

Authorization group definitions ‡

## LH_XXX_RIGHTGLN

Authorization group lines ‡
