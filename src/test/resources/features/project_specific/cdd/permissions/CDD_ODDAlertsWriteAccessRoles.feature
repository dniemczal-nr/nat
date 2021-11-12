@all
@common
@P1
@WriteAccessAlertPermissionCDD_ODD
Feature: [CDD][P1] Write Access Alert Permissions CDD and ODD

  Background:
    Given I open environment

########## 1986 Test Case 1 ##########
  @DNBPLATMIG-1986
  Scenario: CDD - Test for visibility of key actions in any alert
    And I log into application by login: "cdd_dnb" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.NEW.ACTIONS"
    And I logout from application
    Then I am on login page

########## 1986 Test Case 2,3 ##########
  @DNBPLATMIG-1986
  Scenario: CDD - Test for no functionality for Cases
    And I log into application by login: "cdd_dnb" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE             | FIELD NAME   | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME    | 1          | Matching Alerts |
      | Permission denied | RELATED_CASE | 1          | Matching Alerts |
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I go to Home Page
    # Customers
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    Then I do not see icon button with hint: "Link customer(s) to an existing case"
    And I do not see icon button with hint: "Create Case on selected customer(s)"
    And I do not see icon button with hint: "Link customer(s) to the current case"
    Then I see icon button with hint: "Link To Current Alert"
    # Accounts
    And I select menu option: "Back Office->Accounts" to call screen
    Then I do not see icon button with hint: "Link selected Account(s) to an existing case"
    And I do not see icon button with hint: "Create Case on selected account(s)"
    And I do not see icon button with hint: "Link selected Account(s) to the current case"
    Then I see icon button with hint: "Link selected Account(s) to the current alert"
    # Transaction
    And I select menu option: "Back Office->Transactions" to call screen
    Then I do not see icon button with hint: "Link selected Transaction(s) to an existing case"
    And I do not see icon button with hint: "Create Case on selected Transaction(s)"
    And I do not see icon button with hint: "Link selected Transaction(s) to the current case"
    Then I see icon button with hint: "Link selected Transaction(s) to the current alert"
    # Cards
    And I select menu option: "Back Office->Cards" to call screen
    Then I do not see icon button with hint: "Link selected cards(s) to an existing case"
    And I do not see icon button with hint: "Create Case on selected cards(s)"
    And I do not see icon button with hint: "Link selected cards(s) to the current case"
    Then I see icon button with hint: "Link selected cards(s) to the current alert"
    And I logout from application
    Then I am on login page

########## 1997 Test Case 1 ##########
  @DNBPLATMIG-1997
  Scenario: ODD - Test for visibility of key actions in any alert
    And I log into application by login: "odd_dnb" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.NEW.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-2405"
    And I click on tab with label: "Alert Management"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

########## 1997 Test Case 2,3 ##########
  @DNBPLATMIG-1997
  Scenario: ODD - Test for no functionality for Cases
    And I log into application by login: "odd_dnb" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE             | FIELD NAME   | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME    | 1          | Matching Alerts |
      | Permission denied | RELATED_CASE | 1          | Matching Alerts |
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I do not see any element with id: "DNB_CDD_AlertRelatedCasestab"
    And I go to Home Page
    # Customers
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    Then I do not see icon button with hint: "Link customer(s) to an existing case"
    And I do not see icon button with hint: "Create Case on selected customer(s)"
    And I do not see icon button with hint: "Link customer(s) to the current case"
    Then I see icon button with hint: "Link To Current Alert"
    # Accounts
    And I select menu option: "Back Office->Accounts" to call screen
    Then I do not see icon button with hint: "Link selected Account(s) to an existing case"
    And I do not see icon button with hint: "Create Case on selected account(s)"
    And I do not see icon button with hint: "Link selected Account(s) to the current case"
    Then I see icon button with hint: "Link selected Account(s) to the current alert"
    # Transaction
    And I select menu option: "Back Office->Transactions" to call screen
    Then I do not see icon button with hint: "Link selected Transaction(s) to an existing case"
    And I do not see icon button with hint: "Create Case on selected Transaction(s)"
    And I do not see icon button with hint: "Link selected Transaction(s) to the current case"
    Then I see icon button with hint: "Link selected Transaction(s) to the current alert"
    # Cards
    And I select menu option: "Back Office->Cards" to call screen
    Then I do not see icon button with hint: "Link selected cards(s) to an existing case"
    And I do not see icon button with hint: "Create Case on selected cards(s)"
    And I do not see icon button with hint: "Link selected cards(s) to the current case"
    Then I see icon button with hint: "Link selected cards(s) to the current alert"
    And I logout from application
    Then I am on login page

########## Test Case 1 ##########
  @DNBPLATMIG-2168
  Scenario: CDD Alerts Write Access
    When I log into application by login: "cdd_dnb" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
#    And I go to any active alert assigned to: "CDD DNB" with type: "CDD - Customer Acceptance" and status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.ALERT_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page

########## Test Case 2 ##########
  @DNBPLATMIG-2168
  Scenario: ODD Alerts Write Access
    When I log into application by login: "test_user_oddalerts" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click Key Action button with label: "Assign To Me"
