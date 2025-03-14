#mvn clean verify -Dcucumber.filter.tags="@NGTM-10078" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

Feature: Validate the navigations of Netreveal application

  @NGTM-10078 @Regression
  Scenario Outline: 001_Investigator L1_Alert_Link Account to New Alert
    Given User logs into Netreveal Application PP L1UKUser
#    When I log into NetReveal as "<user>"
    When Navigate to my work -> my Alerts -> create Alert
#    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
#    And LinkAccountToAlert "<AccountNumber>","<SuccessMessage>"
#    Then Logout

    Examples:
    |user            | Alert_Description                       | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AccountNumber   | SuccessMessage                         |
    |l1investigatoruk | 001_FLM_Alert_Link Account to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10125 @Regression
  Scenario Outline: 002_Investigator L1_Alert_Link Customer to New Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Unlink customer from Alert "<CustomerID>"
    Then Logout

    Examples: 
      | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10167 @Regression
  Scenario Outline: 003_Investigator L1_Alert_Link Associated Party to New Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Logout

    Examples: 
      | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-10243 @Regression
  Scenario Outline: 004_Investigator L1_Alert_Link Associated Partie(s) to Current Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Navigate to back office -> subjects -> associated parties    
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to current Alert "<SuccessMessage>"
    And Verify linked associated party from Alert
    Then Logout

    Examples: 
      | CreatedBetween | AssociatedPartyTaxNo | SuccessMessage                         |
      | 01/01/2021     |      %1%             | CFG-20009 - Workflow action completed. |

  @NGTM-10389 @Regression
  Scenario Outline: 005_Investigator L1_Alert_Add Note
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add note to Alert
    Then Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-10433 @Regression
  Scenario Outline: 006_Investigator L1_Alert_CreateORAdd Associated Party
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    Then Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName |
      | 01/01/2021     |                          |                         |

  @NGTM-10522 @Regression
  Scenario Outline: 007_Investigator L1_Alert_Send Notification
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Select three Alerts "<AlertID>"
    And Send notification L2 "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L2UKUser
    Then Validate notification sent
    And Logout

    Examples: 
      | CreatedBetween | AlertID | Name               | SuccessMessage                         |
      | 01/01/2021     |         | L2 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10646 @Regression
  Scenario Outline: 008_Investigator L1_Alert_Link Transaction to New Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Logout

    Examples: 
      | Alert_Description                       | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | 002_FLM_Alert_Link Account to New Alert |                    | United Kingdom |            111111 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10658 @Regression
  Scenario Outline: 009_Investigator L1_Alert_Link Transaction to Current Alert (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionToCurrentAlert "<SuccessMessage>"
    And Verify linked transaction from Alert
    Then Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionDate          | AccountNumber   | SuccessMessage                         |
      | Testing Alert Creation 1 |                    | United Kingdom |            111111 |     |          |              |             |            |              |          |        | 11/10/2020-11/07/2024    |                 | CFG-20009 - Workflow action completed. |

  @NGTM-10671 @Regression
  Scenario Outline: 010_Investigator L1_Alert_Unlink Transaction
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Unlink transaction from Alert "<TransactionID>"
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 |                    | United Kingdom |            111111 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10684 @Regression
  Scenario Outline: 011_Investigator L1_Alert_Change Relationship Type of Transaction
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Change relationship type of Alert transaction
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 |                    | United Kingdom |            111111 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10540 @Regression
  Scenario Outline: 012_Investigator L1_Alert_Change Relationship Type of Account
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    When Open Alert
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Change relationship type of Alert account
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | AccountNumber   | SuccessMessage                         |
      | 01/02/2021     | MANUAL      | Active         | New         | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10556 @Regression @test
  Scenario Outline: 013_Investigator L1_Alert_Make Main Customer
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Make customer a main customer
    And Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         |
      | 01/01/2023     | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10620 @Regression
  Scenario Outline: 014_Investigator L1_Alert_Make Main Employee
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Make employee a main customer "<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | EmployeeID | SuccessMessage                         |
      | 02/09/2021     |          3 | CFG-20009 - Workflow action completed. |

  @NGTM-10570 @Regression
  Scenario Outline: 015_Investigator L1_Alert_Unlink
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by status "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    When Open Alert
    And Unlink Alert from case
    And Logout

    Examples: 
      | CreatedBetween | ActiveInactive | AlertStatus |
      | 01/01/2023     | Active         | Linked      |

  @NGTM-10595 @Regression
  Scenario Outline: 016_Investigator L1_Alert_Add Document
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add attachment to Alert
    Then Logout

    Examples: 
      | CreatedBetween |
      | 01/09/2021     |

  @NGTM-10080 @Regression @up_wip
  Scenario Outline: 017_Investigator L1_ALM Case_Edit Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Update case details
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      |01/01/2023      | Under Investigation |

  @NGTM-10127 @Regression
  Scenario Outline: 018_Investigator L1_ALM Case_Create Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10169 @Regression
  Scenario Outline: 019_Investigator L1_ALM Case_Request Close
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Request Close case "<Name>","<Groups>"
    And Logout

    Examples: 
      | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | Name           | Groups                      |
      | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader |

  @NGTM-10312 @Regression
  Scenario Outline: 020_Investigator L1_Case_Link Customer to New Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | CustomerID       | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10340 @Regression
  Scenario Outline: 021_Investigator L1_Case_Link Account to New Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link accounts to case "<AccountNumber>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | AccountNumber   | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10365 @Regression
  Scenario Outline: 022_Investigator L1_Case_Link Transaction to New Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link transactions to case "<TransactionID>","<SuccessMessage>"
    Then Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | TransactionID    | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10742 @Regression
  Scenario Outline: 023_Investigator L1_Case_Link Employee to New Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link employee to case "<EmployeeID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | EmployeeID | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation |          5 | CFG-20009 - Workflow action completed. |

  @NGTM-10390 @Regression
  Scenario Outline: 024_Investigator L1_Case_Link Associated Party to New Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    Then Link associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName |SuccessMessage                          | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |
          
  @NGTM-10413 @Regression
  Scenario Outline: 025_Investigator L1_Case_Link Customer(s) to New Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to new case "<SuccessMessage>"
    And Validate customer details in case
    Then Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | Test%         | CFG-20009 - Workflow action completed. |

  @NGTM-10434 @Regression
  Scenario Outline: 026_Investigator L1_Case_Link Associated Partie(s) to New Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to new case "",""
    And Validate associated party in case
    Then Unlink associated party from case
    And Logout

    Examples: 
      | AssociatedPartyTaxNo | SuccessMessage                         |
      |     %1%              | CFG-20009 - Workflow action completed. |

  @NGTM-10440 @Regression
  Scenario Outline: 027_Investigator L1_Case_Link Account(s) to New Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    And Link accounts to new case "<SuccessMessage>"
    And Validate account details in case
    Then Logout

    Examples: 
      | BranchName | SuccessMessage                         |
      | BRANCH 0012 | CFG-20009 - Workflow action completed. |

  @NGTM-10462 @Regression
  Scenario Outline: 028_Investigator L1_Case_Link Customer(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to current case "<SuccessMessage>"
    When Validate customer details in case
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CUSTOMER_NAME | SuccessMessage                         |
      |01/01/2023      | Under Investigation | A%            | CFG-20009 - Workflow action completed. |

  @NGTM-10502 @Regression
  Scenario Outline: 029_Investigator L1_Case_Link Account(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    Then Link accounts to current case
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | BranchName |
      | 11/11/2021-11/11/2021 | Under Investigation | BRANCH 0012 |

  @NGTM-10505 @Regression
  Scenario Outline: 030_Investigator L1_Case_Link Associated Partie(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to current case "<SuccessMessage>"
    And Validate associated party in case
    Then Unlink associated party from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName |SuccessMessage                          | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |AssociatedPartyTaxNo|
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |%1%|
          
  @NGTM-10525 @Regression
  Scenario Outline: 031_Investigator L1_Case_Link Customer(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to existing case "<SuccessMessage>"
    And Validate customer details in case
    Then Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | Test%         | CFG-20009 - Workflow action completed. |

  @NGTM-10542 @Regression
  Scenario Outline: 032_Investigator L1_Case_Link Account(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    And Link accounts to existing case "<SuccessMessage>"
    And Validate account details in case
    Then Logout

    Examples: 
      | BranchName | SuccessMessage                         |
      | BRANCH 0012 | CFG-20009 - Workflow action completed. |

  @NGTM-10559 @Regression
  Scenario Outline: 033_Investigator L1_Case_Link Associated Partie(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to existing case "<SuccessMessage>"
    And Validate associated party in case
    Then Unlink associated party from case
    And Logout

    Examples: 
      | AssociatedPartyTaxNo | SuccessMessage                         |
      |  %1%                 | CFG-20009 - Workflow action completed. |

  @NGTM-10777 @Regression
  Scenario Outline: 034_InvestigatorL1_Link Transaction(s) to New Case(Mass Action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionsoNewCase
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify linked transaction from case
    And Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionDate         | AccountNumber   |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | 11/10/2020-11/07/2024   |                 |

  @NGTM-10764 @Regression
  Scenario Outline: 035_InvestigatorL1_Link Transaction(s) to Existing Case (Mass Action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionsoExistingCase "<SuccessMessage>"
    Then Verify linked transaction from case
    And Logout

    Examples: 
      | TransactionDate         | AccountNumber   | SuccessMessage                         |
      | 11/10/2020-11/07/2024   |                 | CFG-20009 - Workflow action completed. |

  @NGTM-10772 @Regression
  Scenario Outline: 036_InvestigatorL1_Link Transaction(s) to Current Case(Mass Action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    When Navigate to back office -> transactions
    When SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionToCurrentCase "<SuccessMessage>"
    And Verify linked transaction from case
    Then Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionDate        | AccountNumber   |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | 11/10/2020-11/07/2024  |                 |

  @NGTM-10572 @Regression
  Scenario Outline: 037_Investigator L1_Case_Unlink Customer
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink customer from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/01/2021     | Under Investigation |

  @NGTM-10584 @Regression
  Scenario Outline: 038_Investigator L1_Case_Unlink Account
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink accounts from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 23/01/2021     | Under Investigation |

  @NGTM-10753 @Regression
  Scenario Outline: 039_Investigator L1_Case_Unlink Employee
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Link employee to case "<EmployeeID>","<SuccessMessage>"
    And UnLink employee from case
    And Logout

    Examples: 
      | CreatedBetween            | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName |SuccessMessage                          | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |EmployeeID | 
      | 01/01/2021-11/07/2024     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |5          |
    

  @NGTM-10608 @Regression
  Scenario Outline: 040_Investigator L1_Case_Unlink Associated Party
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink associated party from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      |   01/01/2023   | Under Investigation |

  @NGTM-10610 @Regression
  Scenario Outline: 041_Investigator L1_Case_Change Relationship Type of linked Associated Party
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    Then Unlink associated party from case
    When Link associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Change relationship type of associated party
    And Logout

    Examples: 
      | CreatedBetween            | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName |SuccessMessage                          | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |EmployeeID | 
      | 01/01/2021-11/07/2024     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |5          |
    
   

  @NGTM-10622 @Regression
  Scenario Outline: 042_Investigator L1_Case_Change Relationship Type of linked Customer
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink customer from case
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    Then Change relationship type of customer
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CustomerID       | SuccessMessage                         |
      | 23/02/2021     | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10760 @Regression
  Scenario Outline: 043_Investigator L1_Case_Change Relationship Type of linked Employee
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then UnLink employee from case
    And Link employee to case "<EmployeeID>","<SuccessMessage>"
    And Change relationship type of employee
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | EmployeeID | SuccessMessage                         |
      | 03/06/2021     | Under Investigation |          5 | CFG-20009 - Workflow action completed. |

  @NGTM-10636 @Regression
  Scenario Outline: 044_Investigator L1_Case_Add Note
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Add note and verify "<AddNoteText>"
    And Logout

    Examples: 
      | CreatedBetween            | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName |SuccessMessage                          | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |EmployeeID |AddNoteText              | 
      | 01/01/2021-11/07/2024     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |5          |Testing add note feature |
    

  @NGTM-10648 @Regression
  Scenario Outline: 045_Investigator L1_Case_Link to another Case (single action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select one case
    Then Link selected case to current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 03/02/2021     | Under Investigation |

  @NGTM-10660 @Regression @up_wip
  Scenario Outline: 046_Investigator L1_Case_Link to another Case (Mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    Then Link selected case to current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 03/01/2022     | Under Investigation |

  @NGTM-10674 @Regression @up_wip
  Scenario Outline: 047_Investigator L1_Case_Unlink Case from another Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    Then Link selected case to current case
    And Unlink case from current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 08/01/2022     | Under Investigation |

  @NGTM-10083 @Regression
  Scenario Outline: 048_Investigator L1_Notification_Create Notification
    Given User logs into Netreveal Application PP L1UKUser
    When Click My Notifications
    Then Send notification "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L1UKUser
    Then Validate notification sent
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10079 @Regression
  Scenario Outline: 049_Investigator L1_Disclosure_Create Disclosure
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    When Verify case creation
    Then Link customer to case "<CustomerID>","<SuccessMessage>"
    When Create disclosure "<DisclosureSubjectName>"
    Then Logout

    Examples: 
      | CASE_NAME                | CASE_DESCRIPTION         | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       | DisclosureSubjectName |
      | Test Disclosure Creation | Test Disclosure Creation | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101001 | Test 1                |

  @NGTM-10126 @fix1
  Scenario Outline: 050_Investigator L1_Disclosure_Edit
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Navigate to content -> disclosures
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<SuccessMessage>"
    And Validate subject address details "<SuccessMessage>"
    Then Validate subject other information "<SuccessMessage>"
    When Validate subject reporting details and reason "<SuccessMessage>"
    Then Logout

    Examples: 
      | CaseID | Bank_Sort_Code | SuccessMessage                         |
      |        |         100000 | CFG-20009 - Workflow action completed. |

  @NGTM-10168 
  Scenario Outline: 051_Investigator L1_Disclosure_Send for Approval
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    When Navigate to content -> disclosures
    Then Send disclosure for approval "<SuccessMessage>"
    Then Logout
#update caseid disclosure all validate but not approve in progress status
    Examples: 
      | CaseID    | SuccessMessage                         |
      |C230703400 | CFG-20009 - Workflow action completed. |

  @NGTM-10061 @Regression
  Scenario Outline: 052_search_Transactions by Transaction ID
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<Transaction ID>"
    Then Logout

    Examples: 
      | Transaction ID   |
      | TRB-KB-100000001 |

  @NGTM-10112 @Regression
  Scenario Outline: 053_search_Transactions by Transaction Date Between
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    Then Logout

    Examples: 
      | TransactionDate       | AccountNumber   |
      | 11/10/2020-11/10/2020 | ACC-AT-10101005 |

  @NGTM-10155 @Regression
  Scenario Outline: 054_search_Transactions by Value Base Currency
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByBaseCurrencyValue "<AccountNumber>","<BaseCurrencyValue>"
    Then Logout

    Examples: 
      | AccountNumber   | BaseCurrencyValue |
      | ACC-AT-10101005 | 10.00-200000.00   |

  @NGTM-10195 @Regression
  Scenario Outline: 055_search_Transactions by Originating Customer
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByOriginatingCustomer "<AccountNumber>","<OriginatingCustomer>"
    Then Logout

    Examples: 
      | AccountNumber   | OriginatingCustomer  |
      | ACC-AT-10101005 | ORIGINATOR TEST NAME |

  @NGTM-10233 @Regression
  Scenario Outline: 056_search_Transactions by Account ID
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByAccountID "<AccountNumber>"
    Then Logout

    Examples: 
      | AccountNumber   |
      | ACC-AT-10101014 |

  @NGTM-10267 @Regression
  Scenario Outline: 057_search_Transactions by Origination Date Between
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByOriginationDateBetween "<AccountNumber>","<OriginationDate1>"
    Then Logout

    Examples: 
      | AccountNumber   | OriginationDate1      |
      | ACC-AT-10101014 | 11/10/2020-11/10/2020 |

  @NGTM-10301 @Regression
  Scenario Outline: 058_search_Transactions by Beneficiary Customer
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByBeneficiaryCustomer "<AccountNumber>","<BeneficiaryCustomer>"
    Then Logout

    Examples: 
      | AccountNumber   | BeneficiaryCustomer   |
      | ACC-AT-10101014 | BENEFICIARY TEST NAME |

  @NGTM-10329 @Regression
  Scenario Outline: 059_search_Transactions by Teller ID
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTellerID "<AccountNumber>","<TellerID>"
    Then Logout

    Examples: 
      | AccountNumber   | TellerID |
      | ACC-AT-10101014 |        1 |

  @NGTM-10357 @Deffered
  Scenario Outline: 060_search_Transactions by Originating Bank
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByFirstPartBank "<AccountNumber>","<FirstPartyBank>"
    Then Logout

    Examples: 
      | AccountNumber   | FirstPartyBank                |
      | ACC-AT-10101004 | BB&T (BRANCH BANKING & TRUST) |

  @NGTM-10381 @Regression
  Scenario Outline: 061_search_Transactions by Transaction Type
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionType "<AccountNumber>","<TransactionType>","<TransactionStatus>"
    Then Logout

    Examples: 
      | AccountNumber   | TransactionType | TransactionStatus |
      | ACC-AT-10101005 | EXT             | ACTIVE            |

  @NGTM-10405 @Regression
  Scenario Outline: 062_search_Transactions by Original Currency
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByOrginalCurrency "<AccountNumber>"
    Then Logout

    Examples: 
      | AccountNumber   |
      | ACC-AT-10101005 |

  @NGTM-10426 @Regression
  Scenario Outline: 063_search_Transactions by DebitORCredit
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByDebitCredit "<AccountNumber>","<Debit_Credit>"
    Then Logout

    Examples: 
      | AccountNumber   | Debit_Credit |
      | ACC-AT-10101001 | Debit        |

  @NGTM-10455 @Regression
  Scenario Outline: 064_search_Transactions by Branch ID
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByBranchID "<AccountNumber>","<BranchID>"
    Then Logout

    Examples: 
      | AccountNumber   | BranchID |
      | ACC-AT-10101014 |   114876 |

  @NGTM-10476 @Regression
  Scenario Outline: 065_search_Transactions by Beneficiary Bank
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByCounterPartyBank "<AccountNumber>","<CounterPartyBank>"
    Then Logout

    Examples: 
      | AccountNumber   | CounterPartyBank |
      | ACC-AT-10101014 | BRANCH 0011      |

  @NGTM-10496 
  Scenario Outline: 066_search_Transactions by Transaction Status
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionStatus "<AccountNumber>","<TransactionStatus>"
    Then Logout

    Examples: 
      | AccountNumber   | TransactionStatus |
      | ACC-AT-10101014 | ACTIVE            |

  @NGTM-10516 @Regression
  Scenario Outline: 067_search_Transactions by Transaction Channel
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionChannel "<AccountNumber>","<TransactionChannel>"
    Then Logout

    Examples: 
      | AccountNumber   | TransactionChannel |
      | ACC-AT-10101014 | CHEQUE             |

  @NGTM-10059 @Regression
  Scenario Outline: 068_search_Associated Parties by Associated Party Name
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search by associated party name and verify "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    Then Logout

    Examples: 
      | AssociatedPartyFirstName | AssociatedPartyLastName |
      |  TestAuto                | AP1                     |

  @NGTM-10110 @Regression
  Scenario Outline: 069_search_Associated Parties by Occupation
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by occupation "<AssociatedPartyOccupation>"
    Then Logout

    Examples: 
      | AssociatedPartyOccupation |
      | Trading                   |

  @NGTM-10153 @Regression
  Scenario Outline: 070_search_Associated Parties by Tax Number
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    Then Logout

    Examples: 
      | AssociatedPartyTaxNo |
      |               112233 |

  @NGTM-10193 @Regression
  Scenario Outline: 071_search_Associated Parties by Primary Actvity
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by primary activity "<AssociatedPartyPrimaryActivity>"
    Then Logout

    Examples: 
      | AssociatedPartyPrimaryActivity |
      | Manufacturing                  |

  @NGTM-10231 @Regression
  Scenario Outline: 072_search_Associated Parties by Associated Party Type
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by type "<AssociatedPartyFirstName>","<AssociatedPartyType>"
    Then Logout

    Examples: 
      | AssociatedPartyFirstName | AssociatedPartyType |
      | %T%                      | Corporate           |

  @NGTM-10265 @Regression
  Scenario Outline: 073_search_Associated Parties by Source
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by source "<AssociatedPartyFirstName>","<AssociatedPartySource>"
    Then Logout

    Examples: 
      | AssociatedPartyFirstName | AssociatedPartySource |
      | %T%                      | Manual                |

  @NGTM-10299 @Regression
  Scenario Outline: 074_search_Associated Parties by Category
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And SearchAssociatedPartyByCategory "<AssociatedPartyFirstName>","<AssociatedPartyCategory>"
    Then Logout

    Examples: 
      | AssociatedPartyFirstName | AssociatedPartyCategory |
      | %T%                      | Other                   |

  @NGTM-10327 @Regression
  Scenario Outline: 075_search_Associated Parties by PEP
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by PEP "<AssociatedPartyFirstName>","<PEPStatus>"
    Then Logout

    Examples: 
      | AssociatedPartyFirstName | PEPStatus |
      | %T%                      | Yes       |

  @NGTM-10355 @Regression
  Scenario Outline: 076_search_Associated Parties by On Other Watch List
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by on other watchlist "<AssociatedPartyFirstName>","<OnOtherWatchlist>"
    Then Logout

    Examples: 
      | AssociatedPartyFirstName | OnOtherWatchlist |
      | %T%                      | Yes              |

  @NGTM-10379 @Regression
  Scenario Outline: 077_search_Associated Parties by Sanctioned
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by sanctioned "<AssociatedPartyFirstName>","<SanctionedStatus>"
    Then Logout

    Examples: 
      | AssociatedPartyFirstName | SanctionedStatus |
      | %T%                      | Yes              |

  @NGTM-10403 @Regression @up_wip
  Scenario Outline: 078_search_Associated Parties by Bankrupt
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by bankrupt "<AssociatedPartyFirstName>","<Bankrupt>"
    Then Logout

    Examples: 
      | AssociatedPartyFirstName | Bankrupt |
      | %T%                      | Yes      |

  @NGTM-10062 @Regression @up_wip
  Scenario Outline: 079_search_disclosure by case ID
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by case ID "<CaseID>"
    Then Logout

    Examples: 
      | CaseID     |
      | C%         |

  @NGTM-10113 @Fix
  Scenario Outline: 080_search_disclosure by case name
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by case name "<CaseName>"
    Then Logout

    Examples: 
      | CaseName |
      | New Case |

  @NGTM-10530 @Regression
  Scenario Outline: 081_search_disclosure by Branch Sort Code
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by sort code "<Bank_Sort_Code>"
    Then Logout

    Examples: 
      | Bank_Sort_Code |
      |         111111 |

  @NGTM-10156 @Regression @up_wip @Regression1
  Scenario Outline: 082_search_disclosure by created between
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    When Navigate to group work -> all disclosures
    And Search disclosure by date created between "<CreatedBetween>"
    Then Logout

    Examples:            
      | UserName         | Alert_Description | AlertTypeOrSubType          | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction | Reason                                  | FolderName   | FromStatus             | ToStatus               | Consent | Category      | SARID  | CreatedBetween        |
      | l2investigatoruk | Test              | AML - Correspondent Banking | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Pending   | 5 Days - Core Investigations ACU Chaser | LBGAML-28622 | Disclosure in Progress | Disclosure in Progress | Consent | Adverse Media | 112233 |17/11/2023|

  @NGTM-10196 @Regression @up_wip
  Scenario Outline: 083_search_disclosure by last updated between
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    When Navigate to group work -> all disclosures
    And Search disclosure by date created between "<UpdatedBetween>"
    Then Logout

    Examples:            
      | UserName         | Alert_Description | AlertTypeOrSubType          | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction | Reason                                  | FolderName   | FromStatus             | ToStatus               | Consent | Category      | SARID  | UpdatedBetween        |
      | l2investigatoruk | Test              | AML - Correspondent Banking | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Pending   | 5 Days - Core Investigations ACU Chaser | LBGAML-28622 | Disclosure in Progress | Disclosure in Progress | Consent | Adverse Media | 112233 | 17/11/2021|


  @NGTM-10234 @Regression
  Scenario Outline: 084_search_disclosure by Disclosure ID
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID "<DisclosureID>"
    Then Logout

    Examples: 
      | DisclosureID |
      |         1010 |

  @NGTM-10268 @Regression
  Scenario Outline: 085_search_disclosure by SAR Type
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by SAR type "<SARType>"
    Then Logout

    Examples: 
      | SARType         |
      | NCA Disclosures - Legacy Email |

  @NGTM-10302 @Regression
  Scenario Outline: 086_search_disclosure by Disclosure Status
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedBetween>"
    Then Logout

    Examples: 
      | DisclosureStatus |CreatedBetween|
      | New              ||

  @NGTM-10330 @Regression @up_wip
  Scenario Outline: 087_search_disclosure by Type Sub-type
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by type "<TypeSubType>","<DisclosureStatus>"
    Then Logout

    Examples: 
      | TypeSubType               | DisclosureStatus |
      | AML - Suspicious Activity | New              |

  @NGTM-10358 @Regression
  Scenario Outline: 088_search_disclosure by Organization Unit
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by Org Unit "<ORGANIZATION_UNIT>"
    Then Logout

    Examples: 
      | ORGANIZATION_UNIT |
      | United Kingdom    |

  @NGTM-10382 @Regression @up_wip
  Scenario Outline: 089_search_disclosure by Subject Name
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by subject name "<DisclosureSubjectName>"
    Then Logout

    Examples: 
      | DisclosureSubjectName |
      | Test 1                |

  @NGTM-10406 @Regression
  Scenario Outline: 090_search_disclosure by Subject ID
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by subject ID "<DisclosureSubjectID>"
    Then Logout

    Examples: 
      | DisclosureSubjectID |
      | CUST-CT-10101001    |

  @NGTM-10427 @Regression
  Scenario Outline: 091_search_disclosure by Account ID
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by account ID "<DisclosureAccountID>"
    Then Logout

    Examples: 
      | DisclosureAccountID |
      |            23456789 |

  @NGTM-10456 @Regression
  Scenario Outline: 092_search_disclosure by Created By
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by created by L1UK "<DisclosureCreatedBy>"
    Then Logout

    Examples: 
      | DisclosureCreatedBy |
      | L2 Investigator UK  |

  @NGTM-10477 @Regression
  Scenario Outline: 093_search_disclosure by Actioned By
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by updated by "<DisclosureUpdatedBy>"
    Then Logout

    Examples: 
      | DisclosureUpdatedBy |
      | L2 Investigator UK  |

  @NGTM-10497 @Regression
  Scenario Outline: 094_search_disclosure by Assigned to
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by assigned to "<DisclosureAssignedTo>"
    Then Logout

    Examples: 
      | DisclosureAssignedTo |
      | L2 Investigator UK   |

  @NGTM-10517
  Scenario: 095_search_disclosure by Consent required
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by consent required flag
    Then Logout

  @NGTM-10601 @Regression
  Scenario Outline: 096_Investigator L1_Alerts_Create Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Logout

    Examples: 
      | Alert_Description                       | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | 096_FLM_Alert_Link Account to New Alert | United Kingdom |            111111 |     |          |              |             |            |              |          |        |

  @NGTM-10082 @Regression
  Scenario Outline: 097_Investigator L1_AML Alerts_Create Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | Testing Alert Creation 1 | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        |

  @NGTM-10207 @Regression
  Scenario Outline: 098_Investigator L1_Alert_Link Account to Current Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    #And Navigate to back office -> accounts
    #And SearchAccountBySortCode "<Bank_Sort_Code>"
    #And OpenAccount
    #And LinkAccountsToCurrentAlert
    Then Logout

    Examples: 
      | CreatedBetween | Bank_Sort_Code |
      | 01/03/2021     |           1812 |

  @NGTM-10279 @Regression
  Scenario Outline: 099_Investigator L1_Alert_Unlink Customer From Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Unlink customer from Alert "<CustomerID>"
    Then Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         | CustomerID       |
      | 01/03/2021     | CUST-CT-10101001 | CFG-20009 - Workflow action completed. | CUST-CT-10101001 |

  @NGTM-10311 @Regression
  Scenario Outline: 100_Investigator L1_Alert_Unlink Account From Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Unlink account from Alert "<CustomerID>","<AccountNumber>"
    Then Logout

    Examples: 
      | CreatedBetween | AccountNumber   | SuccessMessage                         | CustomerID | AccountNumber   |
      | 01/09/2021     | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |            | ACC-AT-10101001 |

  @NGTM-10339 @Regression
  Scenario Outline: 101_Investigator L1_Alert_Unlink Associated Party From Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Unlink associated party from Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    Then Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | 01/03/2021     |        TestAutoRelAlert  |    AP                     | CFG-20009 - Workflow action completed. |

  @NGTM-10446 @Regression
  Scenario Outline: 102_Investigator L1_Alert_Link to New Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action
    And Link Alert to new case 
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|

  @NGTM-10468 @Fix
  Scenario Outline: 103_Investigator L1_Alert_Link to Existing Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Link my Alert to existing case "<CaseID>"
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               | CaseID   |
      | 20/09/2021     |             | Active         | Triage,To Be Investigated | CaseID 4 |

  @NGTM-10488 @Regression
  Scenario Outline: 104_Investigator L1_Alert_Link to  Current Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               |
      | 21/12/2021     | Under Investigation | 21/12/2021     | MANUAL      | Active         |       To Be Investigated |

  @NGTM-10582 @Regression
  Scenario Outline: 105_Investigator L1_Alert_Assign to Me
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to group work -> all Alerts -> search all Alerts    
    And Search Alert by Alert ID ""
    And Click assign to me and verify "<SuccessMessage>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |
      | 09/12/2021     |             | Active         | New         | CFG-20009 - Workflow action completed. |Test              | AML - Manual SAR   | United Kingdom |            111111 |
      
  @NGTM-10633 @Regression
  Scenario Outline: 106_Investigator_L1_Unlink Employee From Alert
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Unlink employee from Alert "<EmployeeID>"
    Then Logout

    Examples: 
      | CreatedBetween | EmployeeID | SuccessMessage                         |
      | 01/03/2021     |          7 | CFG-20009 - Workflow action completed. |

  @NGTM-10537 @Regression
  Scenario Outline: 107_Delete Notifications for L1
    Given User logs into Netreveal Application PP L1UKUser
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    Then DeleteNotification "<SuccessMessage>"
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10656 @Regression
  Scenario Outline: 108_undelete a notification for L1
    Given User logs into Netreveal Application PP L1UKUser
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    And DeleteNotification "<SuccessMessage>"
    And UnDeleteNotification "<SuccessMessage>"
    Then Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10682 @Regression
  Scenario Outline: 109_Mark as UnRead for L1
    Given User logs into Netreveal Application PP L1UKUser
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    And ReadNotification
    Then MarkNotificationAsUnRead
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10129 @Regression
  Scenario Outline: 110_Investigator L1_AML Alert_Assign to Me
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to group work -> all Alerts -> search all Alerts    
    And Search Alert by Alert ID ""
    And Click assign to me and verify "<SuccessMessage>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |
      | 09/12/2021     |             | Active         | New         | CFG-20009 - Workflow action completed. |Test              | AML - Manual SAR   | United Kingdom |            111111 |

  @NGTM-10171 @Regression
  Scenario Outline: 111_Investigator L1_AML Alert_Close as non suspicious
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Request close Alert "<AssignedTo>","<Groups>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | AssignedTo     | Groups                      |
      | 01/01/2021     | MANUAL      | Active         | Triage      | Team Leader UK | GG_NetReveal_UK_Team_Leader |

  @NGTM-10209 @Regression
  Scenario Outline: 112_Investigator L1_AML Alert_Link to New Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Link Alert to new case
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      | 01/09/2021     |             | Active         | Triage      |

  @NGTM-10244 @Regression @up_wip
  Scenario Outline: 113_Investigator L1_AML Alert_Link to New Case (mass action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Select three Alerts "<AlertID>"
    And Link Alert to new case mass
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               | AlertID |
      | 01/07/2021     | MANUAL      | Active         |        To Be Investigated |         |

  @NGTM-10281 @Regression
  Scenario Outline: 114_Investigator L1_AML Alert_Link to Existing Case (My Alerts)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action
    And Click key action "Link to Existing Case"    
    And Search by case ID and verify ""
    And Open existing case to link
    And Fill mandatory action comment fields and click on save "Link to Existing Case", "To Be Investigated", ""   
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|


  @NGTM-10313 @Regression @up_wip
  Scenario Outline: 115_Investigator L1_AML Alert_Link to Existing Case (Any Alert List)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action 
    And Click key action "Link to Existing Case"    
    And Search by case ID and verify ""
    And Open existing case to link
    And Fill mandatory action comment fields and click on save "Link to Existing Case", "To Be Investigated", ""
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|

    
  @NGTM-10341 @Regression @up_wip
  Scenario Outline: 116_Investigator L1_AML Alert_Link to Existing Case (Alert Details)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action 
    And Link Alert to existing case "<SuccessMessage>"
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|
    
    
  @NGTM-10366 @Regression
  Scenario Outline: 117_Investigator L1_AML Alert_Link to Current Case (Alert Tab)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|
    

  @NGTM-10391 @Regression @up_wip
  Scenario Outline: 118_Investigator L1_AML Alert_Link to Current Case (Key Action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action   
    And Link Alert to current case "<SuccessMessage>"
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|
    
  @NGTM-10414 @Regression
  Scenario Outline: 119_Investigator L1_AML Alert_Link to Current Case (Related Alerts)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Create Alert on customer
    And Make customer a main customer
    And Link related Alert to current case
    Then Logout

    Examples: 
      | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       |
      | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101001 |

  @NGTM-10435 @Regression @up_wip
  Scenario Outline: 120_Investigator L1_AML Alert_Link to Current Case (Any other list)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|
    
  @NGTM-10441 @Regression
  Scenario Outline: 121_Investigator L1_AML Alert_Unlink
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Unlink Alert from case
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus       |
      | 20/09/2020     |             | Active         |            Linked |

  @NGTM-10463 @Regression
  Scenario Outline: 122_Investigator L1_AML Alert_Unlink
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Request close Alert "<AssignedTo>","<Groups>"
    Then Logout

    Examples: 
      | Alert_Description      | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssignedTo     | Groups                      |
      | Testing Alert Creation | United Kingdom |            111111 |     |          |              |             |            |              |          |        | Team Leader UK | GG_NetReveal_UK_Team_Leader |

  @NGTM-10085 @Regression
  Scenario Outline: 123_Create Notifications for L1
    Given User logs into Netreveal Application PP L1UKUser
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    Then Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10046 @Regression
  Scenario Outline: 124_Investigator_L1_Assign Case
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    Then Assign case "<Name>"
    And Navigate to group work -> all cases
    And Verify assign case "<Name>"
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction | Name               |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|L1 Investigator UK |


  @NGTM-10098 @Regression
  Scenario Outline: 125_Investigator_L1_Assign Cases(Mass Action)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by assigned to and verify "<AssignedTo>"
    And Filter case by case status "<CaseStatus>"
    Then Select three cases
    And Assign case mass action "<Name>"
    And Logout

    Examples: 
      | AssignedTo         | CaseStatus          | Name               |
      | L2 Investigator UK | Under Investigation | L1 Investigator UK |

  @NGTM-10371 @Regression
  Scenario Outline: 126_Investigator_L1_Close (Close Requested to Close)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Request Close case "<Name>","<Groups>"
    And Logout
    And User logs into Netreveal Application PP L2UKUser
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | SuccessMessage                         | Name           | Groups                      | CaseClosing_Reason     | CreatedBetween | CaseStatus      |
      |           | To be investigated for Closed | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader | Investigation Complete | 01/07/2020     | Close Requested |

  @NGTM-10418 @Regression
  Scenario Outline: 127_Supervisor_Close (Close Requested to Close)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Request Close case "<Name>","<Groups>"
    And Logout
    And User logs into Netreveal Application PP SupervisorUKUser
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | SuccessMessage                         | Name           | Groups                      | CaseClosing_Reason     | CreatedBetween | CaseStatus      |
      |           | To be investigated for Closed | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader | Investigation Complete | 01/03/2021     | Close Requested |

  @NGTM-10457 @Regression
  Scenario Outline: 128_Front Line Manager_Close (Close Requested to Close)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Request Close case "<Name>","<Groups>"
    And Logout
    And User logs into Netreveal Application PP TechOpsManagerUKUser
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | SuccessMessage                         | Name           | Groups                      | CaseClosing_Reason     | CreatedBetween | CaseStatus      |
      |           | To be investigated for Closed | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader | Investigation Complete | 12/08/2021     | Close Requested |

  @NGTM-10716 @Regression
  Scenario Outline: 129_Mark as Read for L1
    Given User logs into Netreveal Application PP L1UKUser
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    Then ReadNotification
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |
