Feature: Validate the navigations of Netreveal application (Tech Ops Manager)

  @NGTM-10066 @Regression
  Scenario Outline: 001_FLM_Alert_Link Customer to New Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Unlink customer from Alert "<CustomerID>"
    And Logout

    Examples: 
      | Alert_Description                                               | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | 001_FLM_Alert_Link Customer to New Alert-Testing Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10116 @Regression
  Scenario Outline: 002_FLM_Alert_Link Account to New Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Logout

    Examples: 
      | Alert_Description                       | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AccountNumber   | SuccessMessage                         |
      | 002_FLM_Alert_Link Account to New Alert | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10678 @Regression
  Scenario Outline: 003_FLM_Alert_Link Employee to Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Unlink employee from Alert "<EmployeeID>"
    And Logout

    Examples: 
      | Alert_Description                    | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | EmployeeID | SuccessMessage                         |
      | 003_FLM_Alert_Link Employee to Alert | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        |          7 | CFG-20009 - Workflow action completed. |

  @NGTM-10159 @Regression
  Scenario Outline: 004_FLM_Alert_Link Associated Party to New Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Logout

    Examples: 
      | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | 004_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-10199 @Regression
  Scenario Outline: 005_FLM_Alert_Link Customer to Current Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         |
      | 01/01/2021     | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10304 @Regression
  Scenario Outline: 006_FLM_Alert_Link Associated Partie(s) to Current Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    Then Link associated party to current Alert "<SuccessMessage>"
    And Verify linked associated party from Alert
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyTaxNo | SuccessMessage                         |
      | 01/01/2021     |           %1%        | CFG-20009 - Workflow action completed. |

  @NGTM-10332 @Regression
  Scenario Outline: 007_FLM_Alert_Unlink Customer
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Unlink customer from Alert "<CustomerID>"
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | CustomerID       | SuccessMessage                         |
      | 01/09/2021     | MANUAL      | Active         | New         | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10360 @Regression
  Scenario Outline: 008_FLM_Alert_Unlink Account
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Unlink account from Alert "<CustomerID>","<AccountNumber>"
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | AccountNumber   | SuccessMessage                         | CustomerID |
      | 23/09/2021     | MANUAL      | Active         | New         | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |            |

  @NGTM-10690 @Regression
  Scenario Outline: 009_FLM_Alert_Unlink Employee
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Unlink employee from Alert "<EmployeeID>"
    And Logout

    Examples: 
      | CreatedBetween | EmployeeID | SuccessMessage                         |
      | 01/01/2021     |          5 | CFG-20009 - Workflow action completed. |

  @NGTM-10384 @Regression
  Scenario Outline: 010_FLM_Alert_Unlink Associated Party
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    #And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Unlink associated party from Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |
      | 01/09/2021     |         %A%              |                         | CFG-20009 - Workflow action completed. |Test              | AML - Manual SAR   | United Kingdom |            111111 |

  @NGTM-10429 @Regression
  Scenario Outline: 011_FLM_Alert_Add Note
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Add note to Alert
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-10511 @Regression
  Scenario Outline: 012_FLM_Alert_CreateORAdd Associated Party
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Add associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName |
      | 01/03/2021     |                          |                         |

  @NGTM-10588 @Regression
  Scenario Outline: 013_FLM_Alert_Send Notification
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Select three Alerts "<AlertID>"
    Then Send notification "<Name>","<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    And Logout

    Examples: 
      | CreatedBetween | AlertID | Name               | SuccessMessage                         |
      | 01/03/2021     |         | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10712 @Regression
  Scenario Outline: 014_FLM_Alert_Link Transaction to New Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10724 @Regression
  Scenario Outline: 015_FLM_Alert_Link Transaction to Current Alert (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    Then SelectThreeTransaction
    And LinkTransactionToCurrentAlert "<SuccessMessage>"
    And Verify linked transaction from Alert
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionDate | AccountNumber   | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | 11/10/2020      | ACC-AT-10101014 | CFG-20009 - Workflow action completed. |

  @NGTM-10735 @Regression
  Scenario Outline: 016_FLM_Alert_Unlink Transaction
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Unlink transaction from Alert "<TransactionID>"
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10746 @Regression
  Scenario Outline: 017_FLM_Alert_Change Relationship Type of Transaction
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Change relationship type of Alert transaction
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10602 @Regression
  Scenario Outline: 018_FLM_Alert_Change Relationship Type of Account
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Change relationship type of Alert account
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | AccountNumber   | SuccessMessage                         |
      | 01/01/2021     | MANUAL      | Active         | New         | ACC-AT-10101004 | CFG-20009 - Workflow action completed. |

  @NGTM-10614 @Regression
  Scenario Outline: 019_FLM_Alert_Make Main Customer
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    Then Make customer a main customer
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | CustomerID       | SuccessMessage                         |
      | 01/01/2021     | MANUAL      | Active         | New         | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10700 @Regression
  Scenario Outline: 020_FLM_Alert_Make Main Employee
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Make employee a main customer "<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | EmployeeID | SuccessMessage                         |
      | 01/01/2021     | MANUAL      | Active         | New         |          3 | CFG-20009 - Workflow action completed. |

  @NGTM-10626 @Regression
  Scenario Outline: 021_FLM_Alert_Unlink
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    When Link to new case "<SuccessMessage>"
    And Navigate to Alert details
    Then Verify whether "Linked: Key Actions" is present
    Then Unlink Alert from case
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType    | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Manual SAR      | United Kingdom |            110234 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |    

  @NGTM-10652 @Regression
  Scenario Outline: 022_FLM_Alert_Add Document
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Add attachment to Alert
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/04/2021     |

  @NGTM-10664 @Regression
  Scenario Outline: 023_FLM_Alert_Remove Document
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Add attachment to Alert
    Then Remove attachment from Alert
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/04/2021     |

  @NGTM-10306 @Regression
  Scenario Outline: 024_FLM_Case_Link Customer to New Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CustomerID       | SuccessMessage                         |
      | 01/01/2021     | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10334 @Regression
  Scenario Outline: 025_FLM_Case_Link Account to New Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link accounts to case "<AccountNumber>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AccountNumber   | SuccessMessage                         |
      | 01/01/2021     | Under Investigation | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10780 @Regression
  Scenario Outline: 026_FLM_Case_Link Employee to New Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link employee to case "<EmployeeID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | EmployeeID | SuccessMessage                         |
      | 01/01/2021     | Under Investigation |          5 | CFG-20009 - Workflow action completed. |

  @NGTM-10361 @Regression
  Scenario Outline: 027_FLM_Case_Link Associated Party to New Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser    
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

  @NGTM-10385 @Regression
  Scenario Outline: 028_FLM_Case_Link Customer(s) to New Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    Then Select three customers from search result
    And Link customers to new case "<SuccessMessage>"
    And Validate customer details in case
    And Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-10408 @Regression
  Scenario Outline: 029_FLM_Case_Link Associated Partie(s) to New Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    Then Select three associated parties from search result
    And Link associated party to new case "<CaseType>","<Consent>"
    And Validate associated party in case
    And Unlink associated party from case
    And Logout

    Examples: 
      | AssociatedPartyTaxNo | CaseType                  |Consent|
      |      %1%             | AML - Suspicious Activity |        |

  @NGTM-10430 @Regression
  Scenario Outline: 030_FLM_Case_Link Account(s) to New Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    Then Link accounts to new case "<SuccessMessage>"
    And Validate account details in case
    And Logout

    Examples: 
      | BranchName | SuccessMessage                         |
      | BRANCH 0012 | CFG-20009 - Workflow action completed. |

  @NGTM-10449 @Regression
  Scenario Outline: 031_FLM_Case_Link Customer(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to current case "<SuccessMessage>"
    And Validate customer details in case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CUSTOMER_NAME | SuccessMessage                         |
      | 01/09/2021     | Under Investigation | T%            | CFG-20009 - Workflow action completed. |

  @Test1 @Regression
  Scenario Outline: 032_FLM_Case_Link Account(s) to Current Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to back office -> accounts
    And Search Account by Customer Name "<CUSTOMER NAME>"
    And Open customer
    Then Link accounts to current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CUSTOMER NAME |
      | 01/01/2021     | Under Investigation | Test 1        |

  @NGTM-10471 @Regression
  Scenario Outline: 033_FLM_Case_Link Account(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    Then Select three accounts from search result
    And Link accounts to current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | BranchName |
      | 01/01/2021     | Under Investigation | BRANCH 0012 |

  @NGTM-10491 @Regression
  Scenario Outline: 034_FLM_Case_Link Associated Partie(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
    Then Link associated party to current case "<SuccessMessage>"
    And Validate associated party in case
    And Unlink associated party from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyTaxNo | SuccessMessage                         |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | 01/01/2021     | Under Investigation | %1%                  | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |

  @NGTM-10512 @Regression
  Scenario Outline: 035_FLM_Link Customer(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to existing case "<SuccessMessage>"
    And Validate customer details in case
    And Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-10533 @Regression
  Scenario Outline: 036_FLM_Case_Link Account(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    Then Link accounts to existing case "<SuccessMessage>"
    And Validate account details in case
    And Logout

    Examples: 
      | BranchName | SuccessMessage                         |
      | BRANCH 0012 | CFG-20009 - Workflow action completed. |

  @NGTM-10549 @Regression
  Scenario Outline: 037_FLM_Case_Link Associated Partie(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    Then Link associated party to existing case "<SuccessMessage>"
    And Validate associated party in case
    And Unlink associated party from case
    And Logout

    Examples: 
      | AssociatedPartyTaxNo | SuccessMessage                         |
      |     %1%           | CFG-20009 - Workflow action completed. |

  @NGTM-10564 @Regression
  Scenario Outline: 038_FLM_Case_Unlink Customer
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink customer from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/01/2021     | Under Investigation |

  @NGTM-10577 @Regression
  Scenario Outline: 039_FLM_Case_Unlink Account
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Link accounts to case "<AccountNumber>","<SuccessMessage>"
    Then Unlink accounts from case
    And Logout    
        
        
    Examples: 
      | CaseStatus          | SuccessMessage                         |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |AccountNumber|
      | Under Investigation | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |%A%|
       

  @NGTM-10784 @Regression
  Scenario Outline: 040_FLM_Case_Unlink Employee
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
			| CaseStatus          | SuccessMessage                         |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |EmployeeID|
      | Under Investigation | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |5|

  @NGTM-10589 @Regression
  Scenario Outline: 041_FLM_Case_Unlink Associated Party
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
    Then Link associated party to current case "<SuccessMessage>"
    And Validate associated party in case
    And Unlink associated party from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyTaxNo | SuccessMessage                         |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | 01/01/2021     | Under Investigation | %1%                  | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |
    
  @NGTM-10603 @Regression @up_wip
  Scenario Outline: 042_FLM_Case_Change Relationship Type of linked Associated Party
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
    Then Link associated party to current case "<SuccessMessage>"
    And Change relationship type of associated party
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyTaxNo | SuccessMessage                         |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | 01/01/2021     | Under Investigation | %1%                  | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |
    
  @NGTM-10615 @Regression
  Scenario Outline: 043_FLM_Case_Change Relationship Type of linked Customer
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink customer from case
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Change relationship type of customer
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CustomerID       | SuccessMessage                         |
      | 02/03/2021     | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10787 @Regression
  Scenario Outline: 044_FLM_Case_Change Relationship Type of linked Employee
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
			| CaseStatus          | SuccessMessage                         |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |EmployeeID|
      | Under Investigation | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |5|
       
  @NGTM-10627 @Regression
  Scenario Outline: 045_FLM_Case_Add Note
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Add note and verify "<AddNoteText>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AddNoteText              |
      | 01/01/2021     | Under Investigation | Testing add note feature |

  @NGTM-10641 @Regression
  Scenario Outline: 046_FLM_Case_Link to another Case (single action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    Then Select one case
    And Link selected case to current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 03/09/2021     | Under Investigation |

  @NGTM-10653 @Regression 
  Scenario Outline: 047_FLM_Case_Link to another Case (Mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    Then Select three cases
    And Link selected case to current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/12/2021     | Under Investigation |

  @NGTM-10665 @Regression 
  Scenario Outline: 048_FLM_Case_Unlink Case from another Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    Then Select three cases
    And Link selected case to current case
    And Unlink case from current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/12/2021     | Under Investigation |

  @NGTM-10718 @Regression
  Scenario Outline: 049_FLM_Case_Add Associated Party
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Add associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName |
      | 01/01/2021     | Under Investigation |                          |                         |

  @NGTM-10729 @Regression
  Scenario Outline: 050_FLM_Case_Create Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Verify case creation
   Then Logout

    Examples: 
      | CASE_NAME              | CASE_DESCRIPTION  | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | Test system generated1 | Test Description1 | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10740 @Regression
  Scenario Outline: 051_FLM_Case_Move to pending
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Move case to Pending state
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/01/2021     | Under Investigation |

  @NGTM-10751 @Regression
  Scenario Outline: 052_FLM_Case_Info Received
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Move case to Pending state
    And Move case from Pending to Under Investigation state using Info Received
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 23/03/2021     | Under Investigation |

  @NGTM-10534 @Regression
  Scenario Outline: 053_FLM_Case_Link Transaction to New Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Link transactions to case "<TransactionID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionID    |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TRB-KB-100000001 |

  @NGTM-10797 @Regression
  Scenario Outline: 054_FLM_Case_Link Transaction(s) to New Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    Then LinkTransactionsoNewCase
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify linked transaction from case
    And Logout

    Examples: 
      | TransactionDate | AccountNumber   | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | 11/10/2020      | ACC-AT-10101014 | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10798 @Regression
  Scenario Outline: 055_FLM_Case_Link Transactions(s) to Current Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    Then LinkTransactionToCurrentCase "<SuccessMessage>"
    And Verify linked transaction from case
    And Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionDate | AccountNumber   |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | 11/10/2020      | ACC-AT-10101014 |

  @NGTM-10799 @Regression
  Scenario Outline: 056_FLM_Case_Link Transaction(s) to Existing Case (mass action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    Then LinkTransactionsoExistingCase "<SuccessMessage>"
    And Verify linked transaction from case
    And Logout

    Examples: 
      | TransactionDate | AccountNumber   | SuccessMessage                         |
      | 11/10/2020      | ACC-AT-10101014 | CFG-20009 - Workflow action completed. |

  @NGTM-10794 @Regression
  Scenario Outline: 057_FLM_Case_Unlink Transaction
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Link transactions to case "<TransactionID>","<SuccessMessage>"
    Then Unlink transaction from case "<TransactionID>"
    And Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionID    |
      | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TRB-KB-100000001 |

  @NGTM-10756 @Regression
  Scenario Outline: 058_FLM_Case_Add Document
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
    And Navigate to content -> attached files
    Then Add document to case
    And Logout

    Examples: 
			| CaseStatus          | SuccessMessage                         |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |
      | Under Investigation | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |    

  @NGTM-10762 @Regression
  Scenario Outline: 059_FLM_Case_Remove Document
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Navigate to content -> attached files
    Then Remove document from case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 28/09/2020     | Under Investigation |

  @NGTM-10767 @Regression
  Scenario Outline: 060_FLM_Case_Re open Case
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
    When Click key action "Customer Management not Reviewed"
    And Fill mandatory action comment fields and click on save "Customer review not completed - referred to other Business Unit", "Customer Management not Reviewed", ""
    Then Verify whether "Closed: Key Actions" is present
    And Logout
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search by case ID and verify ""
    And Open case    
    Then Reopen case "<CaseReopenReason>","<SuccessMessage>"
    And Logout
    
    Examples: 
      | UserName         | CaseReopenReason                |SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        | Group                       | MatchingUser   | UserName2    | UserName3     | UserName4        | UserName5 |
      | l1investigatoruk | Additional Information Received |  CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions | GG_NetReveal_UK_Team_Leader | Team Leader UK | teamleaderuk | Teammanageruk | l2investigatoruk | qauk      |


  @NGTM-10775 @Regression
  Scenario Outline: 061_FLM_Case_Close Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present
		And Close case "<CaseClosing_Reason>","<SuccessMessage>"
		When Click key action "Customer Management not Reviewed"
    And Fill mandatory action comment fields and click on save "Customer review not completed - referred to other Business Unit", "Customer Management not Reviewed", ""
    And Reopen case "<CaseReopenReason>","<SuccessMessage>"
    And Logout

    Examples: 
			| CaseStatus          | SuccessMessage                         |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      | KeyAction                        |CaseClosing_Reason     | CaseReopenReason                | 
      | Under Investigation | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR | Under Investigation: Key Actions |Investigation Complete | Additional Information Received |    
       
  @NGTM-10067 @Regression
  Scenario Outline: 062_FLM_Notification_Create Notification
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    And Logout
    Then User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10065 @Regression 
  Scenario Outline: 063_FLM_Disclosure_Create Disclosure
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify case creation
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    Then Create disclosure "<DisclosureSubjectName>"
    And Logout

    Examples: 
      | CASE_NAME                | CASE_DESCRIPTION         | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       | DisclosureSubjectName |
      | Test Disclosure Creation | Test Disclosure Creation | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101001 | Test 1                |

  @NGTM-10115 @Fix1
  Scenario Outline: 064_FLM_Disclosure_Edit
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Navigate to content -> disclosures
    Then Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<SuccessMessage>"
    And Validate subject address details "<SuccessMessage>"
    And Validate subject other information "<SuccessMessage>"
    And Validate subject reporting details and reason "<SuccessMessage>"
    And Logout

    Examples: 
      | CaseID   | Bank_Sort_Code | SuccessMessage                         |
      | CaseID 1 |         111111 | CFG-20009 - Workflow action completed. |

  @NGTM-10198 @fix
  Scenario Outline: 065_FLM_Disclosure_Rework
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> disclosures: pending approval
    Then Rework disclosure and validate status "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. |

  @NGTM-10236
  Scenario Outline: 066_FLM_Disclosure_Reject
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> disclosures: pending approval
    Then Reject disclosure and validate status "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. |

  @NGTM-10270 @Fix1
  Scenario Outline: 067_FLM_Disclosure_Approve
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify case creation
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Create disclosure "<DisclosureSubjectName>"
    Then Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<SuccessMessage>"
    And Validate subject address details "<SuccessMessage>"
    And Validate subject other information "<SuccessMessage>"
    And Validate subject reporting details and reason "<SuccessMessage>"
    And Send disclosure for approval "<SuccessMessage>"
    And Approve disclosure and validate status "<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME                | CASE_DESCRIPTION         | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       | DisclosureSubjectName | Bank_Sort_Code |
      | Test Disclosure Creation | Test Disclosure Creation | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101002 | Test 2                |         111111 |

  @NGTM-10548 @Regression 
  Scenario Outline: 068_FLM_Alert_Link to New Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser    
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action
    And Link Alert to new case
    Then Logout

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         | 
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. |

  @NGTM-10563 @Regression 
  Scenario Outline: 069_FLM_Alert_Link to Existing Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|

  @NGTM-10576 @Regression 
  Scenario Outline: 070_FLM_Alert_Link to Existing Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
      | CaseStatus          |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      | Under Investigation |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|
       
  @NGTM-10640 @Regression 
  Scenario Outline: 071_FLM_Alert_Assign to Me
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to group work -> all Alerts -> search all Alerts    
    And Search Alert by Alert ID ""
    And Click assign to me and verify "<SuccessMessage>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |
      | 09/12/2021     |             | Active         | New         | CFG-20009 - Workflow action completed. |Test              | AML - Manual SAR   | United Kingdom |            111111 |

  @NGTM-10064 @Regression
  Scenario Outline: 072_FLM_AML Case_Create Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Logout

    Examples: 
      | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | Automation Case Name | Automation Case Description | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10114 @Regression @up_wip
  Scenario Outline: 073_FLM_AML Alert_Edit Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Edit Alert
   Then Logout

    Examples: 
      | CreatedBetween |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |
      | 01/01/2023     |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. |

  @NGTM-10157 @Regression 
  Scenario Outline: 074_FLM_AML Alert_Assign to Me
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to group work -> all Alerts -> search all Alerts    
    And Search Alert by Alert ID ""
    And Click assign to me and verify "<SuccessMessage>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |
      | 09/12/2021     |             | Active         | New         | CFG-20009 - Workflow action completed. |Test              | AML - Manual SAR   | United Kingdom |            111111 |
       

  @NGTM-10197 @Regression 
  Scenario Outline: 075_FLM_AML Alert_Assign (Alert Screen)    
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Click key action "<AlertKeyAction>"
    And Select group and matching user "<Group>","<MatchingUser>"
    Then Verify whether "<KeyAction>" is present
    And Logout
    Given User logs into Netreveal Application"<UserName2>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID, CaseID and Alert type "<AlertTypeOrSubType>"
    And Search Alert by Alert ID ""
    And Open Alert
    And Click key action "Close as Non Suspicious"
    And Fill mandatory action comment fields and click on save "Already Investigated", "Close as Non Suspicious", ""
    And Navigate to Alert details
    Then Verify whether "Closed Non Suspicious: Key Actions" is present
    And Logout
    Given User logs into Netreveal Application"<UserName3>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID, CaseID and Alert type "<AlertTypeOrSubType>"
    And Search Alert by Alert ID ""
    And Open Alert
    And Click key action "QA Review"
    And Fill mandatory action comment fields and click on save "Selected for QA Review", "QA Review", ""
    And Navigate to Alert details
    Then Verify whether "Alert QA: Key Actions" is present
    And Verify whether "Close" is present
    When Click key action "Reopen"
    And Fill mandatory action comment fields and click on save "Additional Information Received", "Reopen", ""
    Then Verify whether "Triage: Key Actions" is present
    Then Logout
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    And Open Alert
    And Assign Alert "<Name>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | Name               |AlertKeyAction| Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |UserName| Group                       | MatchingUser   | KeyAction                    |UserName2    | UserName3 | UserName4        |
      | 09/12/2021     |             | Active         | Triage      | L1 Investigator UK |Request Close |Test               | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. |l1investigatoruk| GG_NetReveal_UK_Team_Leader | Team Leader UK | Close Requested: Key Actions |teamleaderuk | qauk      | l2investigatoruk | 

  @NGTM-10235 @Regression
  Scenario Outline: 076_FLM_AML Alert_Assign (Search Alerts screen)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "<CreatedBetween>"
    And Select three Alerts "<AlertID>"
    And Assign my Alerts "<Name>","<AssignedTo>"
    And Fill mandatory action comment fields and click on save "Alert to be Assigned", "Assign (Mass Action)", ""
    And Validate assigned Alerts "<Name>"
   Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | AlertID  | Name           | AssignedTo | Name           |Alert_Description | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         | 
      |  CurrentDate   |             | Active         | New         |  %A%     | Team Leader UK |            | Team Leader UK |Test              | AML - Suspicious Activity | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | 

  @NGTM-10269 @Regression 
  Scenario Outline: 077_FLM_AML Alert_Assign (Alerts list screen)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Assign my Alerts "<Name>","<AssignedTo>"
    And Navigate to group work -> all Alerts -> search all Alerts
    And Validate assigned Alerts "<Name>"
    Then Logout

    Examples: 
      | AlertStatus | AlertID | Name           | AssignedTo     | Name           |CreatedBetween|ActiveInactive|Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |
      | New         | A%      | Team Leader UK | Team Leader UK | Team Leader UK |09/12/2021|Active|Test               | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. |

  @NGTM-10303 @Regression 
  Scenario Outline: 078_FLM_AML Alert_Close as non suspicious
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to group work -> all Alerts -> search all Alerts    
    And Search Alert by Alert ID ""
    And Open Alert
    And Close Alert as non suspicious
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |
      | 09/12/2021     |             | Active         | New         | CFG-20009 - Workflow action completed. |Test              | AML - Manual SAR   | United Kingdom |            111111 |
       
    #When Navigate to group work -> all Alerts -> search all Alerts
    #And SearchAlertBySourceAndStatus "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    #And Open Alert
    #And CloseAlertAsNoNSuspicious
   #Then Logout
#
    #Examples: 
      #| CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      #| 09/12/2021     |             | Active         | New  |

  @NGTM-10359 @Regression 
  Scenario Outline: 079_FLM_AML Alert_Link to New Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Select three Alerts "<AlertID>"
    And Link Alert to new case mass
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | AlertID |
      | 09/12/2022     | MANUAL      | Active         | Triage      |  A%     |

  @NGTM-10383 @Regression 
  Scenario Outline: 080_FLM_AML Alert_Link to Existing Case (My Alerts)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
    Then Logout    

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|
    

  @NGTM-10407 @Regression 
  Scenario Outline: 081_FLM_AML Alert_Link to Existing Case (Any Alert List)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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

  @NGTM-10428 @Regression
  Scenario Outline: 082_FLM_AML Alert_Link to Existing Case (Alert Details)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
        
  @NGTM-10447 @Regression 
  Scenario Outline: 083_FLM_AML Alert_Link to Current Case (Alert Tab)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present   
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|

  @NGTM-10469 @Regression 
  Scenario Outline: 084_FLM_AML Alert_Link to Current Case (Key Action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present   
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    And Open Alert
    And Click key action "Link to Current Case"
    And Fill mandatory action comment fields and click on save "To Be Investigated", "Link to Current Case", ""    
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|
        
  @NGTM-10489 @Regression
  Scenario Outline: 085_FLM_AML Alert_Link to Current Case (Related Alerts)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
      | Automation Case Name | Automation Case Description | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101001 |

  @NGTM-10510 @Regression 
  Scenario Outline: 086_FLM_AML Alert_Link to Current Case (Any other list)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Complete to be investigated key action
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify whether "<KeyAction>" is present
    And Click key action "Move to Pending"
    When Fill mandatory action comment fields and click on save "Further Information Required", "Move to Pending", "14 Days"
    Then Verify whether "Pending: Key Actions" is present
    When Click key action "Info Received"
    And Fill mandatory action comment fields and click on save "Information Received", "Info Received", ""
    Then Verify whether "Under Investigation: Key Actions" is present   
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
    Then Logout

    Examples: 
      |Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |CaseID  |CASE_NAME            | CASE_DESCRIPTION              | ORGANIZATION_UNIT | TypeSubType      |KeyAction |
      |Test              | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. | %C%    | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |Under Investigation: Key Actions|
      
  @NGTM-10531 @Regression
  Scenario Outline: 087_FLM_AML Alert_Unlink
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    When Link to new case "<SuccessMessage>"
    And Navigate to Alert details
    Then Verify whether "Linked: Key Actions" is present
    Then Unlink Alert from case
    And Logout

    Examples: 
      | Alert_Description        | AlertTypeOrSubType    | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | Testing Alert Creation 1 | AML - Manual SAR      | United Kingdom |            111111 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |    
    
    #When Navigate to group work -> all Alerts -> search all Alerts
    #And SearchAlertBySourceAndStatus "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    #And Open Alert
    #And UnlinkAlertFromCase
    #Then Logout
#
    #Examples: 
      #| CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      #| 01/09/2021     | MANUAL      | Active         | Linked      |

  @NGTM-10547 @Regression 
  Scenario Outline: 088_FLM_AML Alert_Reopen
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Close Alert as non suspicious
    And Reopen Alert
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      | 12/12/2021     |             | Active         | Triage      |

  @NGTM-10260 @Regression
  Scenario Outline: 089_Case creation_ With No Case Name
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | Automation Case | Case Description | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10350 @Regression
  Scenario Outline: 090_FLM_AML Alert_VerifyAttachment
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Verify attachment
   Then Logout

    Examples: 
      | Alert_Description                         | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID | SuccessMessage                         |
      | [1]WF13_AlertCreation_Attaching Documents | United Kingdom |            110234 |     |          |              |             |            |              |          |        |            | CFG-20009 - Workflow action completed. |

  @NGTM-19997 @Regression
  Scenario Outline: 091_Case_Search_View Previous State
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    Then Verify previous status "<PreviousStatus>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus             | PreviousStatus      |
      | 02/01/2021     | Disclosure in Progress | Under Investigation |

  @NGTM-10422 @Regression
  Scenario Outline: 092_Auto Branch Details-Create alert with Reporting sort code
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Logout

    Examples: 
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | test              | AML - Manual SAR   | United Kingdom |            110234 |     |          |              |             |            |              |          |        |

  @NGTM-10451 @Regression 
  Scenario Outline: 093_Auto Branch Details -Change Reporting Sort Code
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Change reporting sort code "<ReportingSortCode>"
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus                   | ReportingSortCode |
      | 12/12/2021     | MANUAL      | Active         | New                           |            110234 |

  @NGTM-10399 @Regression
  Scenario Outline: 094_Change Snooze_State - Pending to Under Investigation
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Move case to Pending state
    Then Move case from Pending to Under Investigation state using Info Received
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 02/01/2021     | Under Investigation |

  @NGTM-10567 @Regression
  Scenario Outline: 095_Delete Notifications - Frontline Managers
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    Then DeleteNotification "<SuccessMessage>"
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10618 @Regression @up_wip
  Scenario Outline: 096_Permanetly Delete Notifications - Frontline Manager
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Click My Notifications
    And Send notification TOPS "<Name>","<SuccessMessage>"
    And Validate notification sent
    And DeleteNotification "<SuccessMessage>"
    And PermanetlyDeleteNotification "<SuccessMessage>"
    And Logout

    Examples: 
      | Name        | SuccessMessage                         |
      | Tech Ops UK | CFG-20009 - Workflow action completed. |

  @NGTM-10049 @Regression
  Scenario Outline: 097_FLM_Alert_Send Email (Single Action) - Inbound email tested in this script
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Navigate to Alert contents email
    Then Send email
    And Logout

    Examples: 
      | Alert_Description              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | Creating an alert for Alert QA | AML - Manual SAR   | United Kingdom |            110234 | 100 |          |              |             |            |              |          |        |

  @NGTM-10101 @Regression
  Scenario Outline: 098_FLM_Alert_Send Email Mass Action
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Select three Alerts "<AlertID>"
    Then Send email mass action
    And Logout

    Examples: 
      | CreatedBetween | AlertID |
      | 04/01/2021     |         |

  @NGTM-10145 @Regression 
  Scenario Outline: 099_FLM_Alert_TobeInvestigated
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    #When Navigate to group work -> all Alerts -> search all Alerts
    #And SearchAlertByStatus "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    #And Open Alert
    #Then MoveAlertToToBeInvestigatedState "<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | ActiveInactive | AlertStatus | SuccessMessage                         | Alert_Description | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode |
      | 12/01/2022     | Active         | New         | CFG-20009 - Workflow action completed. |Test              | AML - Suspicious Activity | United Kingdom |            111111 |

  @NGTM-10185 @Regression 
  Scenario Outline: 100_FLM_Delete Disclosure
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    Then Delete disclosure and verify "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         | DisclosureStatus |CreatedFrom|Alert_Description | AlertTypeOrSubType          | AlertOrgUnit   | RequestDefence | ReportingSortCode |AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt |
      | CFG-20009 - Workflow action completed. | New              |01/12/2022| Test              | AML - Correspondent Banking | United Kingdom |                |            111111 | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | 

  @NGTM-10223 @Regression
  Scenario Outline: 101_FLM_ALM Case_Edit Case
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Update case details
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/09/2021     | Under Investigation |

  @NGTM-10257 @Regression 
  Scenario Outline: 102_FLM_Disclosure_Rework Disclosure
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedFrom>"
    Then Rework disclosure and change step 1 "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         | DisclosureStatus |CreatedFrom|
      | CFG-20009 - Workflow action completed. | Rework Required  |01/12/2022|

  @NGTM-10293 @Regression
  Scenario Outline: 103_FLM_Preview disclosure
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedFrom>"
    Then Preview disclosure "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         | DisclosureStatus    |CreatedFrom|
      | CFG-20009 - Workflow action completed. | Reported and Closed |01/12/2021|

  @NGTM-10321 @Regression
  Scenario Outline: 104_Frontline Manager_Change Case type_sub-type
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    Then Open case
    And Change case type and subtype
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/01/2021     | Under Investigation |

  @NGTM-10349 @Regression
  Scenario Outline: 105_Frontline Manager_Alert_QA Review
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Close Alert as non suspicious
    Then QA review
    And Logout

    # QA Review Button should not be available for FLM user
    Examples: 
      | Alert_Description              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | Creating an alert for Alert QA | AML - Manual SAR   | United Kingdom |            110234 | 100 |          |              |             |            |              |          |        |

  @NGTM-10374 @Regression
  Scenario Outline: 106_FLM_Mark as Read for L2
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Click My Notifications
    And Send notification L2 "<Name>","<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L2UKUser
    Then Validate notification sent
    And ReadNotification
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L2 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10398 @Regression
  Scenario Outline: 107_FLM_Mark as UnRead for L2
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Click My Notifications
    And Send notification L2 "<Name>","<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L2UKUser
    And Validate notification sent
    Then ReadNotification
    And MarkNotificationAsUnRead
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L2 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10421 @Regression
  Scenario Outline: 108_FLM_Undelete notification for L2
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Click My Notifications
    And Send notification L2 "<Name>","<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L2UKUser
    And Validate notification sent
    Then DeleteNotification "<SuccessMessage>"
    And UnDeleteNotification "<SuccessMessage>"
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L2 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10450 @Regression
  Scenario Outline: 109_Frontline Manager_Alert_Reopen (Alert QA to Triage)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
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
    Then User logs into Netreveal Application PP TechOpsManagerUKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Reopen Alert
    And Logout
    # ReOpen Button should not be available for FLM user
    # ReOpen Button should is available for QA user
    Examples: 
      | Alert_Description              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AlertID |
      | Creating an alert for Alert QA | AML - Manual SAR   | United Kingdom |            110234 | 100 |          |              |             |            |              |          |        |         |

  # Modified as per JIRA test case
  @NGTM-10450 
  Scenario Outline: 110_Frontline Manager_Alert_Reopen (Alert QA to Triage)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by status "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    Then QA review
    And Logout

    # QA Review Button should not be available for FLM user
    Examples: 
      | CreatedBetween | ActiveInactive | AlertStatus |
      | 01/02/2021     | Active         | Alert QA    |

  @NGTM-10513 @Regression
  Scenario Outline: 111_Front Line Manager_Cases_Send Email (Single Action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Navigate to content -> email
    Then Send email
    And Logout

    Examples: 
      | CASE_NAME       | CASE_DESCRIPTION                       | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | Automation Name | ngtm.test.aml.lbg@dt.lloydsbanking.com | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10790 @Regression
  Scenario Outline: 112_FLM_Case_Link Transaction to New Case (Transaction Summary)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And ClickThroughTransaction
    Then CreateNewCaseOnTransactionAndVerify "<TransactionID>"
    And Logout

    Examples: 
      | TransactionID    |
      | TRB-KB-100000001 |

  @NGTM-10579 @Regression
  Scenario: 113_FLM_Create Case_ Quick Create
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Create case from home page
    Then Quick create case from home page
    And Logout

  @NGTM-10591 @Regression
  Scenario Outline: 114_FLM_Alerts_Link An Associated Party (Single Action)_via Tree View
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link associated party to Alert tree view "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Logout

    Examples: 
      | Alert_Description              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | Creating an alert for Alert QA | AML - Manual SAR   | United Kingdom |            110234 | 100 |          |              |             |            |              |          |        |      TestAutoRelAlert    | AP                      | CFG-20009 - Workflow action completed. |

  @NGTM-10605 @Regression
  Scenario Outline: 115_FLM_Cases_Link An Associated Party (Single Action)_Via Tree View
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Link associated party to case via tree view "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Validate associated party in case
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION             | ORGANIZATION_UNIT | TypeSubType      |
      | 21/12/2021-21/12/2021 | Under Investigation |     TestAutoRelAlert     | AP                      | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case- Discription | United Kingdom    | AML - Manual SAR |

  @NGTM-10617 @Regression 
  Scenario Outline: 116_FLM_Link Customer to a New Case (Customer Summary Screen)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Click through customer
    Then Create new case on customer via customer details
    And Logout

    Examples: 
      | CUSTOMER_NAME |
      | Test 1        |

  @NGTM-10629 @Regression
  Scenario Outline: 117_FLM_Alert_Link a Customer (Single Action)(Customer Summary Screen)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | CustomerID       | SuccessMessage                         |
      | 29/11/2019-29/11/2021 | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10643 @Regression 
  Scenario Outline: 118_FLM_Link Associated Party To New Case (Single Action)(Associated party Summary Screen)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> subjects -> associated parties
    And Search by associated party name and verify "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    And Open associated party
    And Link associated party to new case "<CaseType>","<Consent>"
    Then Validate associated party in case
    And Logout

    Examples: 
      | AssociatedPartyFirstName | AssociatedPartyLastName      |CaseType  |Consent|
      | 	  TestAutoRelAlert     | AP         					        |Manual SAR|       |

  @NGTM-10655 @Regression
  Scenario Outline: 119_FLM_Cases_Send Email (Mass Action)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    Then Send email mass action
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 04/01/2021     | Under Investigation |

  @NGTM-10667 @Regression
  Scenario Outline: 120_FLM_Cases_Link a Customer (Single Action)_Via Tree View
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case via tree view "<CustomerID>","<SuccessMessage>"
    And Validate customer details in case
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          | CustomerID       | SuccessMessage                         |
      | 29/11/2019-29/11/2021 | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10681
  Scenario Outline: 121_FLM_Cases_Close (Case QA to Closed)_Negative Script
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus | CaseClosing_Reason | SuccessMessage                         |
      | 29/11/2019-29/11/2021 | Case QA    | test closure       | CFG-20009 - Workflow action completed. |

  @NGTM-10692 @Regression
  Scenario Outline: 122_FLM_Cases_QA Review_Negative Script
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Case QA Review
    And Logout

    # Case QA Review Button should not be available for FLM user
    Examples: 
      | CreatedBetween        | CaseStatus |
      | 29/11/2019-29/11/2021 | Closed     |

  @NGTM-10704 @Regression
  Scenario Outline: 123_FLM_Case_Link Account to a New Case (Single Action)(Account Details page)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> accounts
    And Search Account by Customer ID "<CUSTOMER ID>"
    And Open Account
    Then Create Case from account details
    And Validate account details in case
    And Logout

    Examples: 
      | CUSTOMER ID       |
      | CUST-CT-10101001 |

  @NGTM-10715 @Regression @Check
  Scenario Outline: 124_FLM_Alert_Link Transaction(s) to New Alert (Transaction Summary)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And ClickThroughTransaction
    Then CreateNewAlertOnTransactionAndVerify "<TransactionID>"
    And Logout

    Examples: 
      | TransactionID    |
      | TRB-KB-100000001 |

  @NGTM-10726 @Regression
  Scenario Outline: 125_FLM_Alert_Close(Alert QA to Close Non Suspicious)_Negative Script
  	Given User logs into Netreveal Application"<UserName>"    
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Click key action "<AlertKeyAction>"
    And Select group and matching user "<Group>","<MatchingUser>"
    Then Verify whether "<KeyAction>" is present
    And Logout
    Given User logs into Netreveal Application"<UserName2>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID, CaseID and Alert type "<AlertTypeOrSubType>"
    And Search Alert by Alert ID ""
    And Open Alert
    And Click key action "Close as Non Suspicious"
    And Fill mandatory action comment fields and click on save "Already Investigated", "Close as Non Suspicious", ""
    And Navigate to Alert details
    Then Verify whether "Closed Non Suspicious: Key Actions" is present
    And Logout
    Given User logs into Netreveal Application"<UserName3>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID, CaseID and Alert type "<AlertTypeOrSubType>"
    And Search Alert by Alert ID ""
    And Open Alert
    And Click key action "QA Review"
    And Fill mandatory action comment fields and click on save "Selected for QA Review", "QA Review", ""
    And Navigate to Alert details
    Then Verify whether "Alert QA: Key Actions" is present
    #Then Logout
    #Given User logs into Netreveal Application PP TechOpsManagerUKUser
    #When Navigate to group work -> all Alerts -> search all Alerts
    #And SearchAlertByAlertID ""
    #And Open Alert
    #And Verify whether "Close" is present
    Then Close Alert
    Then Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | Name               |AlertKeyAction| Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |SuccessMessage                         |UserName| Group                       | MatchingUser   | KeyAction                    |UserName2    | UserName3 | UserName4        |
      | 09/12/2021     |             | Active         | Triage      | L1 Investigator UK |Request Close |Test               | AML - Manual SAR   | United Kingdom |            111111 |CFG-20009 - Workflow action completed. |l1investigatoruk| GG_NetReveal_UK_Team_Leader | Team Leader UK | Close Requested: Key Actions |teamleaderuk | qauk      | l2investigatoruk | 


  @NGTM-10737 @Regression
  Scenario Outline: 126_FLM_Alert_Link Associated Party to New Alert (Associated party Summary Screen)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> subjects -> associated parties
    And Search by associated party name and verify "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    And Open associated party
    And Create Alert associated party details
    Then Verify linked associated party from Alert
    And Logout

    Examples: 
      | AssociatedPartyFirstName | AssociatedPartyLastName |
      |  TestAutoRelAlert        | AP                      |

  @NGTM-10748 @Regression
  Scenario Outline: 127_FLM_Link Account(s) to New Alert(Account Details page)
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to back office -> accounts
    And Search Account by Customer ID "<CUSTOMER ID>"
    And Open Account
    And Create Alert from account details
    Then Verify linked account from Alert
    And Logout

    Examples: 
      | CUSTOMER ID       |
      | CUST-CT-10101001 |

  @NGTM-10758 @Regression @Reg
  Scenario Outline: 128_FLM_Alert_Link Customer to New Alert_Via Tree View
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    #When Navigate to group work -> all Alerts -> search all Alerts
    #And SearchAlertBySourceAndStatus "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    #And Open Alert
    Then Link customer to Alert via tree view "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | CustomerID       | SuccessMessage                         |Alert_Description              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode |
      | 12/12/2021     |             | Active         | New         | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |Creating an alert for Alert QA | AML - Manual SAR   | United Kingdom |            110234 | 

  @NGTM-10619 @Regression 
  Scenario Outline: 129_Investigator L2_Link Associated Party To New Case (Single Action)Summarry screen
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
      When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Search associated party by tax number ""
    And Open associated party
    #When Navigate to back office -> subjects -> associated parties
    #And Search by associated party name and verify "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    #And Open associated party
    And Create case associated party details
    Then Validate associated party in case
    And Logout

    Examples: 
      |AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | 
			| TestAutoRelAlert         | AP                      | Other                   | Trading                   |      

  @NGTM-10237 @Regression 
  Scenario Outline: 130_FLM_Alert_Link Customer(s) to Current Alert
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to current Alert "<SuccessMessage>"
    And Verify linked customer from Alert
    And Logout

    Examples: 
      | CreatedBetween | CUSTOMER_NAME | SuccessMessage                         |
      | 12/12/2021     | T%            | CFG-20009 - Workflow action completed. |