#    And I go to any active alert assigned to: "Test UserODDAlerts" with type: "CDD - ODD" and status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.ASSIGNED_USER_ALERT_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2426
  Scenario: DNB CDD Write Access should not see Cases
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
######    Preparing Test Data
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER" in section name: "Alert Management"
#    Other Associated Parties
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Other Associated Parties"
    And I click value: "Personal" from toolbar button with name: "Create Associated Party"
    And I enter value: "LastNameCDD" to text field: "LASTNAME"
    And I click button with label: "Save"
#    Accounts
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Alert"
    And I enter value: "REFACCTEST10020090105" to text field: "ACCOUNT_NAME"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "List View"
    And I click icon button with hint: "Link selected transaction(s) to the current case"
#    Cards
    And I click on tab with label: "Cards"
    And I click icon button with hint: "Link a card to the Alert"
    And I enter value: "CARD-1-20050809" to text field: "CARD_NUMBER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CARD" in section name: "Matching Cards"
##    Transaction
#    And I click on tab with label: "Transactions"
#    And I click icon button with hint: "Link another transaction to the Alert"
#    And I enter value: "TXN-NUM-1-20090105" to text field: "SOURCE_TXN_NUM"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field " SOURCE_TXN_NUM" in section name: "List View"
#    Link to new Case
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link to New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
#    Link to a New Minor Group
    And I click Key Action button with label: "Link to a New Minor Group"
    And I enter value: "Test_Minor_Group_CDD" to text field: "NAME"
    And I click button with label: "Save"
#    Customer
    And I go to Customer with id: "02096044844_TEST_01"
    And I click on tab with label: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link to New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
######    TEST
    When I log into application by login: "cdd_dnb" and password: "Password1"
#  I do not see Cases section in All Minor Group
    And I select menu option: "Group Work->All Minor Group" to call screen
    And I click button with label: "Clear"
    And I enter value: "Test_Minor_Group_CDD" to text field: "MINORGROUP_NAME"
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I click on link in row: "1" in field "cell_EIM_Name" in section name: "Matching Minor Groups"
    Then I do not see any element with id: "EIM_ViewMinorGroupOptionPanelEIM_MinorGroupCases2_spanicon" in section: "Assemble and View Minor Group Information"
#  Alert
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I see following values in table
      | VALUE             | FIELD NAME   | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME    | 1          | Matching Alerts |
      | Permission denied | RELATED_CASE | 1          | Matching Alerts |
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I do not see any element with id: "DNB_CDD_AlertRelatedCasestab"
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Related Alerts"
    And I do not see any element with id: "EIM_AlertEntitiesRelatedCasestab"
#    Customer
    When I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "%0%" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE             | FIELD NAME   | ROW NUMBER | SECTION NAME       |
      | Permission denied | RELATED_CASE | 1          | Matching Customers |
    When I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Matching Customers"
    Then I do not see any element with id: "EIM_CustAccountCasesPersonaltab"
    When I click on tab with label: "Alerts"
    Then I see following values in table
      | VALUE             | FIELD NAME | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME  | 1          | Matching Alerts |
#    Associated Parties
    When I select menu option: "Back Office->Subjects->Associated Parties" to call screen
    And I enter value: "LastNameCDD" to text field: "ASSOCIATED_PARTY_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ASSOCIATED_PARTY_NAME" in section name: "Matching Associated Parties"
    And I do not see any element with id: "EIM_AssociatedPartySummary_Casestab"
    And I click on tab with label: "Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE             | FIELD NAME | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME  | 1          | Matching Alerts |
    #    Asccounts
    And I select menu option: "Back Office->Accounts" to call screen
    And I enter value: "REFACCTEST10020090105" to text field: "ACCOUNT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
    And I do not see any element with id: "EIM_SubjectAccountCasestab"
    And I click on tab with label: "Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I see following values in table
      | VALUE             | FIELD NAME | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME  | 1          | Matching Alerts |
##    Transactions
#    And I select menu option: "Back Office->Transactions" to call screen
#    And I enter value: ".." to text field: "SOURCE_TXN_NUM"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field " SOURCE_TXN_NUM" in section name: "List View"
#    And I do not see any element with id: "EIM_ViewTransactionSummaryCasestab"
#    And I click on tab with label: "Alerts"
#    And I see following values in table
#      | VALUE             | FIELD NAME | ROW NUMBER | SECTION NAME |
#      | Permission denied | CASE_NAME  | 1          | Alerts List  |
#    Cards
    And I select menu option: "Back Office->Cards" to call screen
    And I enter value: "CARD-1-20050809" to text field: "CARD_NUMBER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CARD_NUMBER" in section name: "Matching Cards"
    And I do not see any element with id: "EIM_ListCardAssocCasestab"
    And I click on tab with label: "Alerts"
    And I see following values in table
      | VALUE             | FIELD NAME         | ROW NUMBER | SECTION NAME |
      | Permission denied | CASE_NAME_SHORT_25 | 1          | Alerts List  |
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2426
  Scenario: DNB ODD Write Access should not see Cases
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
######    Preparing Test Data
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "DNB_AML_HMPG_ODDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER" in section name: "Alert Management"
#    Other Associated Parties
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Other Associated Parties"
    And I click value: "Personal" from toolbar button with name: "Create Associated Party"
    And I enter value: "LastNameCDD" to text field: "LASTNAME"
    And I click button with label: "Save"
