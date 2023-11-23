@all
@cdd_odd
@P1
@CDDAccessRoles
Feature: [BASE][P1] CDD ODD - Access Roles CDD

  Background:
    Given I open environment

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] CDD Case Write Access
    When I log into application by login: "user_case_all_dom" and password: "Password1"
    Then I see menu option: "My Work->Home"
    Then I see menu option: "My Work->My Cases->My Active Cases"
    Then I see menu option: "My Work->My Cases->Create AML Case"
    Then I see menu option: "My Work->My Minor Groups->My Minor Groups"
    Then I see menu option: "My Work->My Minor Groups->Create Minor Group"
    Then I see menu option: "My Work->My Tasks->Daily View"
    Then I see menu option: "My Work->My Tasks->Weekly View"
    Then I see menu option: "My Work->My Tasks->Overdue"
    Then I see menu option: "My Work->My Notifications->Inbox"
    Then I see menu option: "My Work->My Notifications->Sent Items"
    Then I see menu option: "My Work->My Notifications->Deleted Items"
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

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] CDD Case Write Access
    When I log into application by login: "cdd_dnb" and password: "Password1"
    Then I see menu option: "Home Page"
    Then I see menu option: "Change Password"
    Then I see menu option: "Logout"
    Then I see menu option: "My Work->Home"
    Then I see menu option: "My Work->My Alerts->My Active Alerts"
    Then I see menu option: "My Work->My Tasks->Daily View"
    Then I see menu option: "My Work->My Tasks->Weekly View"
    Then I see menu option: "My Work->My Tasks->Overdue"
    Then I see menu option: "My Work->My Notifications->Inbox"
    Then I see menu option: "My Work->My Notifications->Sent Items"
    Then I see menu option: "My Work->My Notifications->Deleted Items"
    Then I see menu option: "Group Work->All Alerts"
    Then I see menu option: "Group Work->All Minor Groups"
    Then I see menu option: "Group Work->CDD/ODD Historical Alerts"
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

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] Permissions to Investigator Home Page: Case Lists
    When I log into application by login: "testuesercddwriteaccess" and password: "Password1"
    Then I see section with name: "Case List"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] Search Cases CDD write access
    When I log into application by login: "testuesercddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I logout from application

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] Key Actions for CDD Cases
    When I log into application by login: "testuesercddwriteaccess" and password: "Password1"
    When I create new Case with narrativeCase: "test", type: "CDD - Customer Acceptance", organizationUnit: "Norway Eiendom"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I click Key Action button with label: "Close"
    And I click button with label: "Cancel"
    And I click Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I click Key Action button with label: "Link to an Existing Minor Group"
    And I click button with label: "Cancel"
    And I click Key Action button with label: "Link to a New Minor Group"
    And I click button with label: "Cancel"
#    And I click Key Action button with label: "Request For Information"
#    And I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] Functions
    When I log into application by login: "testuesercddwriteaccess" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I select first available Case checkbox on all Cases Page
    And I click icon button with hint: "Add Note"
    And I click button with label: "Cancel" in popup section
    And I click icon button with hint: "Export to CSV"
    And I logout from application

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] Assign - CDD Write Access
    When I log into application by login: "testuesercddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "2" in section name: "Matching Cases"
    And I click button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AssignUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    When I run test for following jira stories: "DNBPLATMIG-2404"
    And I click on link in row: "2" in field "CASE_NAME" in section name: "Matching Cases"
    And I select value: "Norway PB" from dropdown list with name: "ORGANIZATION_UNIT"
    Then I click button with label: "Update Case Details"
    And I see success containing message: "Workflow action completed."
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] Create Case
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I click element by id: "EIM_buttonSection_1EIM_Toolbar_Item_1684_button20_spanicon"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  @DNBPLATMIG-2650
  Scenario: Unlocking entities for the next scenario
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  @DNBPLATMIG-2650
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011][DNBPLATMIG-2650] Send email, notification, Add document
    When I log into application by login: "testuesercddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Under Investigation" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click icon button with hint: "Send notification"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I select value: "Prg-NR_Norway_PB_ODD-DNB" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_SelectEIMUserResults_userName_1" in section name: "Matching Users"
    And I enter value: "test" to text field: "NOTIFICATION"
    And I click button with label: "Send"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click icon button with hint: "Send Email"
    And I enter value: "test@baesystems.com" to text field: "USER_EMAIL"
    And I enter value: "test" to text field: "MESSAGE_BODY"
    And I click button with label: "Cancel"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    When I run test for following jira stories: "DNBPLATMIG-2650"
#    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
#    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
#    And I click radio button with label: "Internal"
#    And I click button with label: "Save"
#    And I see success containing message: "Workflow action completed."
#    And I see value: "Internal" in dropdown list with name: "DOCUMENT_SUBTYPE"
#    And I select value: "External" from dropdown list with name: "DOCUMENT_SUBTYPE"
#    And I click button with label: "Save"
#    And I see value: "External" in dropdown list with name: "DOCUMENT_SUBTYPE"
#    And I clear step specific jiras
#    And I click icon button with hint: "Delete Attachment"
#    And I see success containing message: "Workflow action completed."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  @DNBPLATMIG-2878
  Scenario: [DNBPLATMIG-2367][DNBPLATMIG-2011][DNBPLATMIG-2878] Risk Score Analysis
    When I log into application by login: "testuser_casereadonly" and password: "Password1"
    Then I select menu option: "Back Office->Subjects->Customers" to call screen
    And I click button with label: "Clear"
    And I enter value: "%A%" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click element with label: "CDD Risk"
    And I click on link with text: "Risk Score Analysis"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-2878
#  @DNBPLATMIG-3305
#  Scenario: [AC S3] Performed By column on score related pages
#    When I log into application by login: "admin" and password: "password"
#    Then I select menu option: "Back Office->Subjects->Customers" to call screen
#    And I click button with label: "Clear"
#    And I enter value: "%a%" to text field: "CUSTOMER_NAME"
#    And I click button with label: "Search"
#    And I store value in field: "CUSTOMER_SOURCE_REF_ID" in row: "1" in section name: "Matching Customers"
#    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Matching Customers"
#    And I click on tab with label: "CDD Risk"
#    And I store value in field: "PERFORMED_BY"
#    And I see value: "[PERFORMED_BY]" in column: "cell_CDD_PerformedBy" in row: "1" in section name: "Customer CDD Risk History"
#    And I see value: "[PERFORMED_BY]" in column: "cell_CDD_PerformedBy_1" in row: "1" in section name: "Customer CDD Risk History"
#    And I click on tab with label: "Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
#    And I see value: "[PERFORMED_BY]" in column: "cell_CDD_PerformedBy" in row: "1" in section name: "CDD Score History"
#    Then I select menu option: "Back Office->Search Customer Score" to call screen
#    And I enter value: "[CUSTOMER_SOURCE_REF_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field " CUSTOMER_SOURCE_REF_ID" in section name: "Result"
#    And I see value: "[PERFORMED_BY]" in column: "cell_DNB_CDD_PerformedBy_OnSearchCustScore" in row: "1" in section name: "CDD Score History"
#    And I logout from application
#    Then I am on login page
