Feature: Validate the navigations of Netreveal application

  @NGTM-10051 @Regression
  Scenario Outline: 001_Quality Checker_Add Notes to Case
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"    
    And Add note and verify "<AddNoteText>"
    Then Logout

    Examples: 
      | CreatedBetween | CaseName   | AddNoteText |
      |                | %T%        | Adding Note |

  @NGTM-10147 @Regression
  Scenario Outline: 002_Quality Checker_Alert_Close(Alert QA to Close Non Suspicious)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by status "<CreatedBetween>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    Then Close Alert
    And Logout

    Examples: 
      | CreatedBetween | ActiveInactive | AlertStatus |
      | 21/07/2021     | Active         | Alert QA    |

  @NGTM-10218 @Regression
  Scenario Outline: 003_Quality Checker User_Add Document Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Add attachment to Alert
    And Logout

    Examples: 
      | CreatedBetween |
      | 21/07/2021     |

  @NGTM-12769 @Regression
  Scenario Outline: 004_Quality Checker User_Send Email (single action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Navigate to Alert contents email
    And Send email
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/06/2021     |

  @NGTM-15983 @Regression
  Scenario Outline: 005_Quality Checker_Cases_Change Case Type_Sub-Type
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"       
    And Open case
    Then Change case type and subtype other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |CaseName|
      |                | Under Investigation |%T%     |

  @NGTM-15984 @Regression
  Scenario Outline: 006_Quality Checker_Cases_Add Associated Party
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    #And SeachCaseByStatusAndVerify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Add associated party to case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |CaseName|
      |                | Under Investigation |%T%     |

  @NGTM-15985 @Regression
  Scenario Outline: 007_Quality Checker_Case_ Link to Another Case_Single Action
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    #And SeachCaseByStatusAndVerify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link case from related cases tab other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |CaseName|
      |                | Under Investigation |%T%     |

  @NGTM-15986 @Regression
  Scenario Outline: 008_Quality Checker_Cases_Link Customer (Single Action)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    #And SeachCaseByStatusAndVerify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link customer to case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |CaseName|
      |                | Under Investigation |%T%     |

  @NGTM-15987 @Regression
  Scenario Outline: 009_Quality Checker_Case_ Link to Another Case_Mass Action
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    #And SeachCaseByStatusAndVerify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    Then Link selected case to current case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |CaseName|
      |                | Under Investigation |%A%     |

  @NGTM-13918 @Regression
  Scenario Outline: 010_Quality Checker_Cases_Link Customer to New Case (Single Action)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Click through customer
    Then Create new case on customer via customer details other user
    And Logout

    Examples: 
      | CustomerID       |
      | CUST-CT-10101001 |

  @NGTM-13919 @Regression
  Scenario: 011_Quality Checker_Case_ Send Notification
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Send notification other user
    And Logout

  @NGTM-15988 @Regression
  Scenario Outline: 012_Quality Checker_Cases_Link Customer(s) to New Case (Mass Action)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to new case other user "<SuccessMessage>"
    And Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-15989 @Regression
  Scenario Outline: 013_Quality Checker_Create Case_ Account Details_Cases
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> accounts
    And Search Account by Customer ID "<CUSTOMER ID>"
    And Open Account
    Then Create Case from account details Other User
    And Logout

    Examples: 
      | CUSTOMER ID       |
      | CUST-CT-10101001 |

  @NGTM-12774 @Regression
  Scenario Outline: 014_Quality Checker_Case_ Send Email
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Navigate to content -> email
    Then Send email other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/06/2021     | Under Investigation |

  @NGTM-16737 @Regression
  Scenario Outline: 015_Quality Checker_Cases_Link Customer(s) to Current Case (Mass Action)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to current case other user "<SuccessMessage>"
    And Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-16738 @Regression
  Scenario Outline: 016_Quality Checker_Case_ Change Relationship_Associated Party
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    #And SeachCaseByCaseIDandVerify "<CaseID>"
    And Open case
    Then Change relationship type of associated party other user
    And Logout

    Examples: 
      | CaseName   |
      | %A%        |

  #Note: case should have Associated Party in it.
  @NGTM-16739 @Regression
  Scenario Outline: 017_Quality Checker_Case_ Change Relationship_Customer
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    And Open case
    Then Change relationship type of customer other user
    And Logout

    Examples: 
      | CaseName   |
      | %A%        |

  #Note:case should have Customer in it.
  @NGTM-13920 @Regression
  Scenario Outline: 018_Quality Checker_Cases_Link Account to New Case (Single Action)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    And Open case
    Then Link accounts to case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |CaseName|
      |                | Under Investigation |%T%			|

  @NGTM-16740 @Regression
  Scenario Outline: 019_Quality Checker_Case_ Change Relationship_Employee
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    And Open case
    Then Change relationship type of employee other user
    And Logout

    Examples: 
      | CaseName |
      | %T%			 |

  @NGTM-13929 @Regression
  Scenario Outline: 020_Quality Checker_Cases_Link Transaction to New Case
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And ClickThroughTransaction
    Then CreateNewCaseOnTransactionAndVerify "<TransactionID>"
    And Logout

    Examples: 
      | TransactionID    |
      | TRB-KB-100000001 |

  @NGTM-13932 
  Scenario: 021_Quality Checker_Cases_Link Transaction(s) to New Case
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> transactions
    And LinkTransactionsoNewCase Other User
    And Logout

  @NGTM-13933 @Regression
  Scenario: 022_Quality Checker_Cases_Link Transaction(s) to Current Case
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> transactions
    Then LinkTransactionToCurrentCase Other User
    And Logout

  @NGTM-13934 @Regression
  Scenario: 023_Quality Checker_Cases_Link Transaction(s) to Existing Case
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> transactions
    Then LinkTransactionsoExistingCase for Read OnlyUK User
    And Logout

  @NGTM-14834 @Regression
  Scenario Outline: 024_Quality Checker_Cases_Link Employee to New Case
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    And Open case
    Then Link employee to case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |CaseName|
      |                | Under Investigation |%A%			|

  @NGTM-14835 @Regression @up_wip
  Scenario Outline: 025_Quality Checker_Cases_UnLink Employee (Single Action) Negative_Case Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"
    And Open case
    Then UnLink employee from case other user
    And Logout

    Examples: 
      | CaseName   |
      | %T%				 |

  @NGTM-13939 @Regression
  Scenario Outline: 026_Quality Checker User_Link Transactions to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Link transaction to Alert other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 21/09/2021     |

  @NGTM-13940 @Regression
  Scenario: 027_Quality Checker User_Link Transactions to Current Alert (mass action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> transactions
    Then LinkTransactionToCurrentAlert Other User
    And Logout

  @NGTM-14838 @Regression
  Scenario Outline: 028_Quality Checker User_Link Employee to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Link employee to Alert other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-15552 @Regression
  Scenario Outline: 029_Quality Checker User_Link Associated Party to Current Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    When Link associated party to current Alert other user
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyTaxNo |
      | 01/01/2021     | %1%	                |

  @NGTM-15553 @Regression
  Scenario Outline: 030_Quality Checker User_Link Associated Party to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Link associated party to Alert other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/07/2021     |

  @NGTM-15554 @Regression
  Scenario Outline: 031_Quality Checker User_Unlink Customer from Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "CurrentDate"
    #And SearchAlertByAlertID "<AlertID>"
    And Open Alert
    Then Unlink customer from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 1 |

  @NGTM-15555 @Regression
  Scenario Outline: 032_Quality Checker User_Unlink Account from Alert Negative_Alert Workflow
    #commented below lines by BAE as data is created using testdata
    #Given User logs into Netreveal Application PP L1UKUser
    #When Navigate to group work -> all Alerts -> search all Alerts
    #Then SearchAlertBySourceAndStatus "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    #When Open Alert
    #Then LinkAccountToAlert "<AccountNumber>","<SuccessMessage>"
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    #And Search Alert by active status "<CreatedBetween>"
    #And SearchAlertByAlertID "<AlertID>"
    And Search Alert by created between date "CurrentDate"
    And Open Alert    
    Then Unlink account from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 2 |

  @NGTM-15556 @Regression
  Scenario Outline: 033_Quality Checker User_Unlink Transaction from Alert Negative_Alert Workflow
    # commented below lines by BAE as data is created using testdata
    #	Given User logs into Netreveal Application PP L1UKUser
    # When NavigateToMyWorkAndMyAlertsAndCreateAlert
    # Then CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>"
    # And LinkTransactionToAlert "<TransactionID>","<SuccessMessage>"
    # And Logout
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "CurrentDate"
    And Open Alert
    Then Unlink Transaction from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 3 |

  @NGTM-14840 @Regression
  Scenario Outline: 034_Quality Checker User_Unlink Employee from Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "CurrentDate"
    And Open Alert
    Then Unlink employee from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 4 |

  @NGTM-15557 @Regression
  Scenario Outline: 035_Quality Checker User_Unlink Associated Party from Alert Negative_Alert Workflow
    #commented below lines by BAE as data is created using testdata
    #Given User logs into Netreveal Application PP L2UKUser
    #When NavigateToMyWorkAndMyAlertsAndCreateAlert
    #And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert Reason>","<Reported By>","<Alert Type>","<Sub Category>","<Due Date>","<Bureau>"
    #Then LinkAssociatedPartyToAlert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    #And Logout
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "CurrentDate"
    And Open Alert
    Then Unlink associated party from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 5 |

  @NGTM-15559 @Regression
  Scenario Outline: 036_Quality Checker User_Change Relationship Type Transaction Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "CurrentDate"
    And Open Alert
    Then Change relationship type of Alert transaction other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 6 |

  @NGTM-15560 @Regression
  Scenario Outline: 037_Quality Checker User_Change Relationship Type Account Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "CurrentDate"
    And Open Alert
    Then Change relationship type of Alert account other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 7 |

  @NGTM-15561 @Regression
  Scenario Outline: 038_Quality Checker User_Make Main Customer Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "CurrentDate"
    And Open Alert
    Then Make customer a main customer other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 8 |

  @NGTM-15562 @Regression
  Scenario Outline: 039_Quality Checker User_Make Main Employee Negative_Alert Workflow
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by created between date "CurrentDate"
    And Open Alert
    Then Make employee a main customer other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 9 |

  ########################################################################################################################################
  @NGTM-10781 @Regression
  Scenario Outline: 040_Quality Checker User_Case_Link Transaction to New Case (Transaction Summary) (Negative)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> transactions
    And SearchTransactionByAccountID "<AccountNumber>"
    And ClickThroughTransaction
    Then CreateNewCaseOnTransactionAndVerify Other User
    And Logout

    Examples: 
      | AccountNumber   |
      | ACC-AT-10101001 |

  @NGTM-10568 @Regression
  Scenario Outline: 041_Quality Checker User_Alerts_Link An Associated Party (Single Action) Summary Screen (Negative)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Open associated party
    And Link associated party to Alert other user summary view
    And Logout

    Examples: 
      | AssociatedPartyTaxNo |
      | %1%                  |

  @NGTM-10593 @Regression
  Scenario Outline: 042_Quality Checker User_Link Customer to a New Case (Customer Summary Screen) (Negative)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Open customer
    And Link customers to new case other user summary screen
    And Logout

    Examples: 
      | CustomerID       |
      | CUST-CT-10101001 |

  @NGTM-10683 @Regression
  Scenario Outline: 043_Quality Checker User_Case_Link Account to a New Case (Single Action)(Account Details page)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> accounts
    Then Search Account by Account Name "<accountName>"
    And Open Account
    And Link accounts to new case to other customer summary screen
    And Logout

    Examples: 
      | accountName |
      | Test User 1 |

  @NGTM-10728 @Regression
  Scenario Outline: 044_Quality Checker User_Link Account(s) to New Alert(Account Details page)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> accounts
    Then Search Account by Account Name "<AccountName>"
    And Open Account
    And Link accounts to new alert to other customer summary screen
    And Logout

    Examples: 
      | AccountName |
      | Test User 1 |

  @NGTM-10706 @Regression @up_wip
  Scenario Outline: 045_Investigator L2_Alert_Link Transaction(s) to New Alert (Transaction Summary)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionDate "<TransactionDate>","<AccountNumber>"
    And Open Transcation
    And Link transaction to Alert other user summary screen
    Then Logout

    Examples: 
      | TransactionDate | AccountNumber   |
      | 11/10/2020      | ACC-AT-10101014 |

  @NGTM-10607 @Regression
  Scenario Outline: 046_Quality Checker User_Alerts_Link a Customer (Single Action)(Customer Summary Screen) (Negative)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Open customer
    And Link customers to new Alert other user summary screen
    And Logout

    Examples: 
      | CustomerID       |
      | CUST-CT-10101001 |

  @NGTM-10581 @Regression
  Scenario Outline: 047_Quality Checker User_Cases_Link An Associated Party (Single Action)_Via Tree View (Negative)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    Then Search case by case name and verify "<CaseName>"    
    And Open case
    And Link associated party to case via tree view other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |CaseName|
      |                | Under Investigation |%T%     |

  @NGTM-10739 @Regression
  Scenario Outline: 048_Quality Checker User_Alert_Link Customer to New Alert  Via Tree View
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link customer to Alert via tree view other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 21/07/2021     |

  @NGTM-10187 @Regression
  Scenario Outline: 049_Quality Checker_Alert_Add Note (Positive)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Add note to Alert
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-10103 @Regression
  Scenario Outline: 050_Quality Checker_Preview disclosure
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus>",""
    Then Preview disclosure "<SuccessMessage>"
    And Logout

    Examples: 
      | DisclosureStatus    | SuccessMessage                         |
      | Reported and Closed | CFG-20009 - Workflow action completed. |

  @NGTM-10259 @Regression
  Scenario Outline: 051_Quality Checker_QA Review Case (From Closed)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And QA review
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus |
      | 21/09/2021     | Closed     |

  @NGTM-10373 @Regression
  Scenario Outline: 052_Quality Checker_Alert_QA Review
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then QA review
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus           |
      | 01/09/2021     | MANUAL      | Inactive       | Closed Non Suspicious |

  @NGTM-10397 @Regression
  Scenario Outline: 053_Quality Checker_Alert_Reopen (Alert QA to Triage)
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then QA review
    Then Reopen Alert
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus           |
      | 01/09/2021     | MANUAL      | Inactive       | Closed Non Suspicious |
