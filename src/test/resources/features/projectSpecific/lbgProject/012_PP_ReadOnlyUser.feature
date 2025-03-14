Feature: Validate the navigations of Netreveal application

  @NGTM-10095 @Regression
  Scenario Outline: 001_Read Only_Alert_Add Note
    Given User logs into Netreveal Application PP ReadOnlyAddNoteUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Add note to Alert
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus           |
      | 01/01/2019     |             | Inactive       | Closed Non Suspicious |

  @NGTM-10044 @Regression
  Scenario Outline: 002_Read Only_Case_Close(Close Requested)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Request Close case "<Name>","<Groups>"
    And Logout
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    #And CloseCase Other User "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | Name | Groups                      | CreatedBetween | CaseStatus | CaseClosing_Reason |
      | Automation Case Name | Automation Case Description | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |      | GG_NetReveal_UK_Team_Leader | 21/09/2021     | Closed     |                    |

  @NGTM-10181 @Regression
  Scenario Outline: 003_Read Only_Cases_Add Document
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    And Navigate to content -> attached files
    And Add document to case
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/01/2021     | Under Investigation |

  @NGTM-10253 @Regression @up_wip
  Scenario Outline: 004_Read Only_Case_Close
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    #Then CloseCase Other User "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CaseClosing_Reason     | SuccessMessage                         |
      |  01/01/2021    | Under Investigation | Investigation Complete | CFG-20009 - Workflow action completed. |

  @NGTM-10345 @Regression
  Scenario Outline: 005_Read Only_Case_Reopen(Case QA)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Open case
    Then Case QA Review other user
    And Logout
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Open case read only
    And Reopen case other user
    Then Logout

    Examples: 
      | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | CaseID | CaseReopenReason                | CaseClosing_Reason     |
      | Automation Case Name | Automation Case Description | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. |        | Additional Information Received | Investigation Complete |

  @NGTM-10417 @Regression
  Scenario Outline: 006_Read Only_Case_Reopen
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    And Reopen case other user
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus | CaseReopenReason                | SuccessMessage                         |
      | 21/09/2021     | Closed     | Additional Information Received | CFG-20009 - Workflow action completed. |

  @NGTM-10501 @Regression
  Scenario Outline: 007_Read Only_Case_Information Received
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Move case to Pending state
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Open case read only
    Then Move case from Pending to Under Investigation state using Info Received other user
    Then Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CaseID |
      | 23/10/2021     | Under Investigation |        |

  @NGTM-10555 @Regression
  Scenario Outline: 008_Read Only_Case_Move To Pending
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then Move case to Pending state other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 23/10/2021     | Under Investigation |

  @NGTM-15976 @Regression
  Scenario Outline: 009_Read Only_Cases_Change Case Type_Sub-Type
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then Change case type and subtype other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/09/2021     | Under Investigation |

  @NGTM-15977 @Regression
  Scenario Outline: 010_Read Only_Cases_Add Associated Party
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then Add associated party to case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/09/2021     | Under Investigation |

  @NGTM-15978 @Regression
  Scenario Outline: 011_Read Only_Case_ Link to Another Case_Single Action
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then Link case from related cases tab other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/09/2021     | Under Investigation |

  @NGTM-15979 @Regression
  Scenario Outline: 012_Read Only_Cases_Link Customer (Single Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then Link customer to case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/09/2021     | Under Investigation |

  @NGTM-15980 @Regression
  Scenario Outline: 013_Read Only_Case_ Link to Another Case_Mass Action
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    Then Link selected case to current case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/09/2021     | Under Investigation |

  @NGTM-13916 @Regression
  Scenario Outline: 014_Read Only_Cases_Link Customer to New Case (Single Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Click through customer
    And Create new case on customer via customer details other user
    And Logout

    Examples: 
      | CustomerID       |
      | CUST-CT-10101001 |

  @NGTM-13917 @Regression
  Scenario: 015_Read Only_Case_ Send Notification
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Send notification other user
    And Logout

  @NGTM-15981 @Regression
  Scenario Outline: 016_Read Only_Cases_Link Customer(s) to New Case (Mass Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to new case other user "<SuccessMessage>"
    And Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | C%            | CFG-20009 - Workflow action completed. |

  @NGTM-15982 @Regression
  Scenario Outline: 017_Read Only_Create Case_ Account Details_Cases
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> accounts
    And Search Account by Account Name "<AccountName>"
    And Open Account
    Then Create Case from account details Other User
    And Logout

    Examples: 
      | AccountName |
      | Test User 1 |

  @NGTM-12773 @Regression
  Scenario Outline: 018_Read Only_Case_ Send Email
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then Navigate to content -> email
    And Send email other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/09/2021     | Under Investigation |

  @NGTM-16733 @Regression
  Scenario Outline: 019_Read Only_Cases_Link Customer(s) to Current Case (Mass
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    Then Link customers to current case other user "<SuccessMessage>"
    And Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | T%            | CFG-20009 - Workflow action completed. |

  @NGTM-16735 @Regression
  Scenario Outline: 020_Read Only_Case_ Change Relationship_Customer
    Given User logs into Netreveal Application PP ReadOnlyUKUserName   
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"    
    And Open case read only
    Then Change relationship type of customer other user
    And Logout
    
    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | CaseStatus           |
      | 01/01/2019     |             | Inactive       | Under Investigation |
      

  @NGTM-16736 @Regression
  Scenario Outline: 021_Read Only_Case_ Change Relationship_Employee
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"        
    And Open case read only
    Then Change relationship type of employee other user
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | CaseStatus           |
      | 01/01/2019     |             | Inactive       | Under Investigation |
      

  @NGTM-14833 @Regression
  Scenario Outline: 022_Read Only User_Link Employee (Single Action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by active status "<CreatedBetween>"
    When Open Alert read only
    Then Link employee to Alert other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-10803 @Regression
  Scenario Outline: 023_Read Only User_Add Document Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert read only
    And Add attachment to Alert
    Then Logout

    Examples: 
      | CreatedBetween |
      | 01/08/2021     |

  @NGTM-12520 @Regression
  Scenario Outline: 024_Read Only User_Create (Add) Associated Party Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert read only
    And Add associated party to Alert other user "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    Then Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName |
      | 01/01/2021     |                          |                         |

  @NGTM-12775 @Regression
  Scenario Outline: 025_Read Only User_Send Email (single action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert read only
    And Navigate to Alert contents email
    Then Send email other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-12776 @Regression
  Scenario Outline: 026_Read Only User_Send Email (mass action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Select three Alerts "<AlertID>"
    Then Send email mass action
    And Logout

    Examples: 
      | CreatedBetween | AlertID |
      | 01/01/2021     |         |

  @NGTM-13923 @Regression
  Scenario: 027_Read Only User_Send Notification Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Send notification other user
    And Logout

  @NGTM-13925 @Regression
  Scenario Outline: 028_Read Only User_Link Customer to Current Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert read only
    Then Link customer to Alert via tree view other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-13926 @Regression
  Scenario Outline: 029_Read Only User_Link Account to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert read only
    Then Link account to Alert other user "<AccountNumber>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | AccountNumber | SuccessMessage                         |
      | 01/01/2021     |               | CFG-20009 - Workflow action completed. |

  @NGTM-13927 @Regression
  Scenario: 030_Read Only User_Link Account to Current Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> accounts
    Then Link accounts to current alert Other User
    And Logout

  @NGTM-13928 @Regression
  Scenario Outline: 031_Read Only User_Link Transactions to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert read only
    Then Link transaction to Alert other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-13930 @Regression
  Scenario: 032_Read Only User_Link Transactions to Current Alert (mass action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> transactions
    And LinkTransactionToCurrentAlert Other User
    Then Logout

  @NGTM-15542 @Regression
  Scenario Outline: 033_Read Only User_Link Associated Party to Current Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert read only
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to current Alert other user
    Then Logout

    Examples: 
      | CreatedBetween | AssociatedPartyTaxNo |
      | 01/01/2021     |  %1%                 |

  @NGTM-15544 @Regression
  Scenario Outline: 034_Read Only User_Unlink Customer from Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Unlink customer from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | %A%       |

  @NGTM-15543 @Regression
  Scenario Outline: 035_Read Only User_Link Associated Party to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert read only
    Then Link associated party to Alert other user
    And Logout

    Examples: 
      | CreatedBetween |
      | 11/07/2021     |

  @NGTM-15546 @Regression
  Scenario Outline: 036_Read Only User_Unlink Transaction from Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Unlink employee from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | %A%       |

  @NGTM-15545 @Regression
  Scenario Outline: 037_Read Only User_Unlink Account from Alert Negative_Alert Workflow
    #commented below lines by BAE as data is created using testdata
    #Given User logs into Netreveal Application PP L2UKUser
    #When NavigateToMyWorkAndMyAlertsAndCreateAlert
    #And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert Reason>","<Reported By>","<Alert Type>","<Sub Category>","<Due Date>","<Bureau>"
    #Then LinkAccountToAlert "<AccountNumber>","<SuccessMessage>"
    #And Logout
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Unlink account from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | %A%       |

  @NGTM-15548 @Regression
  Scenario Outline: 038_Read Only User_Change Relationship Type Transaction Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Change relationship type of Alert transaction other user
    And Logout

    Examples: 
      | AlertID   |
      | %A%       |

  @NGTM-15547 @Regression
  Scenario Outline: 039_Read Only User_Unlink Associated Party from Alert Negative_Alert Workflow
    #commented below lines by BAE as data is created using testdata
    #Given User logs into Netreveal Application PP L2UKUser
    #When NavigateToMyWorkAndMyAlertsAndCreateAlert
    #And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert Reason>","<Reported By>","<Alert Type>","<Sub Category>","<Due Date>","<Bureau>"
    #Then LinkAssociatedPartyToAlert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    #And Logout
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Unlink associated party from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | %A%       |

  @NGTM-14836 @Regression
  Scenario Outline: 040_Read Only User_Unlink Employee from Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Unlink employee from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | %A%       |

  @NGTM-15551 @Regression
  Scenario Outline: 041_Read Only User_Make Main Employee Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Make employee a main customer other user
    And Logout

    Examples: 
      | AlertID   |
      |  %A%      |

  @NGTM-15550 @Regression
  Scenario Outline: 042_Read Only User_Make Main Customer Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Make customer a main customer other user
    And Logout

    Examples: 
      | AlertID   |
      | %A%       |

  @NGTM-13943 @Regression
  Scenario: 043_Read Only_Cases_Link Transaction(s) to New Case (Mass Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> transactions
    And LinkTransactionsoNewCase Other User
    And Logout

  @NGTM-13942 @Regression
  Scenario Outline: 044_Read Only_Cases_Link Transaction to New Case (Single Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And ClickThroughTransaction
    Then CreateNewCaseOnTransactionAndVerify "<TransactionID>"
    And Logout

    Examples: 
      | TransactionID    |
      | TRB-KB-100000001 |

  @NGTM-13941 @Regression
  Scenario Outline: 045_Read Only_Cases_Link Account to New Case (Single Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then Link accounts to case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 21/09/2021     | Under Investigation |

  @NGTM-15549 @Regression
  Scenario Outline: 046_Read Only User_Change Relationship Type Account Negative_Alert Workflow
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert read only
    Then Change relationship type of Alert account other user
    And Logout

    Examples: 
      | AlertID   |
      | %A%       |

  @NGTM-14841 @Regression
  Scenario Outline: 047_Read Only_Cases_Link Employee to New Case (Single Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then Link employee to case other user
    And Logout

    Examples: 
      | CreatedBetween        | CaseStatus          |
      | 08/12/2019-08/11/2021 | Under Investigation |

  @NGTM-13945 @Regression
  Scenario: 048_Read Only_Cases_Link Transaction(s) to Existing Case (Mass Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> transactions
    And LinkTransactionsoExistingCase for Read OnlyUK User
    And Logout

  @NGTM-13944 @Regression
  Scenario: 049_Read Only_Cases_Link Transaction(s) to Current Case (Mass Action)
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to back office -> transactions
    And LinkTransactionToCurrentCase Other User
    And Logout

  @NGTM-14842 @Regression
  Scenario Outline: 050_Read Only_Cases_UnLink Employee (Single Action) Negative_Case Workflow
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Link employee to case "<EmployeeID>","<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application PP ReadOnlyUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case read only
    Then UnLink employee from case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus             | EmployeeID | SuccessMessage                         | CreatedBetween        | CaseStatus          |
      | 23/11/2021     | Disclosure in Progress |         14 | CFG-20009 - Workflow action completed. | 23/11/2021-23/11/2021 | Under Investigation |

  @NGTM-16734 @Regression @up_wip
  Scenario Outline: 051_Read Only_Case_ Change Relationship_Associated Party
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by created between and verify "<CreatedBetween>"
    And Open case
    And Change relationship type of associated party other user
    Then Logout

    Examples: 
      | CreatedBetween            |
      |  22/11/2010-18/06/2024    |

  @NGTM-13924 @Regression
  Scenario Outline: 052_Read Only User_Link Customer to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    Then Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         |
      | 22/09/2021     | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |
