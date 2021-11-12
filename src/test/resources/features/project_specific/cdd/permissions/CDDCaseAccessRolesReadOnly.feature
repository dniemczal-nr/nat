@all
@common
@P1
@CDDCaseAccessRolesReadOnly
Feature: [BASE][P1] CDD Case Access Roles Read Only

  Background:
    Given I open environment
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  Scenario:  CDD ReadOnly
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I see menu option: "Group Work->All Cases"
    Then I see menu option: "Group Work->All Minor Groups"
    Then I see menu option: "Back Office->Subjects->Customers"
    Then I see menu option: "Back Office->Subjects->Associated Parties"
    Then I see menu option: "Back Office->Subjects->Counterparties"
    Then I see menu option: "Back Office->Accounts"
    Then I see menu option: "Back Office->Transactions"
    Then I see menu option: "Back Office->Cards"
    Then I see menu option: "Back Office->Events"
    Then I see menu option: "Back Office->Search Customer Score"
    Then I see menu option: "Help->About"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1990
  Scenario: Test for Home Page: DNB_WLM_HomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: " test_user_case_cddreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: " test_user_case_cddreadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-1990
  Scenario: Test for Home Page: DNB_GenericHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: " test_user_case_cddreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_GenericHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: " test_user_case_cddreadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-2367
  @DNBPLATMIG-1990
  @DNBPLATMIG-2011
  Scenario:  Test for Home Page: DNB_InvestigatorHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: " test_user_case_cddreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I see warning containing message: "Your privileges do not allow you to view this screen"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  Scenario:  Search Cases
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-1990
  @DNBPLATMIG-2011
  Scenario: Key Actions no permission
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I do not see any key actions
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  Scenario: Add Note, export to csv, Audit log
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I hove over icon element with id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon"
    And I click button with label: "Add Note"
    And I click element by id: "EIM_CaseSummaryAddNotesEIM_PopupAddNoteCancelButton2_spanicon"
    And I click icon button with hint: "Export to CSV"
    And I click button with label: "Audit"
    And I see section with name: "Audit Log"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  Scenario: Unlinking permission denied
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
    And I click Key Action button with label: "Link To New Case"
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
#    And I select Entities tab in Assemble and View Alert Information menu and go to: "Accounts"
#    And I click icon button with hint: "Link an account to the Alert"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    ## Test
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I do not see icon button with hint: "Send notification"
    And I do not see icon button with hint: "Link alert(s) to a new case"
    And I click on tab with label: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see warning containing message: "Your privileges do not allow you to view this screen"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And Icon Button with title: "Unlink Customer from Case" is disabled
    And I click on tab with label: "Employees"
    And I see value: "Permission denied" in row: "1" in column with text: "Unlink" in section name: "Employees"
    And I click on tab with label: "Other Associated Parties"
    And I see value: "Permission denied" in row: "1" in column with text: "Unlink" in section name: "Other Associated Parties"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And Icon Button with title: "Unlink Account from Case" is disabled
    And I select Entities tab in Assemble and View Case Information menu and go to: "Cards"
    And Icon Button with title: "Unlink Card from Case" is disabled
    And I select Entities tab in Assemble and View Case Information menu and go to: "Transactions"
    And Icon Button with title: "Unlink this transaction from case" is disabled
    And I select Entities tab in Assemble and View Case Information menu and go to: "Minor Groups"
    And Icon Button with title: "Unlink Case from Minor Group" is disabled
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I see value: "Permission denied" in row: "1" in column with text: "Delete" in section name: "Attached Files"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudWork1_spanicon"
    And I see value: "Permission denied" in row: "1" in column with text: "Unlink" in section name: "Case Tasks"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  @DNBPLATMIG-1859
  Scenario: Risc Score Analysis
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I select menu option: "Back Office->Subjects->Customers" to call screen
    And I click button with label: "Clear"
    And I enter value: "%A%" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click on tab with label: "CDD Risk"
    And I click button with text: "Score Contributions"
    And I see section with name: "Historic CDD Scores"
    And I see section with name: "Historic Score Contributions"
    And I click button with text: "CDD Risk History"
    And I click button with text: "Risk Score Analysis"
    And I click button with text: "Score Contributions"
    And I see section with name: "Historic CDD Scores"
    And I see section with name: "Historic Score Contributions"
    And I logout from application
    Then I am on login page
