Feature: Validate the navigations of Netreveal application

  @NGTM-10070 @Regression
  Scenario Outline: 001_Supervisor_Alert_Link Customer to New Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    Then Unlink customer from Alert "<CustomerID>"
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | teamleaderuk | Password1 | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10119 @Regression
  Scenario Outline: 002_Supervisor_Alert_Link Account to New Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AccountNumber   | SuccessMessage                         |
      | teamleaderuk | Password1 | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10162 @Regression
  Scenario Outline: 003_Supervisor_Alert_Link Employee to Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    Then Unlink employee from Alert "<EmployeeID>"
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | EmployeeID | SuccessMessage                         | EmployeeID |
      | teamleaderuk | Password1 | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        |          3 | CFG-20009 - Workflow action completed. |          3 |

  @NGTM-10202 @Regression
  Scenario Outline: 004_Supervisor_Alert_Link Associated Party to New Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | teamleaderuk | Password1 | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-10239 @Regression
  Scenario Outline: 005_Supervisor_Alert_Link Customer to Current Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CustomerID       | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10274 @Regression
  Scenario Outline: 006_Supervisor_Alert_Link Customer(s) to Current Alert (Mass Action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to current Alert "<SuccessMessage>"
    And Verify linked customer from Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CUSTOMER_NAME | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-10307 @Regression
  Scenario Outline: 007_Supervisor_Alert_Link Account(s) to Current Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Navigate to back office -> accounts
    And Search Account by Sort Code "<Bank_Sort_Code>"
    And Open Account
    Then Link accounts to current alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | Bank_Sort_Code |
      | teamleaderuk | Password1 | 01/01/2021     |           1812 |

  @NGTM-10335 @Regression
  Scenario Outline: 008_Supervisor_Alert_Link Associated Partie(s) to Current Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to current Alert "<SuccessMessage>"
    And Verify linked associated party from Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AssociatedPartyTaxNo | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     |                      | CFG-20009 - Workflow action completed. |

  @NGTM-10362 @Regression
  Scenario Outline: 009_Supervisor_Alert_Unlink Customer
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    Then Unlink customer from Alert "<CustomerID>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CustomerID       | SuccessMessage                         | CustomerID       |
      | teamleaderuk | Password1 | 01/01/2021     | CUST-CT-10101003 | CFG-20009 - Workflow action completed. | CUST-CT-10101003 |

  @NGTM-10386 @Regression
  Scenario Outline: 010_Supervisor_Alert_Unlink Account
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    Then Unlink account from Alert "<CustomerID>","<AccountNumber>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AccountNumber   | SuccessMessage                         | CustomerID | AccountNumber   |
      | teamleaderuk | Password1 | 01/01/2021     | ACC-AT-10101002 | CFG-20009 - Workflow action completed. |            | ACC-AT-10101002 |

  @NGTM-10702 @Regression
  Scenario Outline: 011_Supervisor_Alert_Unlink Employee
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    Then Unlink employee from Alert "<EmployeeID>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | EmployeeID | SuccessMessage                         | EmployeeID |
      | teamleaderuk | Password1 | 01/01/2021     |          3 | CFG-20009 - Workflow action completed. |          3 |

  @NGTM-10409 @Regression
  Scenario Outline: 012_Supervisor_Alert_Unlink Associated Party
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Unlink associated party from Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName |
      | teamleaderuk | Password1 | 01/01/2021     |                          |                         | CFG-20009 - Workflow action completed. |                          |                         |

  @NGTM-10443 @Regression
  Scenario Outline: 013_Supervisor_Alert_Add Note
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add note to Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween |
      | teamleaderuk | Password1 | 01/01/2021     |

  @NGTM-10527 @Regression
  Scenario Outline: 014_Supervisor_Alert_CreateORAdd Associated Party
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName |
      | teamleaderuk | Password1 | 01/01/2021     |                          |                         |

  @NGTM-10599 @Regression
  Scenario Outline: 015_Supervisor_Alert_Send Notification
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Select three Alerts "<AlertID>"
    Then Send notification "<Name>","<SuccessMessage>"
    Then Logout
    Given User logs into Netreveal Application PP L1UKUser
    Then Validate notification sent
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertID | Name               | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     |         | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10722 @Regression
  Scenario Outline: 016_Supervisor_Alert_Link Transaction to New Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link transaction to Alert "<TransactionID>","<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | teamleaderuk | Password1 | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10744 @Regression
  Scenario Outline: 017_Supervisor_Alert_Link Transaction to Current Alert (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    And LinkTransactionToCurrentAlert "<SuccessMessage>"
    And Verify linked transaction from Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionDate | AccountNumber   | SuccessMessage                         |
      | teamleaderuk | Password1 | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | 11/10/2020      | ACC-AT-10101005 | CFG-20009 - Workflow action completed. |

  @NGTM-10754 @Regression
  Scenario Outline: 018_Supervisor_Alert_Unlink Transaction
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    Then Unlink transaction from Alert "<TransactionID>"
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         | TransactionID    |
      | teamleaderuk | Password1 | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. | TRB-KB-100000001 |

  @NGTM-10733 @Regression
  Scenario Outline: 019_Supervisor_Alert_Change Relationship Type of Transaction
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    Then Change relationship type of Alert transaction
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | TransactionID    | SuccessMessage                         |
      | teamleaderuk | Password1 | 001_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            110234 |     |          |              |             |            |              |          |        | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-10612 @Regression
  Scenario Outline: 020_Supervisor_Alert_Change Relationship Type of Account
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link account to Alert "<AccountNumber>","<SuccessMessage>"
    Then Change relationship type of Alert account
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AccountNumber   | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | ACC-AT-10101003 | CFG-20009 - Workflow action completed. |

  @NGTM-10624 @Regression
  Scenario Outline: 021_Supervisor_Alert_Make Main Customer
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link customer to Alert "<CustomerID>","<SuccessMessage>"
    Then Make customer a main customer
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CustomerID       | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | CUST-CT-10101003 | CFG-20009 - Workflow action completed. |

  @NGTM-10710 @Regression
  Scenario Outline: 022_Supervisor_Alert_Make Main Employee
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    Then Make employee a main customer "<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | EmployeeID | SuccessMessage                         | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     |          3 | CFG-20009 - Workflow action completed. | CFG-20009 - Workflow action completed. |

  @NGTM-10638 @Regression
  Scenario Outline: 023_Supervisor_Alert_Unlink
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by status "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Unlink Alert from case
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | ActiveInactive | AlertStatus |
      | teamleaderuk | Password1 | 01/01/2021     | Active         | Linked      |

  @NGTM-10662 @Regression
  Scenario Outline: 024_Supervisor_Alert_Add Document
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add attachment to Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween |
      | teamleaderuk | Password1 | 01/01/2021     |

  @NGTM-10676 @Regression
  Scenario Outline: 025_Supervisor_Alert_Remove Document
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert
    And Add attachment to Alert
    And Remove attachment from Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween |
      | teamleaderuk | Password1 | 01/01/2021     |

  @NGTM-10308 @Regression
  Scenario Outline: 026_Supervisor_Case_Link Customer to New Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case "<CustomerID>","<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | CustomerID       | SuccessMessage                         |
      | teamleaderuk | Password1 |                | Under Investigation | CUST-CT-10101004 | CFG-20009 - Workflow action completed. |

  @NGTM-10336 @Regression
  Scenario Outline: 027_Supervisor_Case_Link Account to New Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link accounts to case "<AccountNumber>","<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AccountNumber   | SuccessMessage                         |
      | teamleaderuk | Password1 |                | Under Investigation | ACC-AT-10101004 | CFG-20009 - Workflow action completed. |

  @NGTM-10766 @Regression
  Scenario Outline: 028_Supervisor_Case_Link Employee to New Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link employee to case "<EmployeeID>","<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | EmployeeID | SuccessMessage                         |
      | teamleaderuk | Password1 | 21/09/2020     | Under Investigation |          3 | CFG-20009 - Workflow action completed. |

  @NGTM-10363 @Regression
  Scenario Outline: 029_Supervisor_Case_Link Associated Party to New Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | teamleaderuk | Password1 | 22/09/2020     | Under Investigation |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-10387 @Regression
  Scenario Outline: 030_Supervisor_Case_Link Customer(s) to New Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to new case "<SuccessMessage>"
    And Validate customer details in case
   # Then Logout

    Examples: 
      | UserName     | Password  | CUSTOMER_NAME | SuccessMessage                         |
      | teamleaderuk | Password1 | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-10410 @Regression
  Scenario Outline: 031_Supervisor_Case_Link Associated Partie(s) to New Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    Then Link associated party to new case "<CaseType>","<Consent>"
    And Validate associated party in case
    And Unlink associated party from case
   # Then Logout

    Examples: 
      | UserName     | Password  | AssociatedPartyTaxNo | SuccessMessage                         |
      | teamleaderuk | Password1 |                      | CFG-20009 - Workflow action completed. |

  @NGTM-10431 @Regression
  Scenario Outline: 032_Supervisor_Case_Link Account(s) to New Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    Then Link accounts to new case "<SuccessMessage>"
    And Validate account details in case
    # And Logout

    Examples: 
      | UserName     | Password  | BranchName | SuccessMessage                         |
      | teamleaderuk | Password1 | BRANCH 0012 | CFG-20009 - Workflow action completed. |

  @NGTM-10444 @Regression
  Scenario Outline: 033_Supervisor_Case_Link Customer(s) to Current Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to current case "<SuccessMessage>"
    And Validate customer details in case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | CUSTOMER_NAME | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-10466 @Regression
  Scenario Outline: 034_Supervisor_Case_Link Account(s) to Current Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    Then Link accounts to current case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | BranchName |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation | BRANCH 0012 |

  @NGTM-10486 @Regression
  Scenario Outline: 035_Supervisor_Case_Link Associated Partie(s) to Current Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    Then Link associated party to current case "<SuccessMessage>"
    And Validate associated party in case
    And Unlink associated party from case
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AssociatedPartyTaxNo | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |                      | CFG-20009 - Workflow action completed. |

  @NGTM-10508 @Regression
  Scenario Outline: 036_Supervisor_Link Customer(s) to Existing Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to existing case "<SuccessMessage>"
    And Validate customer details in case
   # Then Logout

    Examples: 
      | UserName     | Password  | CUSTOMER_NAME | SuccessMessage                         |
      | teamleaderuk | Password1 | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-10528 @Regression
  Scenario Outline: 037_Supervisor_Case_Link Account(s) to Existing Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> accounts
    And Search Account by Branch Name "<BranchName>"
    And Select three accounts from search result
    Then Link accounts to existing case "<SuccessMessage>"
    And Validate account details in case
    # And Logout

    Examples: 
      | UserName     | Password  | BranchName | SuccessMessage                         |
      | teamleaderuk | Password1 | BRANCH 0012 | CFG-20009 - Workflow action completed. |

  @NGTM-10545 @Regression
  Scenario Outline: 038_Supervisor_Case_Link Associated Partie(s) to Existing Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    Then Link associated party to existing case "<SuccessMessage>"
    And Validate associated party in case
    And Unlink associated party from case
    # And Logout

    Examples: 
      | UserName     | Password  | AssociatedPartyTaxNo | SuccessMessage                         |
      | teamleaderuk | Password1 |                      | CFG-20009 - Workflow action completed. |

  @NGTM-10562 @Regression
  Scenario Outline: 039_Supervisor_Case_Unlink Customer
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case "<CustomerID>","<SuccessMessage>"
    Then Unlink customer from case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | CustomerID       | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10575 @Regression @up_wip
  Scenario Outline: 040_Supervisor_Case_Unlink Account
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link accounts to case "<AccountNumber>","<SuccessMessage>"
    Then Unlink accounts from case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AccountNumber   | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10773 @Regression @up_wip
  Scenario Outline: 041_Supervisor_Case_Unlink Employee
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link employee to case "<EmployeeID>","<SuccessMessage>"
    Then UnLink employee from case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | EmployeeID | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |          7 | CFG-20009 - Workflow action completed. |

  @NGTM-10587 @Regression @up_wip
  Scenario Outline: 042_Supervisor_Case_Unlink Associated Party
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Unlink associated party from case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-10600 @Regression @up_wip
  Scenario Outline: 043_Supervisor_Case_Change Relationship Type of linked Associated Party
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink associated party from case
    And Link associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Change relationship type of associated party
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-10613 @Regression @up_wip
  Scenario Outline: 044_Supervisor_Case_Change Relationship Type of linked Customer
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink customer from case
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Change relationship type of customer
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | CustomerID       | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-10778 @Regression
  Scenario Outline: 045_Supervisor_Case_Change Relationship Type of linked Employee
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then UnLink employee from case
    And Link employee to case "<EmployeeID>","<SuccessMessage>"
    And Change relationship type of employee
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | EmployeeID | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/08/2021     | Under Investigation |          5 | CFG-20009 - Workflow action completed. |

  @NGTM-10625 @Regression
  Scenario Outline: 046_Supervisor_Case_Add Note
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    Then Add note and verify "<AddNoteText>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AddNoteText              |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation | Testing add note feature |

  @NGTM-10639 @Regression
  Scenario Outline: 047_Supervisor_Case_Link to another Case (single action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select one case
    And Link selected case to current case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |

  @NGTM-10651 @Regression
  Scenario Outline: 048_Supervisor_Case_Link to another Case (Mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    And Link selected case to current case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          |
      | teamleaderuk | Password1 | 01/03/2021     | Under Investigation |

  @NGTM-10663 @Regression
  Scenario Outline: 049_Supervisor_Case_Unlink Case from another Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    And Link selected case to current case
    And Unlink case from current case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          |
      | teamleaderuk | Password1 | 01/03/2021     | Under Investigation |

  @NGTM-10711 @Regression
  Scenario Outline: 050_Supervisor_Case_Add Associated Party
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Unlink associated party from case
    And Add associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |                          |                         |

  @NGTM-10723 @Regression
  Scenario Outline: 051_Supervisor_Case_Create Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify case creation
    # And Logout

    Examples: 
      | UserName     | Password  | CASE_NAME              | CASE_DESCRIPTION  | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | teamleaderuk | Password1 | Test system generated1 | Test Description1 | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10734 @Regression
  Scenario Outline: 052_Supervisor_Case_Move to pending
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Move case to Pending state
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |

  @NGTM-10745 @Regression
  Scenario Outline: 053_Supervisor_Case_Info Received
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Move case to Pending state
    And Move case from Pending to Under Investigation state using Info Received
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          |
      | teamleaderuk | Password1 | 11/03/2021     | Under Investigation |

  @NGTM-10520 @Regression
  Scenario Outline: 054_Supervisor_Case_Link Transaction to New Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Link transactions to case "<TransactionID>","<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionID    |
      | teamleaderuk | Password1 | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TRB-KB-100000001 |

  @NGTM-10789 @Regression
  Scenario Outline: 055_Supervisor_Case_Link Transaction(s) to New Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    Then LinkTransactionsoNewCase
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify linked transaction from case
    # And Logout

    Examples: 
      | UserName     | Password  | TransactionDate | AccountNumber   | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | teamleaderuk | Password1 | 11/10/2020      | ACC-AT-10101014 | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10792 @Regression
  Scenario Outline: 056_Supervisor_Case_Link Transactions(s) to Current Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    Then LinkTransactionToCurrentCase "<SuccessMessage>"
    And Verify linked transaction from case
    # And Logout

    Examples: 
      | UserName     | Password  | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionDate | AccountNumber   |
      | teamleaderuk | Password1 | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | 11/10/2020      | ACC-AT-10101005 |

  @NGTM-10796 @Regression
  Scenario Outline: 057_Supervisor_Case_Link Transaction(s) to Existing Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And SelectThreeTransaction
    Then LinkTransactionsoExistingCase "<SuccessMessage>"
    And Verify linked transaction from case
    # And Logout

    Examples: 
      | UserName     | Password  | TransactionDate | AccountNumber   | SuccessMessage                         |
      | teamleaderuk | Password1 | 11/10/2020      | ACC-AT-10101005 | CFG-20009 - Workflow action completed. |

  @NGTM-10786 @Regression
  Scenario Outline: 058_Supervisor_Case_Unlink Transaction
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    Then Link transactions to case "<TransactionID>","<SuccessMessage>"
    And Unlink transaction from case "<TransactionID>"
    # And Logout

    Examples: 
      | UserName     | Password  | CASE_NAME       | CASE_DESCRIPTION | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | TransactionID    |
      | teamleaderuk | Password1 | Automation Case | Automation Case  | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TRB-KB-100000001 |

  @NGTM-10755 @Regression
  Scenario Outline: 059_Supervisor_Add_Associated_Party_Personal_Case_Details_Screen
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    Then Open case
    And Unlink associated party from case
    And Add associated party to case "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |                          |                         |

  @NGTM-10074 @Regression
  Scenario Outline: 060_Supervisor_Notification_Create Notification
    Given User logs into Netreveal Application"<UserName>"
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    And Logout
    Then User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
    # And Logout

    Examples: 
      | UserName     | Password  | Name               | SuccessMessage                         |
      | teamleaderuk | Password1 | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10076 @Regression
  Scenario Outline: 061_Supervisor_Disclosure_Create Disclosure
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify case creation
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    Then Create disclosure "<DisclosureSubjectName>"
    # And Logout

    Examples: 
      | UserName     | Password  | CASE_NAME                | CASE_DESCRIPTION         | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       | DisclosureSubjectName |
      | teamleaderuk | Password1 | Test Disclosure Creation | Test Disclosure Creation | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101001 | Test 1                |

  @NGTM-10124 @Fix
  Scenario Outline: 062_Supervisor_Disclosure_Edit
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Navigate to content -> disclosures
    Then Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<SuccessMessage>"
    And Validate subject address details "<SuccessMessage>"
    And Validate subject other information "<SuccessMessage>"
    And Validate subject reporting details and reason "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CaseID     | Bank_Sort_Code | SuccessMessage                         |
      | teamleaderuk | Password1 | C210308715 |         111111 | CFG-20009 - Workflow action completed. |

  @NGTM-10166 @fix
  Scenario Outline: 063_Supervisor_Disclosure_Send for Approval
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Navigate to content -> disclosures
    Then Send disclosure for approval "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CaseID     | SuccessMessage                         |
      | teamleaderuk | Password1 | C210308715 | CFG-20009 - Workflow action completed. |

  @NGTM-10206 @fix
  Scenario Outline: 064_Supervisor_Disclosure_Rework
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> disclosures: pending approval
    Then Rework disclosure and validate status "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | SuccessMessage                         |
      | teamleaderuk | Password1 | CFG-20009 - Workflow action completed. |

  @NGTM-10242 @Regression
  Scenario Outline: 065_Supervisor_Disclosure_Reject
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> disclosures: pending approval
    Then Reject disclosure and validate status "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | SuccessMessage                         |
      | teamleaderuk | Password1 | CFG-20009 - Workflow action completed. |

  @NGTM-10278 @fix
  Scenario Outline: 066_Supervisor_Disclosure_Approve
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify case creation
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    Then Create disclosure "<DisclosureSubjectName>"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<SuccessMessage>"
    And Validate subject address details "<SuccessMessage>"
    And Validate subject other information "<SuccessMessage>"
    And Validate subject reporting details and reason "<SuccessMessage>"
    And Send disclosure for approval "<SuccessMessage>"
    And Approve disclosure and validate status "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CASE_NAME                | CASE_DESCRIPTION         | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       | DisclosureSubjectName | Bank_Sort_Code |
      | teamleaderuk | Password1 | Test Disclosure Creation | Test Disclosure Creation | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101001 | Test 1                |         111111 |

  @NGTM-10544 @Regression
  Scenario Outline: 067_Supervisor_Alerts_Create Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description         | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | teamleaderuk | Password1 | Testing Alert Creation 24 | United Kingdom |            110234 |     |          |              |             |            |              |          |        |

  @NGTM-10561 @Regression
  Scenario Outline: 068_Supervisor_Alert_Link to New Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description         | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | teamleaderuk | Password1 | Testing Alert Creation 24 | United Kingdom |            110234 |     |          |              |             |            |              |          |        |

  @NGTM-10574 @Regression
  Scenario Outline: 069_Supervisor_Alert_Link to Existing Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Link my Alert to existing case "<CaseID>"
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               | CaseID |
      | teamleaderuk | Password1 | 01/06/2021     |             | Active         | To Be Investigated        | %C%    |

  @NGTM-10586 @Regression
  Scenario Outline: 070_Supervisor_Alert_Link to  Current Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AlertSource | ActiveInactive | AlertStatus        |
      | teamleaderuk | Password1 | 02/07/2021     | Under Investigation | MANUAL      | Active         | To Be Investigated |

  @NGTM-10650 @Regression
  Scenario Outline: 071_Supervisor_Alert_Assign to Me
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Click assign to me and verify "<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/08/2021     |             | Active         | To Be Investigated | CFG-20009 - Workflow action completed. |

  @NGTM-10688 @Regression
  Scenario Outline: 072_Supervisor_Alert_Assign
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Assign Alert "<Name>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | Name           |
      | teamleaderuk | Password1 | 03/08/2021     |             | Active         | Triage      | Team Leader UK |

  @NGTM-10071 @Regression
  Scenario Outline: 073_Supervisor_AML Case_Edit Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Update case details
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |

  @NGTM-10120 @Regression
  Scenario Outline: 074_Supervisor_SM Case_Create Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Verify case creation
   # Then Logout

    Examples: 
      | UserName     | Password  | CASE_NAME | CASE_DESCRIPTION    | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | teamleaderuk | Password1 | New Case  | New Case Automation | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10761 @Regression
  Scenario Outline: 075_Supervisor_Case_Add Document(s)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Navigate to content -> attached files
    And Add document to case
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation |

  @NGTM-10073 @Regression
  Scenario Outline: 076_Supervisor_AML Alerts_Create Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
   # Then Logout

    Examples: 
      | UserName     | Password  | Alert_Description         | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | teamleaderuk | Password1 | Testing Alert Creation 24 | United Kingdom |            110234 |     |          |              |             |            |              |          |        |

  @NGTM-10122 @Regression @up_wip
  Scenario Outline: 077_Supervisor_AML Alert_Edit Alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Edit Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween |
      | teamleaderuk | Password1 | 10/01/2022     |

  @NGTM-10164 @Regression
  Scenario Outline: 078_Supervisor_AML Alert_Assign to Me
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Click assign to me and verify "<SuccessMessage>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         |
      | teamleaderuk | Password1 | 21/06/2021     |             | Active         | New         | CFG-20009 - Workflow action completed. |

  @NGTM-10204 @Regression
  Scenario Outline: 079_Supervisor_AML Alert_Assign (Alert Screen)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Assign Alert "<Name>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | Name           |
      | teamleaderuk | Password1 | 01/09/2020     |             | Active         | New         | Team Leader UK |

  @NGTM-10240 @Regression
  Scenario Outline: 080_Supervisor_AML Alert_Assign (Search Alerts screen)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Select three Alerts "<AlertID>"
    And Assign my Alerts "<Name>","<AssignedTo>"
    And Validate assigned Alerts "<Name>"
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | AlertID | Name           | AssignedTo |
      | teamleaderuk | Password1 | 01/01/2021     |             | Active         | New  | %A%     | Team Leader UK |            |

  @NGTM-10276 @Regression
  Scenario Outline: 081_Supervisor_AML Alert_Assign (Alerts list screen)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> my active Alerts
    And Search my Alerts by status "<AlertStatus>"
    And Select one Alert "<AlertID>"
    And Assign my Alerts "<Name>","<AssignedTo>"
    And Navigate to group work -> all Alerts -> search all Alerts
    And Validate assigned Alerts "<Name>"
   # Then Logout

    Examples: 
      | UserName     | Password  | AlertStatus | AlertID | Name           | AssignedTo |
      | teamleaderuk | Password1 | Triage  |         | Team Leader UK |            |

  @NGTM-10309 @Regression
  Scenario Outline: 082_Supervisor_AML Alert_Close as non suspicious
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Close Alert as non suspicious
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      | teamleaderuk | Password1 | 01/01/2021     |             | Active         | Triage      |

  @NGTM-10337 @Regression
  Scenario Outline: 083_Supervisor_AML Alert_Link to New Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Link Alert to new case
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               |
      | teamleaderuk | Password1 | 01/01/2021     |             | Active         | To Be Investigated |

  @NGTM-10364 @Regression @check
  Scenario Outline: 084_Supervisor_AML Alert_Link to New Case (mass action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Select three Alerts "<AlertID>"
    And Link Alert to new case mass
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               | AlertID |
      | teamleaderuk | Password1 | 07/09/2021     |             | Active         | To Be Investigated |         |

  @NGTM-10388 @Regression
  Scenario Outline: 085_Supervisor_AML Alert_Link to Existing Case (My Alerts)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> my active Alerts
    And Search my Alerts by status "<AlertStatus>"
    And Link my Alert to existing case "<CaseID>"
   # Then Logout

    Examples: 
      | UserName     | Password  | AlertStatus               | CaseID |
      | teamleaderuk | Password1 | To Be Investigated | %C%    |

  @NGTM-10411 @Regression
  Scenario Outline: 086_Supervisor_AML Alert_Link to Existing Case (Any Alert List)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Link my Alert to existing case "<CaseID>"
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               | CaseID |
      | teamleaderuk | Password1 | 01/01/2021     |             | Active         | To Be Investigated | %C%    |

  @NGTM-10432 @Regression
  Scenario Outline: 087_Supervisor_AML Alert_Link to Existing Case (Alert Details)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Link Alert to existing case "<SuccessMessage>"
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     |             | Active         | Triage | CFG-20009 - Workflow action completed. |

  @NGTM-10445 @Regression
  Scenario Outline: 088_Supervisor_AML Alert_Link to Current Case (Alert Tab)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to my work -> my Alerts -> my active Alerts
    And Search my Alerts by status "<AlertStatus>"
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AlertStatus               |
      | teamleaderuk | Password1 | 01/01/2021     | Under Investigation | To Be Investigated |

  @NGTM-10467 @Regression @check
  Scenario Outline: 089_Supervisor_AML Alert_Link to Current Case (Key Action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Link Alert to current case "<SuccessMessage>"
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               | SuccessMessage                         |
      | teamleaderuk | Password1 | 07/02/2021     | Under Investigation | 01/01/2021     |             | Active         | To Be Investigated | CFG-20009 - Workflow action completed. |

  @NGTM-10487 @Regression
  Scenario Outline: 090_Supervisor_AML Alert_Link to Current Case (Related Alerts)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Create Alert on customer
    And Make customer a main customer
    And Link related Alert to current case
   # Then Logout

    Examples: 
      | UserName     | Password  | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CustomerID       |
      | teamleaderuk | Password1 | Automation Case Name | Automation Case Description | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | CUST-CT-10101001 |

  @NGTM-10509 @Regression
  Scenario Outline: 091_Supervisor_AML Alert_Link to Current Case (Any other list)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Link my Alert to current case
    And Validate linked Alerts from case
    And Unlink Alert from current Alert
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | CreatedBetween | AlertSource | ActiveInactive | AlertStatus               |
      | teamleaderuk | Password1 | 01/03/2021     | Under Investigation | 01/01/2021     |             | Active         |  To Be Investigated |

  @NGTM-10529 @Regression
  Scenario Outline: 092_Supervisor_SM Alert_Unlink
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Unlink Alert from case
   # Then Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      | teamleaderuk | Password1 | 12/12/2020     |             | Active         | Linked      |

  @NGTM-10077 @Regression
  Scenario Outline: 093_Create Notifications - Supervisor
    Given User logs into Netreveal Application"<UserName>"
    When Click My Notifications
    And Send notification "<Name>","<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L1UKUser
    And Validate notification sent
   # Then Logout

    Examples: 
      | UserName     | Password  | Name               | SuccessMessage                         |
      | teamleaderuk | Password1 | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-10054 @Regression
  Scenario Outline: 094_AD05_01_Alert Investigation_Triage_TobeInvestigated
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Triage To Be Investigated "<SuccessMessage>"
    # And Logout

    Examples:
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2021     |             | Active         | Triage      | CFG-20009 - Workflow action completed. |

  @NGTM-10105 @Regression
  Scenario Outline: 095_AD05_01_Alert Investigation_Linked_TobeInvestigated
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Unlink Alert from case
    Then Verify to be investigated Alert status
    # And Logout

    Examples:
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus |
      | teamleaderuk | Password1 | 01/01/2021     |             | Active         | Linked      |

  @NGTM-10148 @Regression
  Scenario Outline: 096_AD09_01_ManualAlert_VerifyAssignedTo
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Verify assigned to for new Alerts
    # And Logout

    Examples:
      | UserName     | Password  | Alert_Description        | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | teamleaderuk | Password1 | Testing Alert Creation 1 | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        |

  @NGTM-10188 @Regression
  Scenario Outline: 097_AD09_02_ManualAlert_ReAssign
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Assign Alert "<Name>"
    # And Logout

    Examples:
      | UserName     | Password  | Alert_Description                    | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | Name           |
      | teamleaderuk | Password1 | Testing Alert Creation  Assign Alert | AML - Manual SAR   | United Kingdom |            111111 |     |          |              |             |            |              |          |        | Team Leader UK |

  @NGTM-10226 @Regression
  Scenario Outline: 098_AD10_Alert_Eyeballing
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Triage To Be Investigated "<SuccessMessage>"
    And Verify assigned to for new Alerts
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | SuccessMessage                         |
      | teamleaderuk | Password1 | 21/09/2021     |             | Active         | Triage      | CFG-20009 - Workflow action completed. |

  @NGTM-10220 @Regression
  Scenario Outline: 099_Supervisor_Assign Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by assigned to and verify "<AssignedTo>"
    And Filter case by case status "<CaseStatus>"
    And Open case
    Then Assign case "<Name>"
    And Navigate to group work -> all cases
    And Verify assign case "<Name>"
    # And Logout

    Examples: 
      | UserName     | Password  | AssignedTo     | CaseStatus          | Name        |
      | teamleaderuk | Password1 | Team Leader UK | Under Investigation | Tech Ops UK |

  @NGTM-10254 @Regression
  Scenario Outline: 100_Supervisor_Assign Cases(Mass Action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by assigned to and verify "<AssignedTo>"
    And Filter case by case status "<CaseStatus>"
    Then Select three cases
    And Assign case mass action "<Name>"
    And Verify assign case "<Name>"
    # And Logout

    Examples: 
      | UserName     | Password  | AssignedTo     | CaseStatus          | Name        |
      | teamleaderuk | Password1 | Team Leader UK | Under Investigation | Tech Ops UK |

  @NGTM-10290 @Regression
  Scenario Outline: 101_Front Line Manager_Assign Case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by assigned to and verify "<AssignedTo>"
    And Filter case by case status "<CaseStatus>"
    And Open case
    Then Assign case "<Name>"
    And Navigate to group work -> all cases
    And Verify assign case "<Name>"
    # And Logout

    Examples: 
      | UserName     | Password  | AssignedTo  | CaseStatus          | Name           |
      | teamleaderuk | Password1 | Tech Ops UK | Under Investigation | Team Leader UK |

  @NGTM-10318 @Regression
  Scenario Outline: 102_Front Line Manager_Assign Cases(Mass Action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by assigned to and verify "<AssignedTo>"
    And Filter case by case status "<CaseStatus>"
    Then Select three cases
    And Assign case mass action "<Name>"
    And Verify assign case "<Name>"
    # And Logout

    Examples: 
      | UserName     | Password  | AssignedTo  | CaseStatus          | Name           |
      | teamleaderuk | Password1 | Tech Ops UK | Under Investigation | Team Leader UK |

  @NGTM-10552 @Regression
  Scenario Outline: 103_Delete Notifications - Supervisor
    Given User logs into Netreveal Application"<UserName>"
    When Click My Notifications
    And Send notification TL "<Name>","<SuccessMessage>"
    And Validate notification sent
    Then DeleteNotification "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | Name           | SuccessMessage                         |
      | teamleaderuk | Password1 | Team Leader UK | CFG-20009 - Workflow action completed. |

  @NGTM-10644 @Regression
  Scenario Outline: 104_UnDelete Notification - Supervisor
    Given User logs into Netreveal Application"<UserName>"
    When Click My Notifications
    And Send notification TL "<Name>","<SuccessMessage>"
    And Validate notification sent
    And DeleteNotification "<SuccessMessage>"
    Then UnDeleteNotification "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | Name           | SuccessMessage                         |
      | teamleaderuk | Password1 | Team Leader UK | CFG-20009 - Workflow action completed. |

  @NGTM-10693 @Regression
  Scenario Outline: 105_Mark as unread - Supervisor
    Given User logs into Netreveal Application"<UserName>"
    When Click My Notifications
    And Send notification TL "<Name>","<SuccessMessage>"
    And Validate notification sent
    And ReadNotification
    Then MarkNotificationAsUnRead
    # And Logout

    Examples: 
      | UserName     | Password  | Name           | SuccessMessage                         |
      | teamleaderuk | Password1 | Team Leader UK | CFG-20009 - Workflow action completed. |

  @NGTM-10727 @Regression
  Scenario Outline: 106_Mark as Read - Supervisor
    Given User logs into Netreveal Application"<UserName>"
    When Click My Notifications
    And Send notification TL "<Name>","<SuccessMessage>"
    And Validate notification sent
    Then ReadNotification
    # And Logout

    Examples: 
      | UserName     | Password  | Name           | SuccessMessage                         |
      | teamleaderuk | Password1 | Team Leader UK | CFG-20009 - Workflow action completed. |

  @NGTM-10048 @Regression
  Scenario Outline: 107_Supervisor_Alert_Send Email (Single Action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Navigate to Alert contents email
    Then Send email
    # And Logout

    Examples: 
      | UserName     | Password  | Alert_Description              | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | teamleaderuk | Password1 | Creating an alert for Alert QA | AML - Manual SAR   | United Kingdom |            111111 | 100 |          |              |             |            |              |          |        |

  @NGTM-10144 @Regression
  Scenario Outline: 108_Supervisor_Alert_TobeInvestigated
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by status "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    Then Move Alert to To Be Investigated state "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | ActiveInactive | AlertStatus | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/01/2020     | Active         | Triage      | CFG-20009 - Workflow action completed. |

  @NGTM-10184 @Fix
  Scenario Outline: 109_Supervisor_Delete Disclosure
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedBetween>"
    Then Delete disclosure and verify "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | SuccessMessage                         | DisclosureStatus |
      | teamleaderuk | Password1 | CFG-20009 - Workflow action completed. | New              |

  @NGTM-10256 @Regression @up_wip
  Scenario Outline: 110_Supervisor_Disclosure_Rework Disclosure
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedBetween>"
    Then Rework disclosure and change step 1 "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | SuccessMessage                         | DisclosureStatus |
      | teamleaderuk | Password1 | CFG-20009 - Workflow action completed. | Rework Required  |

  @NGTM-10292 @Regression
  Scenario Outline: 111_Supervisor_Case_Remove Document
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Navigate to content -> attached files
    And Add document to case
    Then Remove document from case
    # And Logout

    Examples: 
      | UserName     | Password  | CaseID   |
      | teamleaderuk | Password1 | CaseID 1 |

  @NGTM-10348 @Regression
  Scenario Outline: 112_Supervisor_Preview disclosure
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedBetween>"
    Then Preview disclosure "<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | SuccessMessage                         | DisclosureStatus    |
      | teamleaderuk | Password1 | CFG-20009 - Workflow action completed. | Reported and Closed |

  @NGTM-10499 @Regression
  Scenario Outline: 113_Supervisor_Cases_Send Email (Single Action)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Navigate to content -> email
    Then Send email
    # And Logout

    Examples: 
      | UserName     | Password  | CASE_NAME       | CASE_DESCRIPTION                       | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         |
      | teamleaderuk | Password1 | Automation Name | ngtm.test.aml.lbg@dt.lloydsbanking.com | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |

  @NGTM-10554 @Regression
  Scenario Outline: 114_Supervisor_Create Case_ Quick Create
    Given User logs into Netreveal Application"<UserName>"
    When Create case from home page
    Then Quick create case from home page
    And Verify case creation
    # And Logout

    Examples: 
      | UserName     | Password  |
      | teamleaderuk | Password1 |

  @NGTM-10628 @Regression
  Scenario Outline: 115_Supervisor_Cases_Close (Case QA to Closed)_Negative Script
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Close case "<CaseClosing_Reason>","<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween        | CaseStatus | CaseClosing_Reason | SuccessMessage                         |
      | teamleaderuk | Password1 | 29/11/2017-29/11/2021 | Case QA    |                    | CFG-20009 - Workflow action completed. |

  @NGTM-10642 @Regression
  Scenario Outline: 116_Supervisor_Cases_QA Review_Negative Script
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Case QA Review other user
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween        | CaseStatus |
      | teamleaderuk | Password1 | 29/11/2017-29/11/2021 | Closed     |

  @NGTM-10666 @Regression @check
  Scenario Outline: 117_Supervisor_Alert_Close(Alert QA to Close Non Suspicious)_Negative Script
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by status "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    Then Close Alert
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | ActiveInactive | AlertStatus |
      | teamleaderuk | Password1 | 21/09/2021     | Active         | Alert QA    |

  Scenario Outline: 118_Supervisor_Alert_Link Associated Party to New Alert Via Tree View
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link associated party to Alert tree view "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    Then Validate associated party in case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween        | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | teamleaderuk | Password1 | 29/11/2017-29/11/2021 | Under Investigation |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-10736 @Regression
  Scenario Outline: 119_Supervisor Cases_Link a Customer (Single Action)_Via Tree View
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case via tree view "<CustomerID>","<SuccessMessage>"
    And Validate customer details in case
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween        | CaseStatus          | CustomerID       | SuccessMessage                         |
      | teamleaderuk | Password1 | 29/11/2020-29/09/2021 | Under Investigation | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  ##############################################################################################################################
  @NGTM-10782 @Regression
  Scenario Outline: 120_Supervisor_Case_Link Transaction to New Case (Transaction Summary)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> transactions
    And SearchTransactionByAccountID "<AccountNumber>"
    And ClickThroughTransaction
    Then CreateNewCaseOnTransactionAndVerify Other User Transaction Summary
    # And Logout

    Examples: 
      | UserName     | Password  | AccountNumber   |
      | teamleaderuk | Password1 | ACC-AT-10101001 |

  @NGTM-10569 @Regression
  Scenario Outline: 121_Supervisor_Cases_Link An Associated Party (Single Action)_Via Tree View
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link associated party to case via tree view "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | teamleaderuk | Password1 | 21/09/2021     | Under Investigation |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-10578 @Regression
  Scenario Outline: 122_Supervisor_Link Associated Party To New Case (Single Action) Summarry screen
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Open associated party
    And Link associated party to Alert other user summary view
    # And Logout

    Examples: 
      | UserName     | Password  | AssociatedPartyTaxNo |
      | teamleaderuk | Password1 |                      |

  @NGTM-10590 @Regression
  Scenario Outline: 123_Supervisor_Link Customer to a New Case (Customer Summary Screen
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Open customer
    And Link customers to new case other user summary screen
    # And Logout

    Examples: 
      | UserName     | Password  | CustomerID       |
      | teamleaderuk | Password1 | CUST-CT-10101001 |

  @NGTM-10604 @Regression
  Scenario Outline: 124_Supervisor_Alert_Link a Customer (Single Action)(Customer Summary Screen)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Open customer
    And Link customers to new Alert other user summary screen
    # And Logout

    Examples: 
      | UserName     | Password  | CustomerID       |
      | teamleaderuk | Password1 | CUST-CT-10101001 |

  @NGTM-10654 @Regression
  Scenario Outline: 125_Supervisor_Case_Link Account to a New Case (Single Action)(Account Details page)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> accounts
    Then Search Account by Account Name "<AccountName>"
    And Open Account
    And Link accounts to new case to other customer summary screen
    # And Logout

    Examples: 
      | UserName     | Password  | AccountName |
      | teamleaderuk | Password1 | Test User 1 |

  @NGTM-10680 @Regression
  Scenario Outline: 126_Supervisor_Alert_Link Transaction(s) to New Alert (Transaction Summary)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And Open Transcation
    And Link transaction to Alert other user summary screen
   # Then Logout

    Examples: 
      | UserName     | Password  | TransactionDate | AccountNumber   |
      | teamleaderuk | Password1 | 11/10/2020      | ACC-AT-10101014 |

  @NGTM-10691 @Regression
  Scenario Outline: 127_Supervisor_Link Associated Party To New Alert (Single Action) Summarry screen
    Given User logs into Netreveal Application"<UserName>"
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Open associated party
    And Link associated party to Alert other user summary view
    # And Logout

    Examples: 
      | UserName     | Password  | AssociatedPartyTaxNo |
      | teamleaderuk | Password1 |                      |

  @NGTM-10714 @Regression
  Scenario Outline: 128_Supervisor_Link Account(s) to New Alert(Account Details page)
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> accounts
    Then Search Account by Account Name "<AccountName>"
    And Open Account
    And Link accounts to new alert to other customer summary screen
    # And Logout

    Examples: 
      | UserName     | Password  | AccountName |
      | teamleaderuk | Password1 | Test User 2 |

  @NGTM-10725 @Regression
  Scenario Outline: 129_Supervisor_Alert_Link Customer to New Alert  Tree View
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Link customer to Alert via tree view "<CustomerID>","<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CustomerID       | SuccessMessage                         |
      | teamleaderuk | Password1 | 21/07/2021     | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-9942 @fix
  Scenario Outline: 130_Supervisor_Preview disclosure
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>","<CreatedBetween>"
    Then Send disclosure file to NCA "<SuccessMessage>"
    # And Logout
    Then Launch mailbox for sending approved disclosure file

    Examples: 
      | UserName     | Password  | SuccessMessage                         | DisclosureStatus |
      | teamleaderuk | Password1 | CFG-20009 - Workflow action completed. | Approved         |

  @NGTM-10222 @Regression
  Scenario Outline: 131_Supervisor_Close Case
    Given User logs into Netreveal Application"<UserName>"
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    # And Logout

    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          | CaseClosing_Reason     | SuccessMessage                         |
      | teamleaderuk | Password1 | 01/06/2021     | Under Investigation | Investigation Complete | CFG-20009 - Workflow action completed. |

  @NGTM-10320 @Regression
  Scenario Outline: 132_Supervisor_Change Case type_sub-type
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Change case type and subtype

     # And Logout
    Examples: 
      | UserName     | Password  | CreatedBetween | CaseStatus          |
      | teamleaderuk | Password1 | 01/06/2021     | Under Investigation |

  #---------------------------------------- Sprint 103-----------------------------------------------------------------
  @LBGAML-23116
  Scenario Outline: Command & Control Reports > Few fields are either truncated or not displayed in full
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    Then On summary tab verify "Manual Submission Intervention","Portal Submission Required","Technical Submission Failure" tab is fully displayed

    Examples: 
      | UserName     | Password  | Channel         | DataSource      | Category | Dimension         | Metric               | Series | GraphType   |
      | teamleaderuk | Password1 | AML Disclosures | All Disclosures |          | Disclosure Status | Count of Disclosures |        | Chart: Bar� |

  @LBGAML-23116
  Scenario Outline: Command & Control Reports > Few fields are either truncated or not displayed in full
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    Then On summary tab verify "AML - Correspondent Banking","AML - Suspicious Activity",""link is fully displayed

    Examples: 
      | UserName     | Password  | Channel         | DataSource      | Category  | Dimension         | Metric               | Series | GraphType   |
      | teamleaderuk | Password1 | AML             | Alerts          |AML Alerts | Alert Status      | Count of Alerts      |Sub Type| Chart: Bar� |
