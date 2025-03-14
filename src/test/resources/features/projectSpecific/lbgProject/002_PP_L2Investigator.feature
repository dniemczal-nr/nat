Feature: Validate the navigations of Netreveal application

  @NGTM-10086 @Regression
  Scenario Outline: 001_Investigator L2_Alert_Link Customer to New Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Unlink customer from Alert "<CustomerID>"
    Then Logout

    Examples: 
      | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10131 @Regression
  Scenario Outline: 002_Investigator L2_Alert_Link Account to New Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Logout

    Examples: 
      | Alert_Description                       | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AccountNumber   | SuccessMessage                         |
      | 002_FLM_Alert_Link Account to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10675 @Regression
  Scenario Outline: 003_Investigator L2_Alert_Link Employee to Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Unlink employee from Alert "<EmployeeID>"
    And Logout

    Examples: 
      | Alert_Description                       | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | EmployeeID | SuccessMessage                         |
      | 003_FLM_Alert_Link Account to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        |          3 | CFG-20009 - Workflow action completed. |

  @NGTM-10173 @Regression
  Scenario Outline: 004_Investigator L2_Alert_Link Associated Party to New Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Logout

    Examples: 
      | Alert_Description                       | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | 004_FLM_Alert_Link Account to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | Test                     | Corp4                   | CFG-20009 - Workflow action completed. |

  @NGTM-10211 @Regression
  Scenario Outline: 005_Investigator L2_Alert_Link Customer to Current Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         |
      | 01/09/2021     | CUST-CT-10101002 | CFG-20009 - Workflow action completed. |

  @NGTM-10246 @Regression
  Scenario Outline: 006_Investigator L2_Alert_Link Customer(s) to Current Alert (Mass Action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to current Alert "<SuccessMessage>"
    And Verify linked customer from Alert

    # And Logout
    Examples: 
      | CreatedBetween | CUSTOMER_NAME | SuccessMessage                         |
      | 01/09/2021     | TEST%         | CFG-20009 - Workflow action completed. |

  @NGTM-10283 @Regression
  Scenario Outline: 007_Investigator L2_Alert_Link Account to Current Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Navigate to back office -> accounts
    #And SearchAccountBySortCode "<Bank_Sort_Code>"
    #And OpenAccount
    #Then LinkAccountsToCurrentAlert
    And Logout

    Examples: 
      | CreatedBetween | Bank_Sort_Code | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         |
      | 07/06/2021     |           1812 | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. |

  @NGTM-10314 @Regression
  Scenario Outline: 008_Investigator L2_Alert_Link Associated Partie(s) to Current Alert (Mass Action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    #When Navigate to group work -> all Alerts -> search all Alerts
    #Then Search Alert by active status "<CreatedBetween>"
    #When Open Alert
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to current Alert "<SuccessMessage>"
    And Verify linked associated party from Alert
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyTaxNo | SuccessMessage                         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         |
      | 01/08/2021     | %1%                  | CFG-20009 - Workflow action completed. | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. |

  @NGTM-10342 @Regression
  Scenario Outline: 009_Investigator L2_Alert_Unlink Customer
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Unlink customer from Alert "<CustomerID>"
    And Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         |
      | 01/11/2021     | CUST-CT-10101003 | CFG-20009 - Workflow action completed. |

  @NGTM-10367 @Regression
  Scenario Outline: 010_Investigator L2_Alert_Unlink Account
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Unlink account from Alert "<CustomerID>","<AccountNumber>"
    And Logout

    Examples: 
      | CreatedBetween | AccountNumber   | SuccessMessage                         | CustomerID |
      | 01/11/2021     | ACC-AT-10101002 | CFG-20009 - Workflow action completed. |            |

  @NGTM-10687 @Regression
  Scenario Outline: 011_Investigator L2_Alert_Unlink Employee
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Unlink employee from Alert "<EmployeeID>"
    And Logout

    Examples: 
      | CreatedBetween | EmployeeID | SuccessMessage                         |
      | 01/10/2021     |          3 | CFG-20009 - Workflow action completed. |

  @NGTM-10392 @Regression
  Scenario Outline: 012_Investigator L2_Alert_Unlink Associated Party
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Unlink associated party from Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         |
      | 01/12/2021     | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. |

  @NGTM-10436 @Regression
  Scenario Outline: 013_Investigator L2_Alert_Add Note
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    #When Navigate to group work -> all Alerts -> search all Alerts
    #Then Search Alert by active status "<CreatedBetween>"
    #When Open Alert
    Then Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    When Add note to Alert
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |
      | 01/01/2023     | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Test              | AML - Manual SAR   | United Kingdom |            111111 |

  @NGTM-10506 @Regression @up_wip
  Scenario Outline: 014_Investigator L2_Alert_CreateORAdd Associated Party
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName |
      | 01/09/2021     |                          |                         |

  @NGTM-10585 @Regression
  Scenario Outline: 015_Investigator L2_Alert_Send Notification
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Select three Alerts "<AlertID>"
    And Send notification "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L1UKUser
    Then Validate notification sent
    And Logout

    Examples: 
      | CreatedBetween | AlertID | Name               | SuccessMessage                         |
      | 02/09/2021     |         | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10709 @Regression
  Scenario Outline: 016_Investigator L2_Alert_Link Transaction to New Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10721 @Regression
  Scenario Outline: 017_Investigator L2_Alert_Link Transaction to Current Alert (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionToCurrentAlert "<SuccessMessage>"
    And Verify linked transaction from Alert
    Then Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionDate | AccountNumber   | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        | 11/10/2020      | ACC-AT-10101014 | CFG-20009 - Workflow action completed. |

  @NGTM-10732 @Regression
  Scenario Outline: 018_Investigator L2_Alert_Unlink Transaction
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Unlink transaction from Alert "<TransactionID>"
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10743 @Regression
  Scenario Outline: 019_Investigator L2_Alert_Change Relationship Type of Transaction
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Change relationship type of Alert transaction
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10598 @Regression
  Scenario Outline: 020_Investigator L2_Alert_Change Relationship Type of Account
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Change relationship type of Alert account
    And Logout

    Examples: 
      | CreatedBetween | AccountNumber   | SuccessMessage                         |
      | 01/05/2021     | ACC-AT-10101003 | CFG-20009 - Workflow action completed. |

  @NGTM-10611 @Regression
  Scenario Outline: 021_Investigator L2_Alert_Make Main Customer
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Make customer a main customer
    And Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         |
      | 01/04/2021     | CUST-CT-10101004 | CFG-20009 - Workflow action completed. |

  @NGTM-10698 @Regression
  Scenario Outline: 022_Investigator L2_Alert_Make Main Employee
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Make employee a main customer "<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | EmployeeID | SuccessMessage                         |
      | 01/09/2021     |          5 | CFG-20009 - Workflow action completed. |

  @NGTM-10649 @Regression
  Scenario Outline: 023_Investigator L2_Alert_Add Document
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add attachment to Alert
    Then Logout

    Examples: 
      | CreatedBetween |
      | 01/02/2021     |

  @NGTM-10088 @Regression @up_wip
  Scenario Outline: 024_Investigator L2_ALM Case_Edit Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Update case details
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 06/01/2022     | Under Investigation |

  @NGTM-10133 @Regression
  Scenario Outline: 025_Investigator L2_ALM Case_Create Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10315 @Regression
  Scenario Outline: 026_Investigator L2_Case_Link Customer to New Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | CustomerID       | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation | CUST-CT-10101005 | CFG-20009 - Workflow action completed. |

  @NGTM-10343 @Regression
  Scenario Outline: 027_Investigator L2_Case_Link Account to New Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link accounts to case "<AccountNumber>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AccountNumber   | SuccessMessage                         |
      | 01/05/2021     | Under Investigation | ACC-AT-10101004 | CFG-20009 - Workflow action completed. |

  @NGTM-10765 @Regression
  Scenario Outline: 028_Investigator L2_Case_Link Employee to New Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link employee to case "<EmployeeID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | EmployeeID | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation |          5 | CFG-20009 - Workflow action completed. |

  @NGTM-10368 @Regression
  Scenario Outline: 029_Investigator L2_Case_Link Associated Party to New Case
    Given User logs into Netreveal Application PP L2UKUser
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
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |

  @NGTM-10393 @Regression
  Scenario Outline: 030_Investigator L2_Case_Link Customer(s) to New Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to new case "<SuccessMessage>"
    And Validate customer details in case
    Then Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | Test%         | CFG-20009 - Workflow action completed. |

  @NGTM-10415 @Regression
  Scenario Outline: 031_Investigator L2_Case_Link Associated Partie(s) to New Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to new case "<CaseType>","<Consent>"
    And Validate associated party in case
    Then Unlink associated party from case
    And Logout

    Examples: 
      | AssociatedPartyTaxNo | CaseType   |
      | %1%                  | Manual SAR |

  @NGTM-10437 @Regression
  Scenario Outline: 032_Investigator L2_Case_Link Account(s) to New Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    And Link accounts to new case "<SuccessMessage>"
    And Validate account details in case
    Then Logout

    Examples: 
      | BranchName | SuccessMessage                         |
      | BRANCH 0012 | CFG-20009 - Workflow action completed. |

  @NGTM-10439 @Regression
  Scenario Outline: 033_Investigator L2_Case_Link Customer(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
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
      | CreatedBetween        | CaseStatus          | CUSTOMER_NAME | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation | A%            | CFG-20009 - Workflow action completed. |

  @NGTM-10483 @Regression
  Scenario Outline: 034_Investigator L2_Case_Link Associated Partie(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to current case "<SuccessMessage>"
    And Validate associated party in case
    Then Unlink associated party from case
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | AssociatedPartyTaxNo | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation | %1%                  | CFG-20009 - Workflow action completed. |

  @NGTM-10503 @Regression
  Scenario Outline: 035_Investigator L2_Case_Link Customer(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to existing case "<SuccessMessage>"
    And Validate customer details in case
    Then Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | Test%         | CFG-20009 - Workflow action completed. |

  @NGTM-10523 @Regression
  Scenario Outline: 036_Investigator L2_Case_Link Account(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    And Link accounts to existing case "<SuccessMessage>"
    And Validate account details in case
    Then Logout

    Examples: 
      | BranchName | SuccessMessage                         |
      | BRANCH 0012 | CFG-20009 - Workflow action completed. |

  @NGTM-10541 @Regression
  Scenario Outline: 037_Investigator L2_Case_Link Associated Partie(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to existing case "<SuccessMessage>"
    And Validate associated party in case
    Then Unlink associated party from case
    And Logout

    Examples: 
      | AssociatedPartyTaxNo | SuccessMessage                         |
      | %1%                  | CFG-20009 - Workflow action completed. |

  @NGTM-10557 @Regression
  Scenario Outline: 038_Investigator L2_Case_Unlink Customer
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink customer from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/12/2021     | Under Investigation |

  #Below Scenario is removed from regression due to flaky test data
  #This scenario is coverd under the part of NCA
  @NGTM-10571
  Scenario Outline: 039_Investigator L2_Case_Unlink Account
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink accounts from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 03/09/2021     | Under Investigation |

  @NGTM-10771 @Regression
  Scenario Outline: 040_Investigator L2_Case_Unlink Employee
    Given User logs into Netreveal Application PP L2UKUser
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
    Then UnLink employee from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 |

  @NGTM-10583 @Regression
  Scenario Outline: 041_Investigator L2_Case_Unlink Associated Party
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Link associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Unlink associated party from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 |

  @NGTM-10596 @Regression
  Scenario Outline: 042_Investigator L2_Case_Change Relationship Type of linked Associated Party
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Link associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Change relationship type of associated party
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 |

  @NGTM-10609 @Regression
  Scenario Outline: 043_Investigator L2_Case_Change Relationship Type of linked Customer
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    Then Change relationship type of customer
    #And LinkAssociatedPartyToCase "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    #		And ChangeRelationshipTypeOfAssociatedParty
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID | CustomerID       |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 | CUST-CT-10101006 |

  @NGTM-10776 @Regression
  Scenario Outline: 044_Investigator L2_Case_Change Relationship Type of linked Employee
    Given User logs into Netreveal Application PP L2UKUser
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
    And Change relationship type of employee
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID | CustomerID       |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 | CUST-CT-10101006 |

  @NGTM-10621 @Regression
  Scenario Outline: 045_Investigator L2_Case_Add Note
    Given User logs into Netreveal Application PP L2UKUser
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
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID | CustomerID       |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 | CUST-CT-10101006 |

  @NGTM-10634 @Regression
  Scenario Outline: 046_Investigator L2_Case_Link to another Case (single action)
    Given User logs into Netreveal Application PP L2UKUser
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
      | 03/09/2021     | Under Investigation |

  @NGTM-10647 @Regression
  Scenario Outline: 047_Investigator L2_Case_Link to another Case (Mass action)
    Given User logs into Netreveal Application PP L2UKUser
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
      | 03/02/2021     | Under Investigation |

  @NGTM-10659 @Regression
  Scenario Outline: 048_Investigator L2_Case_Unlink Case from another Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    Then Link selected case to current case
    And Unlink case from current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID | CustomerID       |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 | CUST-CT-10101006 |

  @NGTM-10707 @Regression
  Scenario Outline: 049_Investigator L2_Case_Add Associated Party
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Link associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Unlink associated party from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID | CustomerID       |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 | CUST-CT-10101006 |

  @NGTM-10719 @Regression
  Scenario Outline: 050_Investigator L2_Case_Create Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    When Verify case creation
    Then Logout

    Examples: 
      | CASE_NAME                | CASE_DESCRIPTION         | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | Test Disclosure Creation | Test Disclosure Creation | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10730 @Regression
  Scenario Outline: 051_Investigator L2_Case_Move to pending
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    Then Move case to Pending state
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | EmployeeID | CustomerID       |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |          5 | CUST-CT-10101006 |

  @NGTM-10741 @Regression
  Scenario Outline: 052_Investigator L2_Case_Info Received
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Move case to Pending state
    Then Move case from Pending to Under Investigation state using Info Received
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 03/03/2021     | Under Investigation |

  @NGTM-10498 @Regression
  Scenario Outline: 053_Investigator L2_Case_Link Transaction to New Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectOneTranscation
    And LinkTransactionsoNewCase
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Logout

    Examples: 
      | TransactionDate | AccountNumber   | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | 11/10/2020      | ACC-AT-10101014 | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10788 @Regression
  Scenario Outline: 054_Investigator L2_Case_Link Transaction(s) to New Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionsoNewCase
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Logout

    Examples: 
      | TransactionDate | AccountNumber   | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | 11/10/2020      | ACC-AT-10101014 | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10791 @Regression
  Scenario Outline: 055_Investigator L2_Case_Link Transactions(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionToCurrentCase "<SuccessMessage>"
    And Verify linked transaction from case
    Then Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionDate | AccountNumber   | SuccessMessage                         |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | 11/10/2020      | ACC-AT-10101014 | CFG-20009 - Workflow action completed. |

  @NGTM-10785 @Regression
  Scenario Outline: 056_Investigator L2_Case_Link Transaction(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionsoNewCase
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify linked transaction from case
    And Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionDate       | AccountNumber |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | 11/10/2020-11/07/2024 |               |

  @NGTM-10795 @Regression
  Scenario Outline: 057_Investigator L2_Case_Unlink Transaction
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    When Link transactions to case "<TransactionID>","<SuccessMessage>"
    Then Unlink transaction from case "<TransactionID>"
    Then Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionID    | SuccessMessage                         | TransactionID    |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TRB-KB-100000001 | CFG-20009 - Workflow action completed. | TRB-KB-100000001 |

  @NGTM-10752 @Regression
  Scenario Outline: 058_Investigator L2_Case_Close Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Close case "<CaseClosing_Reason>","<SuccessMessage>"
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CaseClosing_Reason     | SuccessMessage                         |
      | 03/06/2021     | Under Investigation | Investigation Complete | CFG-20009 - Workflow action completed. |

  @NGTM-10176 @Regression
  Scenario Outline: 059_Investigator L2_ALM Alert_Assign to Me
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    Then Click assign to me and verify "<SuccessMessage>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         |
      | 03/03/2021     |             | Active         | New         | CFG-20009 - Workflow action completed. |

  @NGTM-10214 @Regression
  Scenario Outline: 060_Investigator L2_ALM Alert_Close as non suspicious
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Close Alert as non suspicious
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      | 01/09/2021     |             | Active         | Triage      |

  @NGTM-10249 @Regression
  Scenario Outline: 061_Investigator L2_ALM Alert_Link to New Case
    Given User logs into Netreveal Application PP L2UKUser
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
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | CaseID | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |

  @NGTM-10286 @Regression
  Scenario Outline: 062_Investigator L2_ALM Alert_Link to New Case (mass action)
    Given User logs into Netreveal Application PP L2UKUser    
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
      
  @NGTM-10316 @Regression
  Scenario Outline: 063_Investigator L2_ALM Alert_Link to Existing Case (My Alerts)
    Given User logs into Netreveal Application PP L2UKUser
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
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | CaseID | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | CaseID |
      | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |        |

  @NGTM-10344 @Regression
  Scenario Outline: 064_Investigator L2_ALM Alert_Link to Existing Case (Any Alert List)
    Given User logs into Netreveal Application PP L2UKUser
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
    Then Validate linked Alerts from case
    Then Unlink Alert from current Alert
    Then Logout

    Examples: 
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | CaseID | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | CaseID |
      | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |        |

  @NGTM-10369 @Regression
  Scenario Outline: 065_Investigator L2_ALM Alert_Link to Existing Case (Alert Details)
    Given User logs into Netreveal Application PP L2UKUser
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
    Then Validate linked Alerts from case
    Then Unlink Alert from current Alert
    Then Logout

    Examples: 
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | CaseID | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | CaseID |
      | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |        |

  @NGTM-10394 @Regression
  Scenario Outline: 066_Investigator L2_ALM Alert_Link to Current Case (Alert Tab)
    Given User logs into Netreveal Application PP L2UKUser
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
    Then Validate linked Alerts from case
    Then Unlink Alert from current Alert
    And Logout

    Examples: 
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | CaseID | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | CaseID |
      | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |        |

  @NGTM-10416 @Regression
  Scenario Outline: 067_Investigator L2_ALM Alert_Link to Current Case (Key Action)
    Given User logs into Netreveal Application PP L2UKUser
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
    Then Validate linked Alerts from case
    Then Unlink Alert from current Alert
    And Logout

    Examples: 
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | CaseID | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | CaseID |
      | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |        |

  @NGTM-10438 @Regression
  Scenario Outline: 068_Investigator L2_ALM Alert_Link to Current Case (Related Alerts)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    When Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Create Alert on customer
    Then Make customer a main customer
    When Link related Alert to current case
    Then Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101001 |

  @NGTM-10460 @Regression
  Scenario Outline: 069_Investigator L2_ALM Alert_Link to Current Case (Any other list)
    Given User logs into Netreveal Application PP L2UKUser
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
    Then Validate linked Alerts from case
    Then Unlink Alert from current Alert
    And Logout

    Examples: 
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | CaseID | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | CaseID |
      | Test              | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |        |

  @NGTM-10482 @Regression
  Scenario Outline: 070_Investigator L2_ALM Alert_Unlink
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Unlink Alert from case
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      | 03/09/2021     |             | Active         | Linked      |

  @NGTM-10091 @Regression
  Scenario Outline: 071_Investigator L2_Notification_Create Notification
    Given User logs into Netreveal Application PP L2UKUser
    When Click My Notifications
    Then Send notification "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L1UKUser
    Then Validate notification sent
    Then Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10092 @Regression
  Scenario Outline: 072_Investigator L2_Disclosure_Create Disclosure
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    When Verify case creation
    Then Link customer to case "<CustomerID>","<SuccessMessage>"
    When Create disclosure "<DisclosureSubjectName>"
    Then Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       | SuccessMessage                         | DisclosureSubjectName |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101002 | CFG-20009 - Workflow action completed. | Test 2                |

  #Below Scenario is covered under the part of NCA
  @NGTM-10136
  Scenario Outline: 073_Investigator L2_Disclosure_Edit
    Given User logs into Netreveal Application PP L2UKUser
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
      | CaseID   | Bank_Sort_Code | SuccessMessage                         | SuccessMessage                         | SuccessMessage                         | SuccessMessage                         |
      | CaseID 4 |         111111 | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. |

  @NGTM-10177 @Regression
  Scenario Outline: 074_Investigator L2_Disclosure_Send for Approval
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by type "<TypeSubType>","<DisclosureStatus>"
    And Click on edit in disclosures
    Then Send disclosure for approval "<SuccessMessage>"
    Then Logout

    Examples: 
      | TypeSubType      | DisclosureStatus | SuccessMessage                         |
      | AML - Manual SAR | New              | CFG-20009 - Workflow action completed. |

  @NGTM-10215 @fix
  Scenario Outline: 075_Investigator L2_Disclosure_Rework
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> disclosures: pending approval
    Then Rework disclosure and validate status "<SuccessMessage>"
    Then Logout

    Examples: 
      | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. |

  @NGTM-10250 @Regression
  Scenario Outline: 076_Investigator L2_Disclosure_Reject
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> disclosures: pending approval
    And Reject disclosure and validate status "<SuccessMessage>"
    Then Logout

    Examples: 
      | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. |

  @NGTM-10287 @fix1
  Scenario Outline: 077_Investigator L2_Disclosure_Approve
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    When Verify case creation
    And Link transactions to case "<TransactionID>","<SuccessMessage>"
    And Create disclosure "<DisclosureSubjectName>"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<SuccessMessage>"
    And Validate subject address details "<SuccessMessage>"
    Then Validate subject other information "<SuccessMessage>"
    When Validate subject account "<SuccessMessage>"
    And Validate subject transaction "<SuccessMessage>"
    And Validate subject reporting details and reason "<SuccessMessage>"
    And Send disclosure for approval "<SuccessMessage>"
    And Approve disclosure and validate status "<SuccessMessage>"
    Then Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionID    | SuccessMessage                         | DisclosureSubjectName | Bank_Sort_Code | SuccessMessage                         | SuccessMessage                         | SuccessMessage                         | SuccessMessage                         | SuccessMessage                         | SuccessMessage                         | SuccessMessage                         | SuccessMessage                         |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TRB-KB-100000001 | CFG-20009 - Workflow action completed. | Test 147              |         111111 | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. |

  @NGTM-10055 @Regression
  Scenario Outline: 078_Alerts- (Search by Alert ID)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertID>"
    And Logout

    Examples: 
      | AlertID     |
      | A2212003235 |

  @NGTM-10106 @Regression
  Scenario Outline: 079_Alerts- (Search by Assigned to)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by assigned to "<AssignedTo>"
    And Logout

    Examples: 
      | AssignedTo         |
      | L1 Investigator UK |

  @NGTM-10149 @Regression
  Scenario Outline: 080_Alerts- (Search by Created Between)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by created between date "<CreatedBetween>"
    And Logout

    Examples: 
      | CreatedBetween        |
      | 03/09/2021-03/07/2024 |

  @NGTM-10189 @Regression
  Scenario Outline: 081_Alerts- (Search by Assigned by)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by assigned by "<AssignedBy>"
    And Logout

    Examples: 
      | AssignedBy         |
      | L1 Investigator UK |

  @NGTM-10227 @Regression
  Scenario Outline: 082_Alerts- (Search by Last Updated Between)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by updated between date "<UpdatedBetween>"
    And Logout

    Examples: 
      | UpdatedBetween        |
      | 01/01/2022-01/12/2024 |

  @NGTM-10261 @Regression
  Scenario Outline: 083_Alerts- (Search by Case Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by case name "<CaseName>"
    And Logout

    Examples: 
      | CaseName |
      | New Case |

  @NGTM-10295 @Regression
  Scenario Outline: 084_Alerts- (Search by Case Identifier)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by case ID "<CaseID>"
    And Logout

    Examples: 
      | CaseID   |
      | CaseID 7 |

  @NGTM-10323 @Regression
  Scenario Outline: 085_Alerts- (Search by Main Customer Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    #below steps added by BAE
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    When Make customer a main customer
    And Logout
    And User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by customer name "<CUSTOMER_NAME>"
    And Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         | CUSTOMER_NAME |
      | 01/01/2021     | CUST-CT-10101001 | CFG-20009 - Workflow action completed. | Test 1        |

  @NGTM-10351 @Regression
  Scenario Outline: 086_Alerts- (Search by Main Customer ID)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by customer ID "<CustomerID>"
    And Logout

    Examples: 
      | CustomerID       |
      | CUST-CT-10101001 |

  @NGTM-10375 @Regression
  Scenario Outline: 087_Alerts- (Search by Main Employee Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    Then Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    Then Make employee a main customer "<SuccessMessage>"
    Then User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by main employee name "<EmployeeName>"
    And Logout

    Examples: 
      | CreatedBetween | EmployeeID | SuccessMessage                         | EmployeeName      |
      | 01/01/2021     |          3 | CFG-20009 - Workflow action completed. | ABU ILYAS AL SURI |

  @NGTM-10400 @Fix
  Scenario Outline: 088_Alerts- (Search by Main Employee ID)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by main employee ID "<EmployeeID>"
    And Logout

    Examples: 
      | EmployeeID |
      |          3 |

  @NGTM-10423 @Regression
  Scenario Outline: 089_Alerts- (Search by Source)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by source "<AlertSource>"
    And Logout

    Examples: 
      | AlertSource |
      | MANUAL      |

  @NGTM-10452 @Regression @up_wip
  Scenario Outline: 090_Alerts- (Search by Active - Inactive)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    And Search Alert by inactive status "<CreatedBetween>"
    And Logout

    Examples: 
      | CreatedBetween |
      | 21/12/2021     |

  @NGTM-10473 @Regression
  Scenario Outline: 091_Alerts- (Search by Organization Unit)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Org Unit "<ORGANIZATION_UNIT>"
    And Logout

    Examples: 
      | ORGANIZATION_UNIT |
      | United Kingdom    |

  @NGTM-10493 @Regression
  Scenario Outline: 092_Alerts- (Search by Status)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by status "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    And Logout

    Examples: 
      | CreatedBetween | ActiveInactive | AlertStatus |
      | 21/09/2021     | Active         | Triage      |

  @NGTM-10514 @Regression
  Scenario Outline: 093_Alerts- (Search by Type - Sub Type)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by type or subtype "<TypeSubType>"
    And Logout

    Examples: 
      | TypeSubType               |
      | AML - Suspicious Activity |

  @NGTM-10535 @Regression
  Scenario Outline: 094_Alerts- (Search by Score Between)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by score between values "<AlertScore>"
    And Logout

    Examples: 
      | AlertScore |
      | 100-200    |

  @NGTM-13592 @Regression
  Scenario: 095_Alerts- (Search by Priority)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by priority
    And Logout

  @NGTM-10566 @Regression
  Scenario Outline: 096_Alerts- (Search by Closed Between)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by closed between date "<ClosedBetween>"
    And Logout

    Examples: 
      | ClosedBetween         |
      | 01/01/2022-01/12/2024 |

  @NGTM-10056 @Regression
  Scenario Outline: 097_Cases- (Search by Case Identifier)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by case ID and verify "<CaseID>"
    And Logout

    Examples: 
      | CaseID   |
      | CaseID 1 |

  @NGTM-10107 @Regression
  Scenario Outline: 098_Cases- (Search by Alternate Identifier)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by alternate ID and verify "<AlternateID>"
    And Logout

    Examples: 
      | AlternateID |
      | Auto Case 1 |

  @NGTM-10150 @Regression
  Scenario Outline: 099_Cases- (Search by Case Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    And Logout

    Examples: 
      | CaseName             |
      | Automation Case Name |

  @NGTM-10190 @Regression
  Scenario Outline: 100_Cases- (Search by Assigned To)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by assigned to and verify "<AssignedTo>"
    And Logout

    Examples: 
      | AssignedTo         |
      | L1 Investigator UK |

  @NGTM-10228 @Regression
  Scenario Outline: 101_Cases- (Search by Created Between)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by created between and verify "<CreatedBetween>"
    And Logout

    Examples: 
      | CreatedBetween        |
      | 01/01/2022-01/12/2024 |

  @NGTM-10262 @Regression
  Scenario Outline: 102_Cases- (Search by Closed Between)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by closed between and verify "<ClosedBetween>"
    And Logout

    Examples: 
      | ClosedBetween         |
      | 01/01/2022-01/12/2024 |

  @NGTM-10296 @Regression
  Scenario Outline: 103_Cases- (Search by Customer Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by customer name and verify "<CUSTOMER_NAME>"
    And Logout

    Examples: 
      | CUSTOMER_NAME |
      | Test 1        |

  @NGTM-10324 @Regression
  Scenario Outline: 104_Cases- (Search by Customer ID)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by customer ID and verify "<CustomerID>"
    And Logout

    Examples: 
      | CustomerID       |
      | CUST-CT-10101004 |

  @NGTM-10352 @Fix
  Scenario Outline: 105_Cases- (Search by Account Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by account name and verify "<AccountName>"
    And Logout

    Examples: 
      | AccountName  |
      | Test User 10 |

  @NGTM-10376 @Regression
  Scenario Outline: 106_Cases - (Search by Account ID)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by account ID and verify "<AccountNumber>"
    And Logout

    Examples: 
      | AccountNumber   |
      | ACC-AT-10101010 |

  @NGTM-10453 @Regression
  Scenario Outline: 107_Cases- (Search by Type - Sub type)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by type or subtype and verify "<TypeSubType>"
    And Logout

    Examples: 
      | TypeSubType               |
      | AML - Suspicious Activity |

  @NGTM-10474 @Regression
  Scenario Outline: 108_Cases- (Search by Organization Unit)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by Org Unit and verify "<ORGANIZATION_UNIT>"
    And Logout

    Examples: 
      | ORGANIZATION_UNIT |
      | United Kingdom    |

  @NGTM-10494 @Regression
  Scenario Outline: 109_Cases- (Search by Status)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 03/09/2021     | Under Investigation |

  @NGTM-13590 @Regression
  Scenario: 110_Cases- (Search by Priority)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by priority and verify
    And Logout

  @NGTM-13591 @Regression
  Scenario: 111_Cases- (Search by Risk)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by risk and verify
    And Logout

  @NGTM-10551 @Regression
  Scenario Outline: 112_Cases- (Search by Description)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    Then Search case by description and verify "<CASE_DESCRIPTION>"
    And Logout

    Examples: 
      | CASE_DESCRIPTION |
      | Automation Case  |

  @NGTM-10057 @Regression
  Scenario Outline: 113_Customer- (Search by Customer ID)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by customer ID "<CustomerID>"
    And Logout

    Examples: 
      | CustomerID       |
      | CUST-CT-10101005 |

  @NGTM-10108 @Regression
  Scenario Outline: 114_Customer- (Search by Customer Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by customer name "<CUSTOMER_NAME>"
    And Logout

    Examples: 
      | CUSTOMER_NAME |
      | Test 2        |

  @NGTM-10151 @Regression
  Scenario Outline: 115_Customer- (Search by Tax Number)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by tax number "<TaxNumber>"
    And Logout

    Examples: 
      | TaxNumber  |
      | 1111111111 |

  @NGTM-10191 @Regression
  Scenario Outline: 116_Customer- (Search by Branch Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by branch name "<Branch_Name>"
    And Logout

    Examples: 
      | Branch_Name |
      | BRANCH 0002 |

  @NGTM-10229 @Regression
  Scenario Outline: 117_Customer- (Search by Relationship Manager)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by relationship manager "<Relationship_Manager>"
    And Logout

    Examples: 
      | Relationship_Manager |
      | UNKNOWN              |

  @NGTM-10263 @Regression
  Scenario Outline: 118_Customer- (Search by Sort Code)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by sort code "<Bank_Sort_Code>"
    And Logout

    Examples: 
      | Bank_Sort_Code |
      | %1%            |

  #Test data is not available
  @NGTM-10536
  Scenario Outline: 119_Customer- (Search by Only Include Employees)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by only include employees flag "<CustomerID>","<OnlyIncludeEmployees>"
    And Logout

    Examples: 
      | CustomerID       | OnlyIncludeEmployees |
      | CUST-CT-10101001 | Yes                  |

  @NGTM-10297 @Regression
  Scenario Outline: 120_Customer- (Search by Customer Type)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by customer type "<CustomerID>","<CustomerType>"
    And Logout

    Examples: 
      | CustomerID       | CustomerType |
      | CUST-CT-10101001 | Personal     |

  @NGTM-10325 @Regression
  Scenario Outline: 121_Customer- (Search by Organization Unit)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by Org Unit "<CustomerID>","<ORGANIZATION_UNIT>"
    And Logout

    Examples: 
      | CustomerID       | ORGANIZATION_UNIT |
      | CUST-CT-10101001 | United Kingdom    |

  @NGTM-10353 @Regression
  Scenario Outline: 122_Customer- (Search by Customer For)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by customer for "<CustomerID>","<CustomerFor>"
    And Logout

    Examples: 
      | CustomerID | CustomerFor  |
      | %C%        | 7 - 10 years |

  @NGTM-10402 @Regression
  Scenario Outline: 123_Customer- (Search by Customer Segment)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by customer segment "<CustomerID>","<CustomerSegment>"
    And Logout

    Examples: 
      | CustomerID | CustomerSegment |
      | %C%        | CORP            |

  @NGTM-10425 @Regression
  Scenario Outline: 124_Customer- (Search by Customer Category)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by customer category "<CustomerID>","<CustomerCategory>"
    And Logout

    Examples: 
      | CustomerID | CustomerCategory |
      | %300%      | RETAIL           |

  @NGTM-10454 @Regression @Nodata
  Scenario Outline: 125_Customer- (Search by PEP)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by PEP status "<CustomerID>","<CustomerCategory>","<PEPStatus>"
    And Logout

    Examples: 
      | CustomerID | CustomerCategory | PEPStatus |
      | %C%        | Retail           | Yes       |

  @NGTM-10475 @Regression
  Scenario Outline: 126_Customer- (Search by Sanctioned Status)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by sanctioned status "<CustomerID>","<SanctionedStatus>"
    And Logout

    Examples: 
      | CustomerID | SanctionedStatus |
      | %C%        | Yes              |

  @NGTM-10495 @Regression
  Scenario Outline: 127_Customer- (Search by On Other Watchlist)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by on other watchlist "<CustomerID>","<OnOtherWatchlist>"
    And Logout

    Examples: 
      | CustomerID | OnOtherWatchlist |
      | %C%        | Yes              |

  @NGTM-10515 @Regression
  Scenario Outline: 128_Customer- (Search by Bankrupt)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    Then Search customer by bankrupt status "<CustomerID>","<Bankrupt>"
    And Logout

    Examples: 
      | CustomerID | Bankrupt |
      | %C%        | Yes      |

  @NGTM-10058 @Regression
  Scenario Outline: 129_Accounts- (Search by Account Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Account Name "<AccountName>"
    And Logout

    Examples: 
      | AccountName |
      | Test User 3 |

  @NGTM-10109 @Regression
  Scenario Outline: 130_Accounts- (Search by Account Number)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search account by account number "<accountNumber>"
    And Logout

    Examples: 
      | accountNumber   |
      | ACC-AT-10101005 |

  @NGTM-10152 @Regression
  Scenario Outline: 131_Accounts- (Search by Customer Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Customer Name "<CUSTOMER NAME>"
    And Logout

    Examples: 
      | CUSTOMER NAME |
      | Test 5        |

  @NGTM-10192 @Regression
  Scenario Outline: 132_Accounts- (Search by Customer ID)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Customer ID "<CUSTOMER ID>"
    And Logout

    Examples: 
      | CUSTOMER ID       |
      | CUST-CT-10101007 |

  @NGTM-10230 @Regression
  Scenario Outline: 133_Accounts- (Search by Branch Name)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Branch Name "<BranchName>"
    And Logout

    Examples: 
      | branchName |
      | BRANCH 0012 |

  @NGTM-10264 @Regression
  Scenario Outline: 134_Accounts- (Search by Sort Code)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Sort Code "<Bank_Sort_Code>"
    And Logout

    Examples: 
      | Bank_Sort_Code |
      | %1%            |

  @NGTM-10298 @Regression @NoData
  Scenario Outline: 135_Accounts- (Search by Relationship Manager)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Relationship Manager "<Relationship_Manager>"
    And Logout

    Examples: 
      | Relationship_Manager |
      | Unknown              |

  @NGTM-10326 @Regression
  Scenario Outline: 136_Accounts- (Search by Account Type)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Account Type "<Bank_Sort_Code>","<Account_Type>"
    And Logout

    Examples: 
      | Bank_Sort_Code | Account_Type |
      | %1%            | CURRENT      |

  @NGTM-10354 @Regression
  Scenario Outline: 137_Accounts- (Search by Organization Unit)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Organization Unit "<AccountNumber>","<ORGANIZATION_UNIT>"
    And Logout

    Examples: 
      | AccountNumber   | ORGANIZATION_UNIT |
      | ACC-AT-10101006 | United Kingdom    |

  @NGTM-10378 @Regression
  Scenario Outline: 138_Accounts- (Search by Open For)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> accounts
    Then Search Account by Open For "<Bank_Sort_Code>","<Open_For>"
    And Logout

    Examples: 
      | Bank_Sort_Code | Open_For     |
      | %1%            | 7 - 10 years |

  @NGTM-10526 @Regression
  Scenario Outline: 139_Investigator L2_Alerts_Create Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | Testing Alert Creation 1 | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        |

  @NGTM-10573 @Regression
  Scenario Outline: 140_Investigator L2_Alert_Link to  Current Case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present   
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          |   AlertSource | ActiveInactive | AlertStatus        | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |KeyAction |
      | 23/12/2021     | Under Investigation |     MANUAL          | Active         | To Be Investigated | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. |Under Investigation: Key Actions|

  @NGTM-10661 @Regression
  Scenario Outline: 141_Investigator_L2_Alert_Remove Document
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Navigate to content -> attached files
    And Add document to case
    And Remove document from case
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/07/2021     | Under Investigation |

  @NGTM-10759
  Scenario Outline: 142_Investigator_L2_Reopen Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Click key action "Request Close"
    And Select group and matching user "<Group>","<MatchingUser>"
    Then Verify whether "Close Requested: Key Actions" is present
    And Logout
    Given User logs into Netreveal Application"<UserName2>"
    When Navigate to group work -> all cases
    And Search by case ID and verify ""
    And Open case
    And Click key action "Close"
    And Fill mandatory action comment fields and click on save "Investigation Complete", "Close", ""
    Then Verify whether "AML Decision Complete - Closed: Key Actions" is present
    When Click key action "Customer Management not Reviewed"
    And Fill mandatory action comment fields and click on save "Customer review not completed - referred to other Business Unit", "Customer Management not Reviewed", ""
    Then Verify whether "Closed: Key Actions" is present
    And Logout
    Given User logs into Netreveal Application"<UserName3>"
    When Navigate to group work -> all cases
    And Search by case ID and verify ""
    And Open case
    And Click key action "Re-Open"
    And Fill mandatory action comment fields and click on save "Additional Information Received", "Re-Open", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | Group                       | MatchingUser   | UserName2    | UserName3        | UserName4        | UserName5 |
      | l1investigatoruk | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions | GG_NetReveal_UK_Team_Leader | Team Leader UK | teamleaderuk | l1investigatoruk | l2investigatoruk | qauk      |
  
  @NGTM-10090 @Regression
  Scenario Outline: 143_Investigator L2_AML Alerts_Create Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | Testing Alert Creation 1 | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        |

  @NGTM-10135 @Regression
  Scenario Outline: 144_Investigator L2_AML Alert_Edit Alert
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    #When Navigate to group work -> all Alerts -> search all Alerts
    #And Search Alert by active status "<CreatedBetween>"
    #And Open Alert
    And Edit Alert
    Then Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | Testing Alert Creation 1 | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        |

  @NGTM-10093 @Regression
  Scenario Outline: 145_Create Notifications for L2
    Given User logs into Netreveal Application PP L2UKUser
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    Then Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10142 @Regression
  Scenario Outline: 146_Investigator_L2_Assign Case
    Given User logs into Netreveal Application PP L2UKUser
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
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | Name               |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions | L2 Investigator UK |

  @NGTM-10182 @Regression
  Scenario Outline: 147_Investigator_L2_Assign Cases(Mass Action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by assigned to and verify "<AssignedTo>"
    And Filter case by case status "<CaseStatus>"
    Then Select three cases
    And Assign case mass action "<Name>"
    And Logout

    Examples: 
      | AssignedTo         | CaseStatus          | Name               |
      | L1 Investigator UK | Under Investigation | L2 Investigator UK |

  @NGTM-10518 @Regression
  Scenario Outline: 148_Delete Notifications for L2
    Given User logs into Netreveal Application PP L2UKUser
    When Click My Notifications
    And Send notification L2 "<Name>","<SuccessMessage>"
    And Validate notification sent
    Then DeleteNotification "<SuccessMessage>"
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L2 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10630 @Regression
  Scenario Outline: 149_Undelete notification for L2
    Given User logs into Netreveal Application PP L2UKUser
    When Click My Notifications
    And Send notification L2 "<Name>","<SuccessMessage>"
    And Validate notification sent
    And DeleteNotification "<SuccessMessage>"
    Then UnDeleteNotification "<SuccessMessage>"
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L2 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10668 @Regression
  Scenario Outline: 150_Mark as UnRead for L2
    Given User logs into Netreveal Application PP L2UKUser
    When Click My Notifications
    And Send notification L2 "<Name>","<SuccessMessage>"
    And Validate notification sent
    And ReadNotification
    Then MarkNotificationAsUnRead
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L2 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10705 @Regression
  Scenario Outline: 151_Mark as Read for L2
    Given User logs into Netreveal Application PP L2UKUser
    When Click My Notifications
    And Send notification L2 "<Name>","<SuccessMessage>"
    And Validate notification sent
    Then ReadNotification
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L2 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10738 @Regression
  Scenario Outline: 152_Quality Checker_Reopen (Case QA to Under Investigation)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Click key action "Assign"
    And Select group and matching user "<Group>","<MatchingUser>"
    And Click key action "Close"
    And Fill mandatory action comment fields and click on save "Investigation Complete", "Close", ""
    Then Verify whether "AML Decision Complete - Closed: Key Actions" is present
    When Click key action "Customer Management not Reviewed"
    And Fill mandatory action comment fields and click on save "Customer review not completed - referred to other Business Unit", "Customer Management not Reviewed", ""
    Then Verify whether "Closed: Key Actions" is present
    And Logout
    Given User logs into Netreveal Application"<UserName3>"
    When Navigate to group work -> all cases
    And Search by case ID and verify ""
    And Open case
    And Click key action "Re-Open"
    And Fill mandatory action comment fields and click on save "Additional Information Received", "Re-Open", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | Group                       | MatchingUser   | UserName2    | UserName3     | UserName4        | UserName5 |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions | GG_NetReveal_UK_Team_Leader | Team Leader UK | teamleaderuk | Teammanageruk | l2investigatoruk | qauk      |

  #note:caseID should not suppose to update
  @NGTM-10763
  Scenario Outline: 153_Investigator L2_QA Review Case (From Closed)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout
    Then User logs into Netreveal Application PP QACheckUKUser
    And Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Open case
    And Case QA Review
    And Logout

    Examples: 
      | CASE_NAME | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | SuccessMessage                         | CaseClosing_Reason     | CaseID |
      |           | To be investigated for Closed | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Investigation Complete |        |

  @NGTM-10749 @Regression
  Scenario Outline: 154_Jira Defect206_Quality Ckecker_AML Alert_Reopen (From ALert QA)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Close Alert as non suspicious
    And Logout
    Then User logs into Netreveal Application PP QACheckUKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And QA review
    And Reopen Alert
    And Logout

    Examples: 
      | Alert_Description                                              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AlertID | AlertTypeOrSubType |
      | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Manual SAR   | United Kingdom |            110234 |     |          |              |             |            |              |          |        |         |                    |

  @NGTM-10769 @Regression
  Scenario Outline: 155_Investigator L2_ Assign Alert_Mass Action_Negative Script
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Select three Alerts "<AlertID>"
    Then Assign my Alerts "<Name>","<AssignedTo>"
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | Name               | AssignedTo | AlertID |
      | 21/01/2021     |             | Active         | New         | L2 Investigator UK |            |         |

  @NGTM-10774 @Regression
  Scenario Outline: 156_Investigator L2_ Assign Alert_Key Actions_Negative Script
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Assign Alert "<Name>"
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | Name               |
      | 01/02/2021     |             | Active         | New         | L2 Investigator UK |

  @NGTM-10757 @Regression
  Scenario Outline: 157_Investigator L2_Alert_Send Email (Single Action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Navigate to Alert contents email
    Then Send email
    And Logout

    Examples: 
      | Alert_Description              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | Creating an alert for Alert QA | AML - Manual SAR   | United Kingdom |            110234 | 100 |          |              |             |            |              |          |        |

  @NGTM-10099 @Regression
  Scenario Outline: 158_L2 Investigator_Alert_TobeInvestigated
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by status "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    Then Move Alert to To Be Investigated state "<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | ActiveInactive | AlertStatus | SuccessMessage                         |
      | 21/09/2020     | Active         | Triage      | CFG-20009 - Workflow action completed. |

  @NGTM-10143 @fix1
  Scenario Outline: 159_Investigator L2_Delete Disclosure
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedFrom>"
    Then Delete disclosure and verify "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         | DisclosureStatus | CreatedFrom |
      | CFG-20009 - Workflow action completed. | New              | 1/12/2022   |

  @NGTM-10183 @up_wip
  Scenario Outline: 160_Investigator L2_Disclosure_Rework Disclosure
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedFrom>"
    Then Rework disclosure and change step 1 "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         | DisclosureStatus | CreatedFrom |
      | CFG-20009 - Workflow action completed. | Rework Required  | 1/12/2022   |

  @NGTM-10221 @Regression
  Scenario Outline: 161_Investigator L2 _Case_Remove Document
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"    
    And Navigate to content -> attached files
    And Add document to case
    Then Remove document from case
    And Logout

    Examples: 
      | CASE_NAME | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | SuccessMessage                         | CaseClosing_Reason     | CaseID |
      |           | To be investigated for Closed | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Investigation Complete |        |   

  @NGTM-10255 @Regression
  Scenario Outline: 162_Investigator L2_Change Case type_sub-type
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    Then Open case
    And Change case type and subtype
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/07/2021     | Under Investigation |

  @NGTM-10291
  Scenario Outline: 163_Investigator_Preview disclosure
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedFrom>"
    Then Preview disclosure "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         | DisclosureStatus    | CreatedFrom |
      | CFG-20009 - Workflow action completed. | Reported and Closed | 1/12/2022   |

  @NGTM-10347 @Regression
  Scenario Outline: 164_Investigator L2_Alert_Reopen
    Given User logs into Netreveal Application PP L2UKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Reopen Alert
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus           |
      | 01/01/2021     |             | Inactive       | Closed Non Suspicious |

  @NGTM-10372 @Regression
  Scenario Outline: 165_Investigator L2_Alert_Reopen (Alert QA to Triage)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Close Alert as non suspicious
    And Logout
    And User logs into Netreveal Application PP QACheckUKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And QA review
    And Logout
    Then User logs into Netreveal Application PP SupervisorUKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Reopen Alert
    And Logout

    Examples: 
      | AlertID | Alert_Description              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      |         | Creating an alert for Alert QA | AML - Manual SAR   | United Kingdom |            110234 | 100 |          |              |             |            |              |          |        |

  @NGTM-10479 @Regression
  Scenario Outline: 166_Investigator L2_Cases_Send Email (Single Action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Navigate to content -> email
    Then Send email
    And Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION                       | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | Automation Name | ngtm.test.aml.lbg@dt.lloydsbanking.com | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10538 @Regression
  Scenario: 167_Investigator L2_Create Case_ Quick Create
    Given User logs into Netreveal Application PP L2UKUser
    When Create case from home page
    Then Quick create case from home page
    And Logout

  @NGTM-10631 @Regression
  Scenario Outline: 168_Investigator L2_Cases_Link a Customer (Single Action)_Via Tree View
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case via tree view "<CustomerID>","<SuccessMessage>"
    And Validate customer details in case
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | CustomerID       | SuccessMessage                         |
      | 11/11/2021-11/11/2021 | Under Investigation | CUST-CT-10101008 | CFG-20009 - Workflow action completed. |

  @NGTM-10645 @Regression
  Scenario Outline: 169_Investigator L2_Cases_Send Email (Mass Action)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    Then Send email mass action case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 04/01/2021     | Under Investigation |

  @NGTM-10657 @Regression
  Scenario Outline: 170_Investigator L2_Cases_Close (Case QA to Closed)_Negative Script
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    When Click key action "Assign"
    And Select group and matching user "<Group>","<MatchingUser>"
    And Click key action "Close"
    And Fill mandatory action comment fields and click on save "Investigation Complete", "Close", ""
    Then Verify whether "AML Decision Complete - Closed: Key Actions" is present
    When Click key action "Customer Management not Reviewed"
    And Fill mandatory action comment fields and click on save "Customer review not completed - referred to other Business Unit", "Customer Management not Reviewed", ""
    Then Verify whether "Closed: Key Actions" is present
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | Group                       | MatchingUser   | UserName2    | UserName3     | UserName4        | UserName5 |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions | GG_NetReveal_UK_Team_Leader | Team Leader UK | teamleaderuk | Teammanageruk | l2investigatoruk | qauk      |

  @NGTM-10669 @Regression
  Scenario Outline: 171_Investigator L2_Cases_QA Review_Negative Script
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Case QA Review other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus |
      | 01/01/2022     | Closed     |

  @NGTM-10694 @Regression
  Scenario Outline: 172_Investigator L2_Alert_Close(Alert QA to Close Non Suspicious)_Negative Script
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Click key action "Close as Non Suspicious"
    And Fill mandatory action comment fields and click on save "Already Investigated", "Close as Non Suspicious", ""
    And Navigate to Alert details
    Then Verify whether "Closed Non Suspicious: Key Actions" is present
    And Logout

    Examples: 
      | UserName         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | CustomerID       | SuccessMessage                         | AlertKeyAction | Group                       | MatchingUser   | KeyAction                    | UserName2    | UserName3 | UserName4        | SuccessMessage                         |
      | l2investigatoruk | Test              | AML - Manual SAR   | United Kingdom |            111111 | CUST-CT-10101001 | CFG-20009 - Workflow action completed. | Request Close  | GG_NetReveal_UK_Team_Leader | Team Leader UK | Close Requested: Key Actions | teamleaderuk | qauk      | l2investigatoruk | CFG-20009 - Workflow action completed. |

  @NGTM-10717 @Regression
  Scenario Outline: 173_Investigator L2_Alert_Link Associated Party to New Alert  Via Tree View
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Link associated party to case via tree view "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Validate associated party in case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |

  @NGTM-10750 @Regression
  Scenario Outline: 174_Investigator L2_Case_Add Document
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Link associated party to case via tree view "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Navigate to content -> attached files
    Then Add document to case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | 01/01/2021     | Under Investigation | TestAutoRelAlert         | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |
