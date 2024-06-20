@all
#@cdd_odd
@P2
@CddOdd_IncludeCustomerProspectInScenariosWeightCalculation

Feature: [DNBPLATMIG-5827][CRR2024] Add CUSTOMER_PROSPECT column to CRR_ContributionWeights list

  @DNBPLATMIG-5827
  Scenario: Running queries
    When I run DB update from file: "DNBPLATMIG-5827#INSERT_INTO_DNB_CRR_CONTRIBUTION_WEIGHTS#DATA#3#MAN.sql"

    # TO DO: temporary commented, below solution crashed db.
   # It's necessary to make it short. Executing tag removed until it's not repaired.

#  @DNBPLATMIG-5827
#  Scenario: Clear DNB_CRR_CONTRIBUTION_WEIGHTS table
#    When I run DB update: "DELETE FROM DNB_CRR_CONTRIBUTION_WEIGHTS"
#
#  @DNBPLATMIG-5827
#  Scenario Outline: Insert new scenario weights into DB
#    When I run DB update: "INSERT INTO DNB_CRR_CONTRIBUTION_WEIGHTS (CHECK_CODE,CHECK_NAME,ORGUNIT_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_PROSPECT,RISK_WEIGHT) VALUES (<CHECK_CODE>,<CHECK_NAME>,<ORGUNIT_CODE>,<CUSTOMER_TYPE_CODE>,<CUSTOMER_PROSPECT>,<RISK_WEIGHT>)"
#
#    Examples:
#      | CHECK_CODE | CHECK_NAME                                                                   | ORGUNIT_CODE | CUSTOMER_TYPE_CODE | CUSTOMER_PROSPECT | RISK_WEIGHT |
#      |'SC001'      | 'SC001 AML SAR (Customer)'                                                     | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC001'      | 'SC001 AML SAR (Customer)'                                                     | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC001'      | 'SC001 AML SAR (Customer)'                                                     | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC001'      | 'SC001 AML SAR (Customer)'                                                     | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC002'      | 'SC002 AML SAR (Contact Person, Disponent)'                                    | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC002'      | 'SC002 AML SAR (Contact Person, Disponent)'                                    | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC002'      | 'SC002 AML SAR (Contact Person, Disponent)'                                    | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC002'      | 'SC002 AML SAR (Contact Person, Disponent)'                                    | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC002b'     | 'SC002b AML Compliance Flag 1'                                                 | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC002b'     | 'SC002b AML Compliance Flag 1'                                                 | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC002b'     | 'SC002b AML Compliance Flag 1'                                                 | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC002b'     | 'SC002b AML Compliance Flag 1'                                                 | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC003'      | 'SC003 Suspected Sanctions List Match (Customer, Contact Person, Disponent)'   | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC003'      | 'SC003 Suspected Sanctions List Match (Customer, Contact Person, Disponent)'   | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC003'      | 'SC003 Suspected Sanctions List Match (Customer, Contact Person, Disponent)'   | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC003'      | 'SC003 Suspected Sanctions List Match (Customer, Contact Person, Disponent)'   | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC004'      | 'SC004 Confirmed Sanction List Match (Customer, Contact Person, Disponent)'    | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC004'      | 'SC004 Confirmed Sanction List Match (Customer, Contact Person, Disponent)'    | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC004'      | 'SC004 Confirmed Sanction List Match (Customer, Contact Person, Disponent)'    | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC004'      | 'SC004 Confirmed Sanction List Match (Customer, Contact Person, Disponent)'    | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC005'      | 'SC005 Suspected PEP List Match (Customer, Contact Person, Disponent)'         | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC005'      | 'SC005 Suspected PEP List Match (Customer, Contact Person, Disponent)'         | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC005'      | 'SC005 Suspected PEP List Match (Customer, Contact Person, Disponent)'         | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC005'      | 'SC005 Suspected PEP List Match (Customer, Contact Person, Disponent)'         | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC006'      | 'SC006 Confirmed High Risk PEP List Match (Customer)'                          | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC006'      | 'SC006 Confirmed High Risk PEP List Match (Customer)'                          | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC006'      | 'SC006 Confirmed High Risk PEP List Match (Customer)'                          | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC006'      | 'SC006 Confirmed High Risk PEP List Match (Customer)'                          | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC007'      | 'SC007 Confirmed High Risk PEP List Match (Contact Person, Disponent)'         | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC007'      | 'SC007 Confirmed High Risk PEP List Match (Contact Person, Disponent)'         | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC007'      | 'SC007 Confirmed High Risk PEP List Match (Contact Person, Disponent)'         | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC007'      | 'SC007 Confirmed High Risk PEP List Match (Contact Person, Disponent)'         | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC008'      | 'SC008 Self-declared PEP (Customer, Contact Person, Disponent)'                | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC008'      | 'SC008 Self-declared PEP (Customer, Contact Person, Disponent)'                | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC008'      | 'SC008 Self-declared PEP (Customer, Contact Person, Disponent)'                | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC008'      | 'SC008 Self-declared PEP (Customer, Contact Person, Disponent)'                | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC009'      | 'SC009 Confirmed Self-declared High Risk PEP (Customer)'                       | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC009'      | 'SC009 Confirmed Self-declared High Risk PEP (Customer)'                       | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC009'      | 'SC009 Confirmed Self-declared High Risk PEP (Customer)'                       | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC009'      | 'SC009 Confirmed Self-declared High Risk PEP (Customer)'                       | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC010'      | 'SC010 Confirmed Self-declared High Risk PEP (Contact Person, Disponent)'      | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC010'      | 'SC010 Confirmed Self-declared High Risk PEP (Contact Person, Disponent)'      | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC010'      | 'SC010 Confirmed Self-declared High Risk PEP (Contact Person, Disponent)'      | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC010'      | 'SC010 Confirmed Self-declared High Risk PEP (Contact Person, Disponent)'      | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC011'      | 'SC011 Manually Increased AML risk identified'                                 | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC011'      | 'SC011 Manually Increased AML risk identified'                                 | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC011'      | 'SC011 Manually Increased AML risk identified'                                 | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC011'      | 'SC011 Manually Increased AML risk identified'                                 | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC015'      | 'SC015 Confirmed transactions Sanction Stop'                                   | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC015'      | 'SC015 Confirmed transactions Sanction Stop'                                   | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC015'      | 'SC015 Confirmed transactions Sanction Stop'                                   | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC015'      | 'SC015 Confirmed transactions Sanction Stop'                                   | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC021'      | 'SC021 AML SAR Branches (Customer)'                                            | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC021'      | 'SC021 AML SAR Branches (Customer)'                                            | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC021'      | 'SC021 AML SAR Branches (Customer)'                                            | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC021'      | 'SC021 AML SAR Branches (Customer)'                                            | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC022'      | 'SC022 AML SAR Branches (Contact Person)'                                      | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC022'      | 'SC022 AML SAR Branches (Contact Person)'                                      | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC022'      | 'SC022 AML SAR Branches (Contact Person)'                                      | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC022'      | 'SC022 AML SAR Branches (Contact Person)'                                      | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC022b'     | 'SC022b AML Compliance Flag 2'                                                 | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC022b'     | 'SC022b AML Compliance Flag 2'                                                 | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC022b'     | 'SC022b AML Compliance Flag 2'                                                 | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC022b'     | 'SC022b AML Compliance Flag 2'                                                 | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC024'      | 'SC024 Missing PEP Risk Assessment (Customer, Contact Person, Disponent)'      | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC024'      | 'SC024 Missing PEP Risk Assessment (Customer, Contact Person, Disponent)'      | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC024'      | 'SC024 Missing PEP Risk Assessment (Customer, Contact Person, Disponent)'      | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC024'      | 'SC024 Missing PEP Risk Assessment (Customer, Contact Person, Disponent)'      | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC025'      | 'SC025 Business Location in an EU-regulatory high risk country (Customer)'     | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC025'      | 'SC025 Business Location in an EU-regulatory high risk country (Customer)'     | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC025'      | 'SC025 Business Location in an EU-regulatory high risk country (Customer)'     | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC025'      | 'SC025 Business Location in an EU-regulatory high risk country (Customer)'     | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC026'      | 'SC026 Address in EU-regulatory high risk country (Customer)'                  | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC026'      | 'SC026 Address in EU-regulatory high risk country (Customer)'                  | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC026'      | 'SC026 Address in EU-regulatory high risk country (Customer)'                  | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC026'      | 'SC026 Address in EU-regulatory high risk country (Customer)'                  | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC027'      | 'SC027 Address in EU-regulatory high risk country (Contact person, Disponent)' | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC027'      | 'SC027 Address in EU-regulatory high risk country (Contact person, Disponent)' | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC027'      | 'SC027 Address in EU-regulatory high risk country (Contact person, Disponent)' | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC027'      | 'SC027 Address in EU-regulatory high risk country (Contact person, Disponent)' | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC028'      | 'SC028 Incorporation in EU-regulatory high risk country (Customer)'            | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC028'      | 'SC028 Incorporation in EU-regulatory high risk country (Customer)'            | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC028'      | 'SC028 Incorporation in EU-regulatory high risk country (Customer)'            | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC028'      | 'SC028 Incorporation in EU-regulatory high risk country (Customer)'            | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC029'      | 'SC029 Transactions involving EU-regulatory high-risk countries'               | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC029'      | 'SC029 Transactions involving EU-regulatory high-risk countries'               | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC029'      | 'SC029 Transactions involving EU-regulatory high-risk countries'               | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC029'      | 'SC029 Transactions involving EU-regulatory high-risk countries'               | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC030'      | 'SC030 AML SAR Sbanken (Customer)'                                             | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC030'      | 'SC030 AML SAR Sbanken (Customer)'                                             | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC030'      | 'SC030 AML SAR Sbanken (Customer)'                                             | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC030'      | 'SC030 AML SAR Sbanken (Customer)'                                             | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC031'      | 'SC031 AML SAR Sbanken (Contact Person, Disponent)'                            | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC031'      | 'SC031 AML SAR Sbanken (Contact Person, Disponent)'                            | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC031'      | 'SC031 AML SAR Sbanken (Contact Person, Disponent)'                            | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC031'      | 'SC031 AML SAR Sbanken (Contact Person, Disponent)'                            | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC031b'     | 'SC031b AML Compliance flag 3'                                                 | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC031b'     | 'SC031b AML Compliance flag 3'                                                 | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC031b'     | 'SC031b AML Compliance flag 3'                                                 | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC031b'     | 'SC031b AML Compliance flag 3'                                                 | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC101'      | 'SC101 Confirmed Low Risk PEP List Match (Customer)'                           | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC101'      | 'SC101 Confirmed Low Risk PEP List Match (Customer)'                           | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC101'      | 'SC101 Confirmed Low Risk PEP List Match (Customer)'                           | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC101'      | 'SC101 Confirmed Low Risk PEP List Match (Customer)'                           | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC102'      | 'SC102 Confirmed Low Risk PEP List Match (Contact Person, Disponent)'          | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC102'      | 'SC102 Confirmed Low Risk PEP List Match (Contact Person, Disponent)'          | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC102'      | 'SC102 Confirmed Low Risk PEP List Match (Contact Person, Disponent)'          | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC102'      | 'SC102 Confirmed Low Risk PEP List Match (Contact Person, Disponent)'          | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC103'      | 'SC103 Confirmed Self-declared Low Risk PEP (Customer)'                        | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC103'      | 'SC103 Confirmed Self-declared Low Risk PEP (Customer)'                        | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC103'      | 'SC103 Confirmed Self-declared Low Risk PEP (Customer)'                        | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC103'      | 'SC103 Confirmed Self-declared Low Risk PEP (Customer)'                        | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC104'      | 'SC104 Confirmed Self-declared Low Risk PEP (Contact Person, Disponent)'       | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC104'      | 'SC104 Confirmed Self-declared Low Risk PEP (Contact Person, Disponent)'       | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC104'      | 'SC104 Confirmed Self-declared Low Risk PEP (Contact Person, Disponent)'       | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC104'      | 'SC104 Confirmed Self-declared Low Risk PEP (Contact Person, Disponent)'       | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC105'      | 'SC105 Customer type Personal'                                                 | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC105'      | 'SC105 Customer type Personal'                                                 | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC105'      | 'SC105 Customer type Personal'                                                 | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC105'      | 'SC105 Customer type Personal'                                                 | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC106'      | 'SC106 Entity type'                                                            | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC106'      | 'SC106 Entity type'                                                            | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC106'      | 'SC106 Entity type'                                                            | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC106'      | 'SC106 Entity type'                                                            | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC107'      | 'SC107 Industry'                                                               | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC107'      | 'SC107 Industry'                                                               | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC107'      | 'SC107 Industry'                                                               | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC107'      | 'SC107 Industry'                                                               | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC109'      | 'SC109 High risk purpose of customer relationship'                             | 'SHA'          | 'C'                  | 'C'                 | 0.73644401  |
#      |'SC109'      | 'SC109 High risk purpose of customer relationship'                             | 'SHA'          | 'C'                  | 'P'                 | 0.93644401  |
#      |'SC109'      | 'SC109 High risk purpose of customer relationship'                             | 'SHA'          | 'P'                  | 'C'                 | 0.73644401  |
#      |'SC109'      | 'SC109 High risk purpose of customer relationship'                             | 'SHA'          | 'P'                  | 'P'                 | 0.83644401  |
#      |'SC110'      | 'SC110 Customer with D number'                                                 | 'SHA'          | 'C'                  | 'C'                 | 0.01523168  |
#      |'SC110'      | 'SC110 Customer with D number'                                                 | 'SHA'          | 'C'                  | 'P'                 | 0.21523168  |
#      |'SC110'      | 'SC110 Customer with D number'                                                 | 'SHA'          | 'P'                  | 'C'                 | 0.01523168  |
#      |'SC110'      | 'SC110 Customer with D number'                                                 | 'SHA'          | 'P'                  | 'P'                 | 0.11523168  |
#      |'SC201'      | 'SC201 Length of relationship'                                                 | 'SHA'          | 'C'                  | 'C'                 | -0.06589794 |
#      |'SC201'      | 'SC201 Length of relationship'                                                 | 'SHA'          | 'C'                  | 'P'                 | -0.16589794 |
#      |'SC201'      | 'SC201 Length of relationship'                                                 | 'SHA'          | 'P'                  | 'C'                 | -0.00436741 |
#      |'SC201'      | 'SC201 Length of relationship'                                                 | 'SHA'          | 'P'                  | 'P'                 | -0.20436741 |
#      |'SC202'      | 'SC202 Face-to-Face'                                                           | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC202'      | 'SC202 Face-to-Face'                                                           | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC202'      | 'SC202 Face-to-Face'                                                           | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC202'      | 'SC202 Face-to-Face'                                                           | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC301a'     | 'SC301a Business Location in AML risk country (Customer)'                      | 'SHA'          | 'C'                  | 'C'                 | 0.08116809  |
#      |'SC301a'     | 'SC301a Business Location in AML risk country (Customer)'                      | 'SHA'          | 'C'                  | 'P'                 | 0.28116809  |
#      |'SC301a'     | 'SC301a Business Location in AML risk country (Customer)'                      | 'SHA'          | 'P'                  | 'C'                 | 0.08116809  |
#      |'SC301a'     | 'SC301a Business Location in AML risk country (Customer)'                      | 'SHA'          | 'P'                  | 'P'                 | 0.18116809  |
#      |'SC301b'     | 'SC301b Business Location in Tax Haven country (Customer)'                     | 'SHA'          | 'C'                  | 'C'                 | 0.00901868  |
#      |'SC301b'     | 'SC301b Business Location in Tax Haven country (Customer)'                     | 'SHA'          | 'C'                  | 'P'                 | 0.20901868  |
#      |'SC301b'     | 'SC301b Business Location in Tax Haven country (Customer)'                     | 'SHA'          | 'P'                  | 'C'                 | 0.00901868  |
#      |'SC301b'     | 'SC301b Business Location in Tax Haven country (Customer)'                     | 'SHA'          | 'P'                  | 'P'                 | 0.10901868  |
#      |'SC302a'     | 'SC302a Citizenship in AML risk country (Customer)'                            | 'SHA'          | 'C'                  | 'C'                 | 0           |
#      |'SC302a'     | 'SC302a Citizenship in AML risk country (Customer)'                            | 'SHA'          | 'C'                  | 'P'                 | 0.2         |
#      |'SC302a'     | 'SC302a Citizenship in AML risk country (Customer)'                            | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC302a'     | 'SC302a Citizenship in AML risk country (Customer)'                            | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC302b'     | 'SC302b Citizenship in Tax Haven country (Customer)'                           | 'SHA'          | 'C'                  | 'C'                 | 0           |
#      |'SC302b'     | 'SC302b Citizenship in Tax Haven country (Customer)'                           | 'SHA'          | 'C'                  | 'P'                 | 0.2         |
#      |'SC302b'     | 'SC302b Citizenship in Tax Haven country (Customer)'                           | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC302b'     | 'SC302b Citizenship in Tax Haven country (Customer)'                           | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC303a'     | 'SC303a Address in AML risk country (Customer)'                                | 'SHA'          | 'C'                  | 'C'                 | 0.08116809  |
#      |'SC303a'     | 'SC303a Address in AML risk country (Customer)'                                | 'SHA'          | 'C'                  | 'P'                 | 0.28116809  |
#      |'SC303a'     | 'SC303a Address in AML risk country (Customer)'                                | 'SHA'          | 'P'                  | 'C'                 | 0.14773852  |
#      |'SC303a'     | 'SC303a Address in AML risk country (Customer)'                                | 'SHA'          | 'P'                  | 'P'                 | 0.24773852  |
#      |'SC303b'     | 'SC303b Address in Tax Haven country (Customer)'                               | 'SHA'          | 'C'                  | 'C'                 | 0.00901868  |
#      |'SC303b'     | 'SC303b Address in Tax Haven country (Customer)'                               | 'SHA'          | 'C'                  | 'P'                 | 0.20901868  |
#      |'SC303b'     | 'SC303b Address in Tax Haven country (Customer)'                               | 'SHA'          | 'P'                  | 'C'                 | 0.01641539  |
#      |'SC303b'     | 'SC303b Address in Tax Haven country (Customer)'                               | 'SHA'          | 'P'                  | 'P'                 | 0.11641539  |
#      |'SC304a'     | 'SC304a Address in AML risk country (Contact person, Disponent)'               | 'SHA'          | 'C'                  | 'C'                 | 0.08116809  |
#      |'SC304a'     | 'SC304a Address in AML risk country (Contact person, Disponent)'               | 'SHA'          | 'C'                  | 'P'                 | 0.28116809  |
#      |'SC304a'     | 'SC304a Address in AML risk country (Contact person, Disponent)'               | 'SHA'          | 'P'                  | 'C'                 | 0.14773852  |
#      |'SC304a'     | 'SC304a Address in AML risk country (Contact person, Disponent)'               | 'SHA'          | 'P'                  | 'P'                 | 0.24773852  |
#      |'SC304b'     | 'SC304b Address in Tax Haven country (Contact person, Disponent)'              | 'SHA'          | 'C'                  | 'C'                 | 0.00901868  |
#      |'SC304b'     | 'SC304b Address in Tax Haven country (Contact person, Disponent)'              | 'SHA'          | 'C'                  | 'P'                 | 0.20901868  |
#      |'SC304b'     | 'SC304b Address in Tax Haven country (Contact person, Disponent)'              | 'SHA'          | 'P'                  | 'C'                 | 0.01641539  |
#      |'SC304b'     | 'SC304b Address in Tax Haven country (Contact person, Disponent)'              | 'SHA'          | 'P'                  | 'P'                 | 0.11641539  |
#      |'SC306a'     | 'SC306a Intention of transactions with AML risk country (Customer)'            | 'SHA'          | 'C'                  | 'C'                 | 0.08116809  |
#      |'SC306a'     | 'SC306a Intention of transactions with AML risk country (Customer)'            | 'SHA'          | 'C'                  | 'P'                 | 0.28116809  |
#      |'SC306a'     | 'SC306a Intention of transactions with AML risk country (Customer)'            | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC306a'     | 'SC306a Intention of transactions with AML risk country (Customer)'            | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC306b'     | 'SC306b Intention of transactions with Tax Haven country (Customer)'           | 'SHA'          | 'C'                  | 'C'                 | 0.00901868  |
#      |'SC306b'     | 'SC306b Intention of transactions with Tax Haven country (Customer)'           | 'SHA'          | 'C'                  | 'P'                 | 0.20901868  |
#      |'SC306b'     | 'SC306b Intention of transactions with Tax Haven country (Customer)'           | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC306b'     | 'SC306b Intention of transactions with Tax Haven country (Customer)'           | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC308a'     | 'SC308a Incorporation in AML risk country (Customer)'                          | 'SHA'          | 'C'                  | 'C'                 | 0.08116809  |
#      |'SC308a'     | 'SC308a Incorporation in AML risk country (Customer)'                          | 'SHA'          | 'C'                  | 'P'                 | 0.28116809  |
#      |'SC308a'     | 'SC308a Incorporation in AML risk country (Customer)'                          | 'SHA'          | 'P'                  | 'C'                 | 0.08116809  |
#      |'SC308a'     | 'SC308a Incorporation in AML risk country (Customer)'                          | 'SHA'          | 'P'                  | 'P'                 | 0.18116809  |
#      |'SC308b'     | 'SC308b Incorporation in Tax Haven country (Customer)'                         | 'SHA'          | 'C'                  | 'C'                 | 0.00901868  |
#      |'SC308b'     | 'SC308b Incorporation in Tax Haven country (Customer)'                         | 'SHA'          | 'C'                  | 'P'                 | 0.20901868  |
#      |'SC308b'     | 'SC308b Incorporation in Tax Haven country (Customer)'                         | 'SHA'          | 'P'                  | 'C'                 | 0.00901868  |
#      |'SC308b'     | 'SC308b Incorporation in Tax Haven country (Customer)'                         | 'SHA'          | 'P'                  | 'P'                 | 0.10901868  |
#      |'SC401a'     | 'SC401a Product Risk Low'                                                      | 'SHA'          | 'C'                  | 'C'                 | 0           |
#      |'SC401a'     | 'SC401a Product Risk Low'                                                      | 'SHA'          | 'C'                  | 'P'                 | 0.2         |
#      |'SC401a'     | 'SC401a Product Risk Low'                                                      | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC401a'     | 'SC401a Product Risk Low'                                                      | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC401b'     | 'SC401b Product Risk Standard'                                                 | 'SHA'          | 'C'                  | 'C'                 | 0.03798372  |
#      |'SC401b'     | 'SC401b Product Risk Standard'                                                 | 'SHA'          | 'C'                  | 'P'                 | 0.23798372  |
#      |'SC401b'     | 'SC401b Product Risk Standard'                                                 | 'SHA'          | 'P'                  | 'C'                 | 0.05031347  |
#      |'SC401b'     | 'SC401b Product Risk Standard'                                                 | 'SHA'          | 'P'                  | 'P'                 | 0.15031347  |
#      |'SC401c'     | 'SC401c Product Risk Increased'                                                | 'SHA'          | 'C'                  | 'C'                 | 0.04261332  |
#      |'SC401c'     | 'SC401c Product Risk Increased'                                                | 'SHA'          | 'C'                  | 'P'                 | 0.24261332  |
#      |'SC401c'     | 'SC401c Product Risk Increased'                                                | 'SHA'          | 'P'                  | 'C'                 | 0.05286219  |
#      |'SC401c'     | 'SC401c Product Risk Increased'                                                | 'SHA'          | 'P'                  | 'P'                 | 0.15286219  |
#      |'SC401d'     | 'SC401d Product Risk High'                                                     | 'SHA'          | 'C'                  | 'C'                 | 0.04724291  |
#      |'SC401d'     | 'SC401d Product Risk High'                                                     | 'SHA'          | 'C'                  | 'P'                 | 0.24724291  |
#      |'SC401d'     | 'SC401d Product Risk High'                                                     | 'SHA'          | 'P'                  | 'C'                 | 0.0554109   |
#      |'SC401d'     | 'SC401d Product Risk High'                                                     | 'SHA'          | 'P'                  | 'P'                 | 0.1554109   |
#      |'SC403'      | 'SC403 Intended Product Risk'                                                  | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC403'      | 'SC403 Intended Product Risk'                                                  | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC403'      | 'SC403 Intended Product Risk'                                                  | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC403'      | 'SC403 Intended Product Risk'                                                  | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC501'      | 'SC501 Sum of total transaction amount in'                                     | 'SHA'          | 'C'                  | 'C'                 | 0.61636311  |
#      |'SC501'      | 'SC501 Sum of total transaction amount in'                                     | 'SHA'          | 'C'                  | 'P'                 | 0.81636311  |
#      |'SC501'      | 'SC501 Sum of total transaction amount in'                                     | 'SHA'          | 'P'                  | 'C'                 | 0.07908884  |
#      |'SC501'      | 'SC501 Sum of total transaction amount in'                                     | 'SHA'          | 'P'                  | 'P'                 | 0.17908884  |
#      |'SC502'      | 'SC502 Sum of total transaction amount out'                                    | 'SHA'          | 'C'                  | 'C'                 | 0.61636311  |
#      |'SC502'      | 'SC502 Sum of total transaction amount out'                                    | 'SHA'          | 'C'                  | 'P'                 | 0.81636311  |
#      |'SC502'      | 'SC502 Sum of total transaction amount out'                                    | 'SHA'          | 'P'                  | 'C'                 | 0.07908884  |
#      |'SC502'      | 'SC502 Sum of total transaction amount out'                                    | 'SHA'          | 'P'                  | 'P'                 | 0.17908884  |
#      |'SC503'      | 'SC503 Max transaction amount in'                                              | 'SHA'          | 'C'                  | 'C'                 | 0           |
#      |'SC503'      | 'SC503 Max transaction amount in'                                              | 'SHA'          | 'C'                  | 'P'                 | 0.2         |
#      |'SC503'      | 'SC503 Max transaction amount in'                                              | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC503'      | 'SC503 Max transaction amount in'                                              | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC504'      | 'SC504 Max transaction amount out'                                             | 'SHA'          | 'C'                  | 'C'                 | 0           |
#      |'SC504'      | 'SC504 Max transaction amount out'                                             | 'SHA'          | 'C'                  | 'P'                 | 0.2         |
#      |'SC504'      | 'SC504 Max transaction amount out'                                             | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC504'      | 'SC504 Max transaction amount out'                                             | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC505'      | 'SC505 Number of active days in'                                               | 'SHA'          | 'C'                  | 'C'                 | 0           |
#      |'SC505'      | 'SC505 Number of active days in'                                               | 'SHA'          | 'C'                  | 'P'                 | 0.2         |
#      |'SC505'      | 'SC505 Number of active days in'                                               | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC505'      | 'SC505 Number of active days in'                                               | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC506'      | 'SC506 Number of active days out'                                              | 'SHA'          | 'C'                  | 'C'                 | 0           |
#      |'SC506'      | 'SC506 Number of active days out'                                              | 'SHA'          | 'C'                  | 'P'                 | 0.2         |
#      |'SC506'      | 'SC506 Number of active days out'                                              | 'SHA'          | 'P'                  | 'C'                 | 0           |
#      |'SC506'      | 'SC506 Number of active days out'                                              | 'SHA'          | 'P'                  | 'P'                 | 0.1         |
#      |'SC507'      | 'SC507 Number of transactions in'                                              | 'SHA'          | 'C'                  | 'C'                 | 0.03578827  |
#      |'SC507'      | 'SC507 Number of transactions in'                                              | 'SHA'          | 'C'                  | 'P'                 | 0.23578827  |
#      |'SC507'      | 'SC507 Number of transactions in'                                              | 'SHA'          | 'P'                  | 'C'                 | 0.0268212   |
#      |'SC507'      | 'SC507 Number of transactions in'                                              | 'SHA'          | 'P'                  | 'P'                 | 0.1268212   |
#      |'SC508'      | 'SC508 Number of transactions out'                                             | 'SHA'          | 'C'                  | 'C'                 | 0.03578827  |
#      |'SC508'      | 'SC508 Number of transactions out'                                             | 'SHA'          | 'C'                  | 'P'                 | 0.23578827  |
#      |'SC508'      | 'SC508 Number of transactions out'                                             | 'SHA'          | 'P'                  | 'C'                 | 0.0268212   |
#      |'SC508'      | 'SC508 Number of transactions out'                                             | 'SHA'          | 'P'                  | 'P'                 | 0.1268212   |
#      |'SC509'      | 'SC509 Sum of cash transaction amount in'                                      | 'SHA'          | 'C'                  | 'C'                 | 1.90991745  |
#      |'SC509'      | 'SC509 Sum of cash transaction amount in'                                      | 'SHA'          | 'C'                  | 'P'                 | 2.10991745  |
#      |'SC509'      | 'SC509 Sum of cash transaction amount in'                                      | 'SHA'          | 'P'                  | 'C'                 | 3.12884806  |
#      |'SC509'      | 'SC509 Sum of cash transaction amount in'                                      | 'SHA'          | 'P'                  | 'P'                 | 3.22884806  |
#      |'SC510'      | 'SC510 Sum of cash transaction amount out'                                     | 'SHA'          | 'C'                  | 'C'                 | 1.90991745  |
#      |'SC510'      | 'SC510 Sum of cash transaction amount out'                                     | 'SHA'          | 'C'                  | 'P'                 | 2.10991745  |
#      |'SC510'      | 'SC510 Sum of cash transaction amount out'                                     | 'SHA'          | 'P'                  | 'C'                 | 1.41576204  |
#      |'SC510'      | 'SC510 Sum of cash transaction amount out'                                     | 'SHA'          | 'P'                  | 'P'                 | 1.51576204  |
#      |'SC511'      | 'SC511 Sum of international transactions in'                                   | 'SHA'          | 'C'                  | 'C'                 | 2.94984387  |
#      |'SC511'      | 'SC511 Sum of international transactions in'                                   | 'SHA'          | 'C'                  | 'P'                 | 3.14984387  |
#      |'SC511'      | 'SC511 Sum of international transactions in'                                   | 'SHA'          | 'P'                  | 'C'                 | 1.94053232  |
#      |'SC511'      | 'SC511 Sum of international transactions in'                                   | 'SHA'          | 'P'                  | 'P'                 | 2.04053232  |
#      |'SC512'      | 'SC512 Sum of international transactions out'                                  | 'SHA'          | 'C'                  | 'C'                 | 2.59628316  |
#      |'SC512'      | 'SC512 Sum of international transactions out'                                  | 'SHA'          | 'C'                  | 'P'                 | 2.79628316  |
#      |'SC512'      | 'SC512 Sum of international transactions out'                                  | 'SHA'          | 'P'                  | 'C'                 | 0.92040745  |
#      |'SC512'      | 'SC512 Sum of international transactions out'                                  | 'SHA'          | 'P'                  | 'P'                 | 1.02040745  |
#      |'SC513'      | 'SC513 Sum of remittance services transactions in'                             | 'SHA'          | 'C'                  | 'C'                 | 0.20401503  |
#      |'SC513'      | 'SC513 Sum of remittance services transactions in'                             | 'SHA'          | 'C'                  | 'P'                 | 0.40401503  |
#      |'SC513'      | 'SC513 Sum of remittance services transactions in'                             | 'SHA'          | 'P'                  | 'C'                 | 1.27447544  |
#      |'SC513'      | 'SC513 Sum of remittance services transactions in'                             | 'SHA'          | 'P'                  | 'P'                 | 1.37447544  |
#      |'SC514'      | 'SC514 Sum of remittance services transactions out'                            | 'SHA'          | 'C'                  | 'C'                 | 0.20401503  |
#      |'SC514'      | 'SC514 Sum of remittance services transactions out'                            | 'SHA'          | 'C'                  | 'P'                 | 0.40401503  |
#      |'SC514'      | 'SC514 Sum of remittance services transactions out'                            | 'SHA'          | 'P'                  | 'C'                 | 2.04957595  |
#      |'SC514'      | 'SC514 Sum of remittance services transactions out'                            | 'SHA'          | 'P'                  | 'P'                 | 2.14957595  |
#      |'SC515'      | 'SC515 Sum of crypto transactions in'                                          | 'SHA'          | 'C'                  | 'C'                 | 0.73267996  |
#      |'SC515'      | 'SC515 Sum of crypto transactions in'                                          | 'SHA'          | 'C'                  | 'P'                 | 0.93267996  |
#      |'SC515'      | 'SC515 Sum of crypto transactions in'                                          | 'SHA'          | 'P'                  | 'C'                 | 4.25224388  |
#      |'SC515'      | 'SC515 Sum of crypto transactions in'                                          | 'SHA'          | 'P'                  | 'P'                 | 4.35224388  |
#      |'SC516'      | 'SC516 Sum of crypto transactions out'                                         | 'SHA'          | 'C'                  | 'C'                 | 0.73267996  |
#      |'SC516'      | 'SC516 Sum of crypto transactions out'                                         | 'SHA'          | 'C'                  | 'P'                 | 0.93267996  |
#      |'SC516'      | 'SC516 Sum of crypto transactions out'                                         | 'SHA'          | 'P'                  | 'C'                 | 4.24781889  |
#      |'SC516'      | 'SC516 Sum of crypto transactions out'                                         | 'SHA'          | 'P'                  | 'P'                 | 4.34781889  |
#      |'SC517'      | 'SC517 Intention of cross border transaction'                                  | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC517'      | 'SC517 Intention of cross border transaction'                                  | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC517'      | 'SC517 Intention of cross border transaction'                                  | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC517'      | 'SC517 Intention of cross border transaction'                                  | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC901'      | 'SC901 Base Risk Level'                                                        | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC901'      | 'SC901 Base Risk Level'                                                        | 'SHA'          | 'C'                  | 'P'                 | 1.2         |
#      |'SC901'      | 'SC901 Base Risk Level'                                                        | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC901'      | 'SC901 Base Risk Level'                                                        | 'SHA'          | 'P'                  | 'P'                 | 1.1         |
#      |'SC518'      | 'SC518 Expected Annual Turnover'                                               | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC518'      | 'SC518 Expected Annual Turnover'                                               | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC518'      | 'SC518 Expected Annual Turnover'                                               | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC518'      | 'SC518 Expected Annual Turnover'                                               | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC111'      | 'SC111 Origin of Funds'                                                        | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC032'      | 'SC032 Transactions involving terror-financing countries'                      | 'SHA'          | 'C'                  | 'C'                 | 1           |
#      |'SC032'      | 'SC032 Transactions involving terror-financing countries'                      | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC032'      | 'SC032 Transactions involving terror-financing countries'                      | 'SHA'          | 'P'                  | 'C'                 | 1           |
#      |'SC032'      | 'SC032 Transactions involving terror-financing countries'                      | 'SHA'          | 'P'                  | 'P'                 | 1           |
#      |'SC111'      | 'SC111 Origin of Funds'                                                        | 'SHA'          | 'C'                  | 'C'                 | 0.8         |
#      |'SC111'      | 'SC111 Origin of Funds'                                                        | 'SHA'          | 'C'                  | 'P'                 | 1           |
#      |'SC111'      | 'SC111 Origin of Funds'                                                        | 'SHA'          | 'P'                  | 'C'                 | 0.7         |

  @DNBPLATMIG-5827
  Scenario: Risk Weights update
    When I run DB update: "update dnb_crr_contribution_weights set risk_weight=risk_weight+0.5 where check_code='SC403' and customer_type_code='C' and customer_prospect='P'"

  @DNBPLATMIG-5827
  Scenario Outline: Customer Type: Personal Prospect
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select value: "customer_source_ref_id" from "customers" where "customer_type_code ='P' and dnb_customer_prospect ='P' and rownum = 1"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-5827"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-5827"
    And I click on tab with part of label: "Customer"
    Then I see weight: "100" under scenario with name: "SC111 Origin of Funds" on CDD Risk Page
    When I click element by id: "DNB_CRR_PillarTrxDetailstab"
    Then I see weight: "17.91" under scenario with name: "SC501 Sum of total transaction amount in" on CDD Risk Page

    Examples:
      | custID                   |
      | [customer_source_ref_id] |

  @DNBPLATMIG-5827
  Scenario Outline: Customer Type: Personal Customer
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select value: "customer_source_ref_id" from "customers" where "customer_id like '%PBNO%' and customer_type_code = 'P' and dnb_customer_prospect = 'C' and rownum = 1"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-5827"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-5827"
    And I click on tab with part of label: "Customer"
    Then I see weight: "70" under scenario with name: "SC111 Origin of Funds" on CDD Risk Page
    When I click element by id: "DNB_CRR_PillarTrxDetailstab"
    Then I see weight: "7.91" under scenario with name: "SC501 Sum of total transaction amount in" on CDD Risk Page

    Examples:
      | custID                   |
      | [customer_source_ref_id] |

  @DNBPLATMIG-5827
  Scenario Outline: Customer Type: Corporate Prospect
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select value: "customer_source_ref_id" from "customers" where "customer_type_code = 'C' and dnb_customer_prospect = 'P' and rownum = 1"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-5827"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-5827"
    And I click on tab with part of label: "Customer"
    Then I see weight: "110" under scenario with name: "SC111 Origin of Funds" on CDD Risk Page
    When I click element by id: "DNB_CRR_PillarTrxDetailstab"
    Then I see weight: "81.64" under scenario with name: "SC501 Sum of total transaction amount in" on CDD Risk Page

    Examples:
      | custID                   |
      | [customer_source_ref_id] |

  @DNBPLATMIG-5827
  Scenario Outline: Customer Type: Corporate Customer
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select value: "customer_source_ref_id" from "customers" where "customer_type_code = 'C' and dnb_customer_prospect = 'C' and rownum = 1"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-5827"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-5827"
    And I click on tab with part of label: "Customer"
    Then I see weight: "80" under scenario with name: "SC111 Origin of Funds" on CDD Risk Page
    When I click element by id: "DNB_CRR_PillarTrxDetailstab"
    Then I see weight: "61.64" under scenario with name: "SC501 Sum of total transaction amount in" on CDD Risk Page

    Examples:
      | custID                   |
      | [customer_source_ref_id] |