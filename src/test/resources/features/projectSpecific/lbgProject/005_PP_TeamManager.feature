Feature: Validate the navigations of Netreveal application

  @NGTM-10178 @Regression
  Scenario Outline: 001_Team Manager_Alert_Add Note
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Add note to Alert
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-10216 @Regression
  Scenario Outline: 002_Team Manager_Case_Add Note
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Add note and verify "<AddNoteText>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AddNoteText |
      | 01/01/2021     | Under Investigation | Adding Note |

  @NGTM-10251 @Regression
  Scenario Outline: 003_Team Manager_Alert_Remove Document
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    Then Remove attachment from Alert
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-10288 @Regression
  Scenario Outline: 004_Team Manager_Case_Remove Document
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Navigate to content -> attached files
    Then Remove document from case
    And Logout

    Examples: 
      | CaseID   |
      | CaseID 1 |

  @NGTM-10094 @Regression
  Scenario Outline: 005_Team Manager_AML Alert_Assign (Alert Screen)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    Then Assign Alert "<Name>"
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | Name            |
      | 01/01/2017     |             | Active         | New         | Team Manager UK |

  @NGTM-10137 @Regression
  Scenario Outline: 006_Team Manager_AML Alert_Assign (Search Alerts screen)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Select three Alerts "<AlertID>"
    Then Assign my Alerts "<Name>","<AssignedTo>"
    And Validate assigned Alerts "<Name>"
    And Logout
    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus | AlertID | Name           | AssignedTo |
      | 01/01/2021     |             | Active         | New         |         | Team Leader UK |            |

  @NGTM-10146 @Regression
  Scenario Outline: 007_Team Manager_Case_Reopen
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Reopen case "<CaseReopenReason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus | CaseReopenReason                | SuccessMessage                         |
      |                | Closed     | Additional Information Received | CFG-20009 - Workflow action completed. |

  @NGTM-10186 @Regression
  Scenario Outline: 008_Team Manager_Cases_Add Document
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Navigate to content -> attached files
    Then Add document to case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/01/2021     | Under Investigation |

  @NGTM-10045 @Regression
  Scenario Outline: 009_Team Manager_Case_Close(Close Requested)
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<TypeSubType>","<SuccessMessage>"
    And Request Close case "<Name>","<Groups>"
    And Logout
    And User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType      | SuccessMessage                         | Name           | Groups                      | CreatedBetween | CaseStatus      | CaseClosing_Reason |
      | Automation Case Name | Automation Case Description | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader | 01/01/2021     | Close Requested |                    |

  @NGTM-10141 @Regression
  Scenario Outline: 010_Team Manager_Case_Close
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    Then Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CaseClosing_Reason     | SuccessMessage                         |
      | 01/01/2021     | Under Investigation | Investigation Complete | CFG-20009 - Workflow action completed. |

  @NGTM-10219 @Regression
  Scenario Outline: 011_Team Manager_Case_Reopen(Case QA)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    Then Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Reopen case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus | CaseReopenReason                | SuccessMessage                         |
      |                | Case QA    | Additional Information Received | CFG-20009 - Workflow action completed. |

  @NGTM-10317 @Regression
  Scenario Outline: 012_Team Manager_Case_Information Received
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Move case to Pending state
    And Logout
    Then User logs into Netreveal Application PP TeamMangerUKUserName
    And Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Move case from Pending to Under Investigation state using Info Received
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CreatedBetween | CaseStatus |
      | 01/01/2021     | Under Investigation | 01/01/2021     | Pending    |

  @NGTM-10370 @Regression
  Scenario Outline: 013_Team Manager_Case_Move To Pending
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Move case to Pending state other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      |                | Under Investigation |

  @NGTM-10770 @Regression
  Scenario Outline: 014_Team Manager_Add Document Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Add attachment to Alert
    And Logout

    Examples: 
      | CreatedBetween |
      | 01/01/2021     |

  @NGTM-12519 @Regression
  Scenario Outline: 015_Team Manager_Create (Add) Associated Party Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Add associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>"
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName |
      | 22/03/2021     |                          |                         |

  @NGTM-12771 @Regression
  Scenario Outline: 016_Team Manager_Send Email (single action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Navigate to Alert contents email
    And Logout

    Examples: 
      | CreatedBetween |
      | 22/12/2021     |

  @NGTM-12772 @Regression
  Scenario Outline: 017_Team Manager_Send Email (mass action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Select three Alerts "<AlertID>"
    And Send email mass action
    And Logout

    Examples: 
      | CreatedBetween | AlertID |
      | 22/12/2021     |         |

  @NGTM-13909 @Regression
  Scenario Outline: 018_Team Manager_Send Notification Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Send notification "<Name>","<SuccessMessage>"
    And Logout

    Examples: 
      | Name             | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-13910 @Regression
  Scenario Outline: 019_Team Manager_Link Customer to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         |
      | 22/12/2021     | CUST-CT-10101003 | CFG-20009 - Workflow action completed. |

  @NGTM-13911 @Regression
  Scenario Outline: 020_Team Manager_Link Customer to Current Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link customer to Alert via tree view "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CustomerID       | SuccessMessage                         |
      | 01/01/2021     | CUST-CT-10101005 | CFG-20009 - Workflow action completed. |

  @NGTM-13912 @Regression
  Scenario Outline: 021_Team Manager_Link Account to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link account to Alert "<AccountNumber>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | AccountNumber   | SuccessMessage                         |
      | 01/01/2021     | ACC-AT-10101001 | CFG-20009 - Workflow action completed. |

  @NGTM-13913 @Regression
  Scenario: 022_Team Manager_Link Account to Current Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> accounts
    And Link accounts to current alert Other User
    And Logout

  @NGTM-13914 @Regression
  Scenario Outline: 023_Team Manager_Link Transactions to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link transaction to Alert "<TransactionID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | TransactionID    | SuccessMessage                         |
      | 01/01/2021     | TRB-KB-100000001 | CFG-20009 - Workflow action completed. |

  @NGTM-13915 @Regression
  Scenario Outline: 024_Team Manager_Link Transactions to Current Alert (mass action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> transactions
    And LinkTransactionToCurrentAlert "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. |

  @NGTM-14831 @Regression
  Scenario Outline: 025_Team Manager_Link Employee to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | EmployeeID | SuccessMessage                         |
      | 01/01/2021     |          7 | CFG-20009 - Workflow action completed. |

  @NGTM-15533 @Regression
  Scenario Outline: 026_Team Manager_Link Associated Party to Current Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Navigate to back office -> subjects -> associated parties
    And Search associated party by tax number "<AssociatedPartyTaxNo>"
    And Select three associated parties from search result
    And Link associated party to current Alert "<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyTaxNo | SuccessMessage                         |
      | 01/01/2021     |                      | CFG-20009 - Workflow action completed. |

  @NGTM-15534 @Regression
  Scenario Outline: 027_Team Manager_Link Associated Party to New Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And Open Alert
    And Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |
      | 01/01/2021     |                          |                         | CFG-20009 - Workflow action completed. |

  @NGTM-15535 @Regression
  Scenario Outline: 028_Team Manager_Unlink Customer from Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Unlink customer from Alert "<CustomerID>"
    And Logout

    Examples: 
      | AlertID    | CustomerID       |
      | AlertID 10 | CUST-CT-10101003 |

  @NGTM-15536 @Regression
  Scenario Outline: 029_Team Manager_Unlink Account from Alert Negative_Alert Workflow
    #commented below lines by BAE as data is created using testdata
    #Given User logs into Netreveal Application PP L2UKUser
    #When NavigateToMyWorkAndMyAlertsAndCreateAlert
    #And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert Reason>","<Reported By>","<Alert Type>","<Sub Category>","<Due Date>","<Bureau>",""
    #Then LinkAccountToAlert "<AccountNumber>","<SuccessMessage>"
    #And Logout
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Unlink account from Alert other user
    And Logout

    Examples: 
      | AlertID    | AccountNumber   | CustomerID |
      | AlertID 12 | ACC-AT-10101001 |            |

  @NGTM-15537 @Regression
  Scenario Outline: 030_Team Manager_Unlink Transaction from Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Unlink transaction from Alert "<TransactionID>"
    And Logout

    Examples: 
      | AlertID   | TransactionID    |
      | AlertID 9 | TRB-KB-100000001 |

  @NGTM-14832 @Regression
  Scenario Outline: 031_Team Manager_Unlink Employee from Alert Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Unlink employee from Alert other user
    And Logout

    Examples: 
      | AlertID    |
      | AlertID 11 |

  @NGTM-15538 @Regression
  Scenario Outline: 032_Team Manager_Unlink Associated Party from Alert Negative_Alert Workflow
    #commented below lines by BAE as data is created using testdata
    #Given User logs into Netreveal Application PP L2UKUser
    #When NavigateToMyWorkAndMyAlertsAndCreateAlert
    #And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert Reason>","<Reported By>","<Alert Type>","<Sub Category>","<Due Date>","<Bureau>"
    #Then LinkAssociatedPartyToAlert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    #And Logout
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Unlink associated party from Alert other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 2 |

  @NGTM-15539 @Regression
  Scenario Outline: 033_Team Manager Change Relationship Type Transaction Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Change relationship type of Alert transaction other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 3 |

  @NGTM-15540 @Regression
  Scenario Outline: 034_Team Manager_Change Relationship Type Account Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Change relationship type of Alert account other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 4 |

  @NGTM-15541 @Regression
  Scenario Outline: 035_Team Manager_Make Main Customer Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Make customer a main customer other user
    And Logout

    Examples: 
      | AlertID   |
      | AlertID 5 |

  @NGTM-15990, @Regression
  Scenario Outline: 036_Team Manager_Cases_Change Case Type_Sub-Type
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Change case type and subtype
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/01/2021     | Under Investigation |

  @NGTM-15991, @Regression
  Scenario Outline: 037_Team Manager_Cases_Add Associated Party
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Add associated party to case other user
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      |                | Under Investigation |

  @NGTM-15992, @Regression
  Scenario Outline: 038_Team Manager_Case_ Link to Another Case_Single Action
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link case from related cases tab
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      |                | Under Investigation |

  @NGTM-15993, @Regression
  Scenario Outline: 039_Team Manager_Cases_Link Customer (Single Action)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | CustomerID       | SuccessMessage                         |
      |                | Under Investigation | CUST-CT-10101003 | CFG-20009 - Workflow action completed. |

  @NGTM-15994 @Regression
  Scenario Outline: 040_Team Manager_Case_ Link to Another Case_Mass Action
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Select three cases
    And Link selected case to current case
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      | 01/01/2021     | Under Investigation |

  @NGTM-13921 @Regression
  Scenario Outline: 041_Team Manager_Cases_Link Customer to New Case (Single Action)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> subjects -> customers
    And Search customer by customer ID "<CustomerID>"
    And Click through customer
    And Create new case on customer via customer details
    And Logout

    Examples: 
      | CustomerID       |
      | CUST-CT-10101001 |

  @NGTM-13922 @Regression
  Scenario Outline: 042_Team Manager_Case_ Negative_Send Notification
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Send notification "<Name>","<SuccessMessage>"
    And Logout

    Examples: 
      | Name               | SuccessMessage                         |
      | L1 Investigator UK | CFG-20009 - Workflow action completed. |

  @NGTM-15995 @Regression
  Scenario Outline: 043_Team Manager_Create Case_ Account Details_Cases_Negative
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> accounts
    And Search Account by Customer ID "<CUSTOMER ID>"
    And Open Account
    And Create Case from account details Other User
    And Logout

    Examples: 
      | CUSTOMER ID       |
      | CUST-CT-10101001 |

  @NGTM-12777 @Regression
  Scenario Outline: 044_Team Manager_Case_ Negative_Send Email
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Navigate to content -> email
    And Send email
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          |
      |                | Under Investigation |

  @NGTM-16741 @Regression
  Scenario Outline: 045_Team Manager_Cases_Link Customer(s) to Current Case (MassAction)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to current case other user "<SuccessMessage>"
    And Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | C%            | CFG-20009 - Workflow action completed. |

  @NGTM-16742 @Regression @up_wip
  Scenario Outline: 046_Team Manager_Case_ Change Relationship_Associated Party
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by created between and verify "<CreatedBetween>"
    And Open case
    And Change relationship type of associated party other user
    And Logout

    Examples: 
      | CreatedBetween        |
      | 22/11/2010-22/12/2022 |

  @NGTM-16743 @Regression
  Scenario Outline: 047_Team Manager_Case_ Change Relationship_Customer
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Open case
    And Change relationship type of customer other user
    And Logout

    Examples: 
      | CaseID   |
      | CaseID 4 |

  @NGTM-13931, @Regression
  Scenario Outline: 048_Team Manager_Cases_Link Account to New Case (Single Action)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link accounts to case "<AccountNumber>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AccountNumber   | SuccessMessage                         |
      | 01/01/2021     | Under Investigation | ACC-AT-10101002 | CFG-20009 - Workflow action completed. |

  @NGTM-16744 @Regression
  Scenario Outline: 049_Team Manager_Case_ Change Relationship_Employee
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by case ID and verify "<CaseID>"
    And Open case
    And Change relationship type of employee other user
    And Logout

    Examples: 
      | CaseID   |
      | CaseID 1 |

  @NGTM-13935 @Regression
  Scenario Outline: 050_Team Manager_Cases_Link Transaction to New Case (Single
    Action)

    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And ClickThroughTransaction
    Then CreateNewCaseOnTransactionAndVerify "<TransactionID>"
    And Logout

    Examples: 
      | TransactionID    |
      | TRB-KB-100000001 |

  @NGTM-13936 @Regression
  Scenario: 051_Team Manager_Cases_Link Transaction(s) to New Case (MassAction)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> transactions
    And LinkTransactionsoNewCase
    And Logout

  @NGTM-13937 @Regression
  Scenario Outline: 052_Team Manager_Cases_Link Transaction(s) to Current Case (MassAction)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> transactions
    And LinkTransactionToCurrentCase "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. |

  @NGTM-13938 @Regression
  Scenario Outline: 053_Team Manager_Cases_Link Transaction(s) to Existing Case (Mass
    Action)

    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> transactions
    And LinkTransactionsoExistingCase "<SuccessMessage>"
    And Logout

    Examples: 
      | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. |

  @NGTM-14837, @Regression
  Scenario Outline: 054_Team Manager_Cases_Link Employee to New Case (Single Action)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Open case
    And Link employee to case "<EmployeeID>","<SuccessMessage>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | EmployeeID | SuccessMessage                         |
      |                | Under Investigation |         14 | CFG-20009 - Workflow action completed. |

  @NGTM-15996 @Regression
  Scenario Outline: 055_Team Manager_Cases_Link Customer(s) to New Case (MassAction)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select three customers from search result
    And Link customers to new case "<SuccessMessage>"
    And Logout

    Examples: 
      | CUSTOMER_NAME | SuccessMessage                         |
      | C%            | CFG-20009 - Workflow action completed. |

  @NGTM-14839 @Regression
  Scenario Outline: 056_Team Manager_Link Employee (Single Action) Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    Then Link employee to Alert "<EmployeeID>","<SuccessMessage>"
    And Logout

    Examples: 
      | AlertID   | EmployeeID | SuccessMessage                         |
      | AlertID 1 |          5 | CFG-20009 - Workflow action completed. |

  @NGTM-15558 @Regression
  Scenario Outline: 057_Team Manager_Make Main Employee Negative_Alert Workflow
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Open Alert
    And Make employee a main customer "<SuccessMessage>"
    And Logout

    Examples: 
      | AlertID   | SuccessMessage                         |
      | AlertID 2 | CFG-20009 - Workflow action completed. |

  ########################################################################################################################################
  @NGTM-10210 @Regression
  Scenario Outline: 058_Team Manager_Case_Add Note_Inactive
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Add note and verify "<AddNoteText>"
    And Logout

    Examples: 
      | CreatedBetween              | CaseStatus | AddNoteText |
      |20/12/2000-20/12/2022        | Closed     | Adding Note |

  @NGTM-10245 @Regression
  Scenario Outline: 059_Team Manager_Case_Add Note_Inactive
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And Add note and verify "<AddNoteText>"
    And Logout

    Examples: 
      | CreatedBetween | CaseStatus          | AddNoteText |
      | 01/01/2021     | Reported and Closed | Adding Note |

  @NGTM-10050 @Regression @up_wip
  Scenario Outline: 060_Team Manager_Assign Cases(Mass Action)
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by assigned to and verify "<AssignedTo>"
    And Filter case by case status "<CaseStatus>"
    Then Select three cases
    And Assign case mass action "<Name>"
    And Verify assign case "<Name>"
    And Logout

    Examples: 
      | AssignedTo         | CaseStatus          | Name            |
      | L1 Investigator UK | Under Investigation | Team Manager UK |

  @NGTM-10102 @Regression1
  Scenario Outline: 061_Team Manager_Assign Case
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by assigned to and verify "<AssignedTo>"
    And Filter case by case status "<CaseStatus>"
    And Open case
    Then Assign case "<Name>"
    And Navigate to group work -> all cases
    And Verify assign case "<Name>"
    And Logout

    Examples: 
      | AssignedTo         | CaseStatus          | Name            |
      | L1 Investigator UK | Under Investigation | Team Manager UK |

  @NGTM-10258 @Regression
  Scenario Outline: 062_Team Manager_Closed Non Suspicious_Reopen Alert
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","",""
    And Open Alert
    And Reopen Alert
    And Logout

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus           |
      | 01/05/2021     |             | Inactive       | Closed Non Suspicious |
