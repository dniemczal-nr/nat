@all
@cdd_odd
@P1
@ODDAccessRoles

Feature: [BASE][P1] CDD ODD - Access Roles ODD

  Background:
    Given I open environment

  @DNBPLATMIG-2368
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2368][DNBPLATMIG-2011] Permissions to Investigator Home Page: Case List
    When I log into application by login: "testueseroddwriteaccess" and password: "Password1"
    Then I see section with name: "Case List"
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
  Scenario: [DNBPLATMIG-2368][DNBPLATMIG-2011] Unlocking entities
    When I log into application by login: "admin" and password: "password"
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
    # Add Note
    And I click icon button with hint: "Add Note"
    And I click element by id: "EIM__CasesList_AddNotesEIM__CasesList_AddNotes_Cancel2_spanicon"
    # Send Notification
    And I click icon button with hint: "Send notification"
    And I enter value: "ODD Case_Alert" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_SelectEIMUserResults_userName_1" in section name: "Matching Users"
    And I enter value: "test" to text field: "NOTIFICATION"
    And I click button with label: "Send"
    Then I see success containing message: "Workflow action completed"
    # Send Email
    When I click icon button with hint: "Send Email"
    And I enter value: "test@baesystems.com" to text field: "USER_EMAIL"
    And I enter value: "test" to text field: "MESSAGE_BODY"
    And I click button with label: "Cancel"
    # Export to CSV
    And I click icon button with hint: "Export to CSV"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    # TODO Attach file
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
