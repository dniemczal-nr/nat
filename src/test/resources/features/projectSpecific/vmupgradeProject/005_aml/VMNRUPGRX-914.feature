#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-914" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-914
@aml_regression
@aml_regression_set_01
@jc_testing
@full_regression

Feature: [VMNRUPGRX-914] - Test Cases Summary For New Fields to be added on Search All Cases screens(Request1).

  Background:
    Given I open NetReveal Environment

    # Verification from #step3 and negative testing from #step4 needs to be done manually

  Scenario Outline: Verify existence of fields and values at Search All Alerts, AML - Suspicious Activity
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I click element by id: "VMEIM_SearchOtherAttributes"
    Then I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE                                                                                                |
      | LEGISLATION         | Adult Support and Protection (Scotland) Act 2007                                                     |
      | LEGISLATION         | Adults with Incapacity (Scotland) Act 2000                                                           |
      | LEGISLATION         | Anti-Terrorism, Crime and Security Act 2001                                                          |
      | LEGISLATION         | Consumer Rights Act 2015                                                                             |
      | LEGISLATION         | Council Tax Reduction Scheme Regulations 2013                                                        |
      | LEGISLATION         | Counter Terrorism Act 2008                                                                           |
      | LEGISLATION         | Counter-Terrorism and Sentencing Act 2021                                                            |
      | LEGISLATION         | Crime & Courts Act 2013                                                                              |
      | LEGISLATION         | Criminal Finance Act 2017                                                                            |
      | LEGISLATION         | Criminal Justice (European Investigation Order) Regulations 2017                                     |
      | LEGISLATION         | Criminal Justice Act 1987                                                                            |
      | LEGISLATION         | Criminal Law (Consolidation) (Scotland) Act 1995                                                     |
      | LEGISLATION         | Criminal Procedure (Scotland) Act 1995                                                               |
      | LEGISLATION         | Drug Trafficking Act 1994                                                                            |
      | LEGISLATION         | Environmental Protection Act 1990                                                                    |
      | LEGISLATION         | Financial Services & Markets Act 2000                                                                |
      | LEGISLATION         | Mental Capacity Act 2005                                                                             |
      | LEGISLATION         | Modern Slavery Act 2015                                                                              |
      | LEGISLATION         | National Crime Agency (NCA) notices                                                                  |
      | LEGISLATION         | Nationality, Immigration and Asylum Act 2002                                                         |
      | LEGISLATION         | Office of the Public Guardian Notices                                                                |
      | LEGISLATION         | Pension Schemes Act 2021                                                                             |
      | LEGISLATION         | Police and Criminal Evidence Act 1984                                                                |
      | LEGISLATION         | Prevention of Social Housing Fraud (Power to Require Information) (England) Regulations 2014         |
      | LEGISLATION         | Proceeds of Crime Act (POCA) 2002                                                                    |
      | LEGISLATION         | Schedule 1 of The Armed Forces (Powers of Stop and Search, Search, Seizure and Retention) Order 2009 |
      | LEGISLATION         | Schedule 36 of the Finance Act 2008                                                                  |
      | LEGISLATION         | Social Security Fraud Act 2001                                                                       |
      | LEGISLATION         | Taxes Management Act 1970                                                                            |
      | LEGISLATION         | UK Borders Act 2007                                                                                  |
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE                                        |
      | ORDER_TYPE          | Production Order                             |
      | ORDER_TYPE          | Account Monitoring Order                     |
      | ORDER_TYPE          | Customer Information Order                   |
      | ORDER_TYPE          | Disclosure Order                             |
      | ORDER_TYPE          | Confiscation Order                           |
      | ORDER_TYPE          | Restraint Order                              |
      | ORDER_TYPE          | Account Freezing Order (POCA amended by CFA) |
      | ORDER_TYPE          | Unexplained Wealth Order                     |
    And I see only the following value-label pairs in dropdown field
      | DROPDOWN FIELD NAME | VALUE      | LABEL                                              |
      | VMCASE_REASON       | REASON001  | AML enquiry from financial institution             |
      | VMCASE_REASON       | REASON002  | Activity not consistent with CDD/KYC               |
      | VMCASE_REASON       | REASON005  | Adverse media coverage - fiscal crime              |
      | VMCASE_REASON       | REASON006  | Benefit fraud suspected                            |
      | VMCASE_REASON       | REASON007  | Cash activity                                      |
      | VMCASE_REASON       | REASON008  | Customer behaviour suspicious                      |
      | VMCASE_REASON       | REASON010  | DAML required (high risk mortgage)                 |
      | VMCASE_REASON       | REASON009  | Declined application/facility                      |
      | VMCASE_REASON       | LOREASON01 | Exhibit labels/authentication certificate          |
      | VMCASE_REASON       | REASON012  | Failure to respond to CDD/EDD refresh              |
      | VMCASE_REASON       | REASON013  | Fraud activity                                     |
      | VMCASE_REASON       | REASON014  | Fraud ring/Organised Crime Group                   |
      | VMCASE_REASON       | LOREASON02 | Freeze assets                                      |
      | VMCASE_REASON       | LOREASON03 | Further request for information                    |
      | VMCASE_REASON       | REASON015  | High level/Suspect gambling activity               |
      | VMCASE_REASON       | REASON016  | High risk country gifted deposit                   |
      | VMCASE_REASON       | REASON018  | LEA Contact/Investigation                          |
      | VMCASE_REASON       | REASON019  | Link to suspected criminal                         |
      | VMCASE_REASON       | REASON020  | Modern Slavery/Human Trafficking concerns          |
      | VMCASE_REASON       | LOREASON04 | Monitor account/s                                  |
      | VMCASE_REASON       | LOREASON05 | New request for information                        |
      | VMCASE_REASON       | REASON021  | Other - see notes                                  |
      | VMCASE_REASON       | REASON022  | Post Office activity                               |
      | VMCASE_REASON       | REASON023  | Previously reported subject - continued suspicions |
      | VMCASE_REASON       | REASON024  | Suspected breach of Sanctions                      |
      | VMCASE_REASON       | REASON025  | Suspected illegal lottery/raffle                   |
      | VMCASE_REASON       | REASON026  | Suspected vulnerable customer                      |
      | VMCASE_REASON       | REASON003  | Suspicious activity on a dormant account           |
      | VMCASE_REASON       | REASON004  | Suspicious activity on a minor's account           |
      | VMCASE_REASON       | REASON017  | Suspicious/High Risk international transactions    |
      | VMCASE_REASON       | REASON027  | Tax evasion suspected                              |
      | VMCASE_REASON       | REASON028  | Third party activity                               |
      | VMCASE_REASON       | REASON029  | Transacting with high/extreme/sanction country     |
      | VMCASE_REASON       | REASON011  | Turnover/transactional activity outside KYC/CDD    |
      | VMCASE_REASON       | REASON030  | VAT/carousel fraud                                 |
      | VMCASE_REASON       | LOREASON06 | Witness statement                                  |
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE                                                                                                                                   |
      | NCA_GLOSSARY_CODES  | XXCVDXX - Relating to any suspicious activity connected to COVID-19                                                                     |
      | NCA_GLOSSARY_CODES  | XXD7XX - International PEPs                                                                                                             |
      | NCA_GLOSSARY_CODES  | XXD8XX - Domestic PEPs                                                                                                                  |
      | NCA_GLOSSARY_CODES  | XXD9XX - Bribery and corruption                                                                                                         |
      | NCA_GLOSSARY_CODES  | XXDRUXX - Illegal supply of drugs                                                                                                       |
      | NCA_GLOSSARY_CODES  | XXF1XX - Proceeds from benefit fraud                                                                                                    |
      | NCA_GLOSSARY_CODES  | XXF2XX - Excise evasion (duty on alcohol, tobacco, fuel etc.)                                                                           |
      | NCA_GLOSSARY_CODES  | XXF3XX - Corporate tax evasion (tax evasion by businesses, corporations)                                                                |
      | NCA_GLOSSARY_CODES  | XXF4XX - Personal tax evasion (tax evasion by individuals e.g. income tax)                                                              |
      | NCA_GLOSSARY_CODES  | XXF5XX - VAT fraud e.g. carousel - Missing Trader Intra-Community (MTIC) Fraud                                                          |
      | NCA_GLOSSARY_CODES  | XXF9XX - Frauds against private sector                                                                                                  |
      | NCA_GLOSSARY_CODES  | XXFIREXX - Firearms                                                                                                                     |
      | NCA_GLOSSARY_CODES  | XXGPSXX - Relating to suspected fraudulent use of Government Priority Schemes established as a result of COVID-19                       |
      | NCA_GLOSSARY_CODES  | XXGVTXX - Request for a defence under POCA for 3,000 pounds sterling or less                                                            |
      | NCA_GLOSSARY_CODES  | XXILTXX - Illegal lotteries - operating or facilitating illegal lotteries                                                               |
      | NCA_GLOSSARY_CODES  | XXMLTMXX - Money laundering through markets                                                                                             |
      | NCA_GLOSSARY_CODES  | XXMSHTXX - Modern slavery and human trafficking                                                                                         |
      | NCA_GLOSSARY_CODES  | XXOICXX - Organised immigration crime                                                                                                   |
      | NCA_GLOSSARY_CODES  | XXPCPXX - Counter-proliferation                                                                                                         |
      | NCA_GLOSSARY_CODES  | XXPRFXX - Rel. to person(s) providing prof. services or specialist knowledge that wittingly or unwittingly facilitates money laundering |
      | NCA_GLOSSARY_CODES  | XXPROPXX - Relates to purchases and rental of real estate property                                                                      |
      | NCA_GLOSSARY_CODES  | XXS99XX - Request for a defence under POCA                                                                                              |
      | NCA_GLOSSARY_CODES  | XXSATXX - Relating to suspected fraudulent use of the HMRC                                                                              |
      | NCA_GLOSSARY_CODES  | XXSNEXX - Money laundering and linked to sanctioned entities                                                                            |
      | NCA_GLOSSARY_CODES  | XXTBMLXX - Trade-based money laundering                                                                                                 |
      | NCA_GLOSSARY_CODES  | XXTEOSXX - Tax evasion offshore                                                                                                         |
      | NCA_GLOSSARY_CODES  | XXTEUKXX - Tax evasion UK-based                                                                                                         |
      | NCA_GLOSSARY_CODES  | XXV2XX - Risk to vulnerable adults                                                                                                      |
      | NCA_GLOSSARY_CODES  | XXV3XX - Risk to children - including sexual abuse and exploitation                                                                     |
      | NCA_GLOSSARY_CODES  | XXVAXX - Virtual assets                                                                                                                 |
      | NCA_GLOSSARY_CODES  | XXVICTXX - Where the purpose of the activity is to return money to a victim of crime                                                    |
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE |
      | QA_FLAG             | Yes   |
      | QA_FLAG             | No    |
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE |
      | QA_OUTCOME          | Amber |
      | QA_OUTCOME          | Green |
      | QA_OUTCOME          | Red   |
    And I see date range field: "QA Performed On"
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME      | VALUE                                     |
      | VM_AML_REPORTING_SEGMENT | CORP                                      |
      | VM_AML_REPORTING_SEGMENT | Corporate                                 |
      | VM_AML_REPORTING_SEGMENT | Excluded (Legacy Q6 codes)                |
      | VM_AML_REPORTING_SEGMENT | NAB                                       |
      | VM_AML_REPORTING_SEGMENT | National Sectors                          |
      | VM_AML_REPORTING_SEGMENT | PERS                                      |
      | VM_AML_REPORTING_SEGMENT | Personal                                  |
      | VM_AML_REPORTING_SEGMENT | Private Banking                           |
      | VM_AML_REPORTING_SEGMENT | Regional Business Banking                 |
      | VM_AML_REPORTING_SEGMENT | Small Business - Business Direct (Large)  |
      | VM_AML_REPORTING_SEGMENT | Small Business - Business Direct (Medium) |
      | VM_AML_REPORTING_SEGMENT | Small Business - Business Direct (Small)  |
      | VM_AML_REPORTING_SEGMENT | Small Business - Coronavirus Support Team |
      | VM_AML_REPORTING_SEGMENT | Strategic Finance                         |
      | VM_AML_REPORTING_SEGMENT | Structured Finance                        |
      | VM_AML_REPORTING_SEGMENT | Unknown Segment                           |
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE    |
      | RISK_LEVEL          | Standard |
      | RISK_LEVEL          | Low      |
      | RISK_LEVEL          | Medium   |
      | RISK_LEVEL          | High     |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
