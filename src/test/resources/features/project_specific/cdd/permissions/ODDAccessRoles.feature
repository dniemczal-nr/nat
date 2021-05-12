@ignore
@REVIEW_ME
@common
@P1
@ODDAccessRoles
Feature: [BASE][P1] ODD Access Roles

  Background:
    Given I open environment
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario:  ODD Case Write Access
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    #Then I see menu option: "My Work->Home"
    Then I see menu option: "My Work->My Alerts->My Active Alerts"
    Then I see menu option: "My Work->My Alerts->Create Alert"
    Then I see menu option: "My Work->My Cases->My Active Cases"
    Then I see menu option: "My Work->My Cases->Create AML Case"
    Then I see menu option: "My Work->My Tasks->Daily View"
    Then I see menu option: "My Work->My Tasks->Weekly View"
    Then I see menu option: "My Work->My Tasks->Overdue"
    Then I see menu option: "My Work->My Notifications->Inbox"
    Then I see menu option: "My Work->My Notifications->Sent Items"
    Then I see menu option: "My Work->My Notifications->Deleted Items"
    Then I see menu option: "Group Work->All Alerts"
    Then I see menu option: "Group Work->Alerting Subjects"
    Then I see menu option: "Group Work->All Cases"
    Then I see menu option: "Group Work->All Minor Groups"
    Then I see menu option: "Back Office-> Subjects->Customers"
    Then I see menu option: "Back Office-> Subjects->Associated Parties"
    Then I see menu option: "Back Office-> Subjects->Counterparties"
    Then I see menu option: "Back Office->Accounts"
    Then I see menu option: "Back Office->Transactions"
    Then I see menu option: "Back Office->Cards"
    Then I see menu option: "Back Office->Events"
    Then I see menu option: "Back Office->Search Customer Score"
    Then I see menu option: "Help->About"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario:  Permissions to Generic Home Page: ODD Alerts, ODD SAR Flagged
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I click on tab with label: "ODD Alerts"
    Then I click on tab with label: "ODD SAR Flagged"
    And I do not see tab with label: "CDD Alerts"
    And I do not see tab with label: "AML Alerts"
    And I do not see tab with label: "WLM Batch Alerts"
    And I do not see tab with label: "WLM Alerts CDD/ODD"
    And I do not see tab with label: "WLM Payments"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario:  Search Cases/Search Alerts
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select values: "CDD - ODD" from multi-choice list with name: "DOMAIN_ID"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-2368
  Scenario:  Key Actions for Alerts
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Link to Current Case"
    And I see warning containing message: "Current case not selected"
    And I click Key Action button with label: "Link to Existing Case"
    And I click button with label: "Cancel"
    And I click Key Action button with label: "Link to New Case"
    And I click button with label: "Cancel"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario:  Key Actions for Cases
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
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
    And I click Key Action button with label: "Request Info"
    And I click button with label: "Cancel"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario:  Functions
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I click button with label: "Add Note"
    And I click element by id: "EIM_CaseSummaryAddNotesEIM_PopupAddNoteCancelButton2_spanicon"
    And I click icon button with hint: "Export to CSV"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario:  Assign
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click icon button with hint: "Assign"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I select value: "Prg-NR_Norway_PB_ODD_Case-DNB" from dropdown list with name: "GROUP_ID"
    And I click on link in row: "1" in field "cell_EIM_AssignUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I see value: "Aml Investigator" in field: "ASSIGNED_TO " in row: "1" in section name: "Matching Cases"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario: Create Alerts
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    And I select menu option: "My Work->My Alerts->Create Alert" to call screen
    And I enter value: "Test" to text field: "ALERT_TEXT"
    And I click button with label: "Continue"
    And I enter value: "999" to text field: "ALERT_SCORE"
    And I click calendar icon button with hint: "Due Date Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Save"
    And I click element by id: "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_1686_button30_spanicon"
    And I enter value: "Test" to text field: "ALERT_TEXT"
    And I click button with label: "Continue"
    And I enter value: "999" to text field: "ALERT_SCORE"
    And I click calendar icon button with hint: "Due Date Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Save"
    And I hove over icon element with id: "EIM_buttonSection_1EIM_Toolbar_Item_1686_button30_dd_icon"
    And I click element by id: "EIM_buttonSection_1CDD_CreateAlert_CDDEIM_Toolbar_Item_1686_button30_spanicon"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario: Create Case
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I click element by id: "EIM_buttonSection_1EIM_Toolbar_Item_1684_button20_spanicon"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I hove over icon element with id: "EIM_buttonSection_1EIM_Toolbar_Item_1684_button20_dd_icon"
    And I click element by id: "EIM_buttonSection_1CDD_CreateCaseOneClickEIM_Toolbar_Item_1684_button30_spanicon"
    And I see success containing message: "Workflow action completed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario: Link to Case
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click icon button with hint: "Link selected alert(s) to the current case"
    And I enter value: "test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click icon button with hint: "Link alert(s) to an existing case"
    And I select first value from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click icon button with hint: "Link alert(s) to a new case"
    And I enter value: "test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "ATtest" to text field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Continue"
    And I enter value: "test" to text field: "CASE_DESCRIPTION"
    And I click calendar icon button with hint: "Due Date Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario: Send email, notification, add note
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click icon button with hint: "Add Note"
    And I click element by id: "EIM__CasesList_AddNotesEIM__CasesList_AddNotes_Cancel2_spanicon"
    And I click icon button with hint: "Send notification"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I select value: "Prg-NR_Norway_PB_ODD_Case-DNB" from dropdown list with name: "GROUP_ID"
    And I click on link in row: "1" in field "cell_EIM_AssignUserNameResults" in section name: "Matching Users"
    And I enter value: "test" to text field: "NOTIFICATION"
    And I click button with label: "Send"
    And I click icon button with hint: "Send Email"
    And I enter value: "test@baesystems.com" to text field: "USER_EMAIL"
    And I enter value: "test" to text field: "MESSAGE_BODY"
    And I click button with label: "Cancel"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I click icon button with hint: "Delete Attachment"
    And I see success containing message: "Workflow action completed."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2368
  Scenario: Risc Score Analysis
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I enter value: "Closed" to filter field: "Status"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Risk Score Analysis"
    And I logout from application
    Then I am on login page
