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
    And I enter value: "test_user_case_cddreadonly" to filter field: "Login"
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

  @DNBPLATMIG-3088
    @DNBPLATMIG-2700
  Scenario: [AC S1] Check default view page when viewing CDD historic 6.5 scores
    When I log into application by login: "admin" and password: "password"
    Then I select menu option: "Back Office->Subjects->Customers" to call screen
    And I click button with label: "Clear"
    And I enter value: "FI010166112" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click element with label: "CDD Risk"
    And I run test for following jira stories: "DNBPLATMIG-2700"
    And I see value: "PMNO" in text field: "pairRight fieldspan_DNB_CDD_OrgUnit "
    And I clear step specific jiras
    And I click button with text: "Score Contributions"
    And I see section with name: "Historic CDD Scores"
    And I see section with name: "Historic Score Contributions"
    And I go to next page
    And I click on link in row: "1" in field "cell_DNB_65_Historic_CDD_ContributionsLink_1" in section name: "Historic CDD Scores"
    And I see text: "2" in section: "Historic CDD Scores"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  Scenario:  Search Cases CDD Read Only
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  Scenario: CDD - Unlinking permission denied
    When I log into application by login: "admin" and password: "password"
######    Preparing Test Data
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "a" to filter field: "Main Customer"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I store value in field: "SUBJECT_SRC_REF_ID"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER" in section name: "Alert Management"
#    Other Associated Parties
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Other Associated Parties"
    And I click value: "Personal" from toolbar button with name: "Create Associated Party"
    And I enter value: "XYZLastNameCDD" to text field: "LASTNAME"
    And I click button with label: "Submit" in popup section
#    Cards
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Cards"
    And I click icon button with hint: "Link a card to the Alert"
    And I enter value: "* " to text field: "CARD_NUMBER"
    And I click button with label: "Search"
    And I store value in field: "SELECT_CARD" in row: "1" in section name: "Matching Cards"
    And I click on link in row: "1" in field "SELECT_CARD" in section name: "Matching Cards"
#    Link to new Case
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
#    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
#    And I click radio button with label: "Internal"
#    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
#    And I click button with label: "Save"
#    Link to a New Minor Group
    And I click Key Action button with label: "Link to a New Minor Group"
    And I enter value: "Test_Minor_Group_CDD" to text field: "NAME"
    And I click button with label: "Save"
    ## Test
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    And I go to Customer with id: "[SUBJECT_SRC_REF_ID]"
    And I enter value: "[CASE_NAME]" to filter field: "Name"
    And I click on link in row: "1" in field " CASE_NAME" in section name: "Cases"
    And I do not see icon button with hint: "Send notification"
    And I do not see icon button with hint: "Link an Alert to the Case"
#    And I click element with label: "Current Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
#    And I see warning containing message: "Your privileges do not allow you to view this screen"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And Icon Button with title: "Unlink Customer from Case" is disabled
    And I click element with label: "Other Associated Parties"
    And I see value: "Permission denied" in field: " UNLINK_IMG_SRC" in row: "1" in section name: "Other Associated Parties"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Cards"
    And I see value: "Permission denied" in field: " UNLINK_IMG_SRC" in row: "1" in section name: "Cards"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Minor Groups"
    And Icon Button with title: "Unlink Case from Minor Group" is disabled
#    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
#    And I see value: "Permission denied" in row: "1" in column with text: "Delete" in section name: "Attached Files"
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
  Scenario: CDD Case - Add Note, export to csv, Audit log
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "CDD - Customer Acceptance", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    When I log into application by login: "test_user_case_cddreadonly" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I select tab: "Add Note" in Assemble and View Case Information menu
    And I click button with label: "Cancel" in popup section
    And I click icon button with hint: "Export to CSV"
    And I select tab: "Audit" in Assemble and View Case Information menu
    And I see section with name: "Audit Log"
    Then I logout from application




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
    And I click element with label: "CDD Risk"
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



