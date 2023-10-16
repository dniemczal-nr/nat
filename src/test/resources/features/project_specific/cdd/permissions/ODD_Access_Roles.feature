@all
@cdd_odd
@P1
@ODDAccessRoles
Feature: [BASE][P1] ODD Access Roles

  Background:
    Given I open environment

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario:  [DNBPLATMIG-2368][DNBPLATMIG-2011]ODD Case Write Access
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
#    Then I see menu option: "My Work->Home"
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

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2368][DNBPLATMIG-2011] Permissions to Investigator Home Page: Case List
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I see section with name: "Case List"
    And I logout from application

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario:  [DNBPLATMIG-2368][DNBPLATMIG-2011] Search Cases ODD write access
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I logout from application

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario:  [DNBPLATMIG-2368][DNBPLATMIG-2011] Key Actions for ODD Cases
    When I log into application by login: "user_case_all_dom" and password: "Password1"
    And I create new Case from Home Page by toolbar button with caseNarrative: "Test", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario: Unlock entities for the next scenario
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2368][DNBPLATMIG-2011] Functions
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I enter value: "C*" to text field: "NAME"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I hove over element with title: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon"
    And I click icon button with hint: "Add Note"
    And I click button with label: "Cancel" in popup section
    And I click icon button with hint: "Export to CSV"
    And I logout from application

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  @DNBPLATMIG-1012
  Scenario: [DNBPLATMIG-2368][DNBPLATMIG-2011][DNBPLATMIG-1012] Assign ODD Write Access
    And I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "CDD - ODD", organizationUnit: "Norway LC"
    And I create new Case with narrativeCase: "test", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
    And I create new Case with narrativeCase: "test", type: "CDD - ODD", organizationUnit: "Norway PB"
    And I logout from application
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click icon button with hint: "Assign"
    And I enter value: "ODD Case_Alert" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AssignUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I see value: "ODD Case_Alert" in field: " ASSIGNED_TO" in row: "1" in section name: "Matching Cases"
    And I logout from application

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2368][DNBPLATMIG-2011] Create Case
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "CDD - Customer Acceptance", organizationUnit: "Bank"
    And I run test for following jira stories: "DNBPLATMIG-3000"
    Then I see value: "CDD - Customer Acceptance" in text field: "pairRight fieldspan_AML__TypeSubType_RO_v32 "
    When I clear step specific jiras
    Then I see success containing message: "Workflow action completed"
    When I click element by id: "EIM_buttonSection_1EIM_Toolbar_Item_1684_button20_spanicon"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed"
    When I click icon button with hint: "Create New Case"
    Then I see page with title: "Create Case"
    And I click button with label: "Cancel"
    # Step necessary to the next scenario
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2368][DNBPLATMIG-2011] Send email, notification, add note
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I enter value: "C*" to text field: "NAME"
    And I select current date to
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click icon button with hint: "Add Note"
    And I click element by id: "EIM__CasesList_AddNotesEIM__CasesList_AddNotes_Cancel2_spanicon"
    And I click icon button with hint: "Send notification"
    And I enter value: "ODD Case_Alert" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_SelectEIMUserResults_userName_1" in section name: "Matching Users"
    And I enter value: "test" to text field: "NOTIFICATION"
    And I click button with label: "Send"
    Then I see success containing message: "Workflow action completed"
    When I click icon button with hint: "Send Email"
    And I enter value: "test@baesystems.com" to text field: "USER_EMAIL"
    And I enter value: "test" to text field: "MESSAGE_BODY"
    And I click button with label: "Cancel"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
#    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
#    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
#    And I click radio button with label: "External"
#    And I click button with label: "Save"
#    And I see success containing message: "Workflow action completed."
#    And I click icon button with hint: "Delete Attachment"
#    And I see success containing message: "Workflow action completed."
    And I logout from application

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2368][DNBPLATMIG-2011] Risk Score Analysis
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "%0%" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field " CUSTOMER_SOURCE_REF_ID" in section name: "Result"
    Then I click button with label: "Risk Score Analysis"
    And I logout from application