#    Accounts
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Alert"
    And I enter value: "REFACCTEST19320090105" to text field: "ACCOUNT_NAME"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "List View"
    And I click icon button with hint: "Link selected transaction(s) to the current case"
#    Cards
    And I click on tab with label: "Cards"
    And I click icon button with hint: "Link a card to the Alert"
    And I enter value: "CARD-1-20050809" to text field: "CARD_NUMBER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CARD" in section name: "Matching Cards"
#    Transaction
    And I click on tab with label: "Transactions"
    And I click icon button with hint: "Link another transaction to the Alert"
    And I enter value: "TXN-NUM-1-20090105" to text field: "SOURCE_TXN_NUM"
    And I click button with label: "Search"
    And I click on link in row: "1" in field " SOURCE_TXN_NUM" in section name: "List View"
#    Link to new Case
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link to New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
#    Link to a New Minor Group
    And I click Key Action button with label: "Link to a New Minor Group"
    And I enter value: "Test_Minor_Group_ODD" to text field: "NAME"
    And I click button with label: "Save"
#    Customer
    And I go to Customer with id: "02096044844_TEST_01"
    And I click on tab with label: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link to New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
######    TEST
    When I log into application by login: "odd_dnb" and password: "Password1"
#  I do not see Cases section in All Minor Group
    And I select menu option: "Group Work->All Minor Group" to call screen
    And I click button with label: "Clear"
    And I enter value: "Test_Minor_Group_ODD" to text field: "MINORGROUP_NAME"
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I click on link in row: "1" in field "cell_EIM_Name" in section name: "Matching Minor Groups"
    Then I do not see any element with id: "EIM_ViewMinorGroupOptionPanelEIM_MinorGroupCases2_spanicon" in section: "Assemble and View Minor Group Information"
#  Alert
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I see following values in table
      | VALUE             | FIELD NAME   | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME    | 1          | Matching Alerts |
      | Permission denied | RELATED_CASE | 1          | Matching Alerts |
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I do not see any element with id: "DNB_CDD_AlertRelatedCasestab"
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Related Alerts"
    And I do not see any element with id: "EIM_AlertEntitiesRelatedCasestab"
#    Customer
    When I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "%0%" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE             | FIELD NAME   | ROW NUMBER | SECTION NAME       |
      | Permission denied | RELATED_CASE | 1          | Matching Customers |
    When I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Matching Customers"
    Then I do not see any element with id: "EIM_CustAccountCasesPersonaltab"
    When I click on tab with label: "Alerts"
    Then I see following values in table
      | VALUE             | FIELD NAME | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME  | 1          | Matching Alerts |
#    Associated Parties
    When I select menu option: "Back Office->Subjects->Associated Parties" to call screen
    And I enter value: "LastNameCDD" to text field: "ASSOCIATED_PARTY_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ASSOCIATED_PARTY_NAME" in section name: "Matching Associated Parties"
    And I do not see any element with id: "EIM_AssociatedPartySummary_Casestab"
    And I click on tab with label: "Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE             | FIELD NAME | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME  | 1          | Matching Alerts |
    #    Asccounts
    And I select menu option: "Back Office->Accounts" to call screen
    And I enter value: ".." to text field: "ACCOUNT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
    And I do not see any element with id: "EIM_SubjectAccountCasestab"
    And I click on tab with label: "Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I see following values in table
      | VALUE             | FIELD NAME | ROW NUMBER | SECTION NAME    |
      | Permission denied | CASE_NAME  | 1          | Matching Alerts |
#    Transactions
    And I select menu option: "Back Office->Transactions" to call screen
    And I enter value: ".." to text field: "SOURCE_TXN_NUM"
    And I click button with label: "Search"
    And I click on link in row: "1" in field " SOURCE_TXN_NUM" in section name: "List View"
    And I do not see any element with id: "EIM_ViewTransactionSummaryCasestab"
    And I click on tab with label: "Alerts"
    And I see following values in table
      | VALUE             | FIELD NAME | ROW NUMBER | SECTION NAME |
      | Permission denied | CASE_NAME  | 1          | Alerts List  |
#    Cards
    And I select menu option: "Back Office->Cards" to call screen
    And I enter value: "..." to text field: "CARD_NUMBER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CARD_NUMBER" in section name: "Matching Cards"
    And I do not see any element with id: "EIM_ListCardAssocCasestab"
    And I click on tab with label: "Alerts"
    And I see following values in table
      | VALUE             | FIELD NAME         | ROW NUMBER | SECTION NAME |
      | Permission denied | CASE_NAME_SHORT_25 | 1          | Alerts List  |
    And I logout from application
    Then I am on login page
