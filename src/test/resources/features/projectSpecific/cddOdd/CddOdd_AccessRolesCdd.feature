@all
@cdd_odd
@P1
@CDDAccessRoles

Feature: [BASE][P1] CDD ODD - Access Roles CDD

  Background:
    Given I open environment

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] Permissions to Investigator Home Page: Case Lists
    When I log into application by login: "testuesercddwriteaccess" and password: "Password1"
    Then I see section with name: "Case List"
    And I logout from application

  @DNBPLATMIG-2402
  @DNBPLATMIG-2011
  Scenario: [DNBPLATMIG-2402][DNBPLATMIG-2011] Key Actions for CDD Cases
    When I log into application by login: "testuesercddwriteaccess" and password: "Password1"
    And I create new Case with narrativeCase: "test", type: "CDD - Customer Acceptance", organizationUnit: "Norway Eiendom"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I see Key Action button with label: "Close"
    And I see Key Action button with label: "Assign"
    And I see Key Action button with label: "Link to an Existing Minor Group"
    And I see Key Action button with label: "Link to a New Minor Group"
    And I see Key Action button with label: "Request For Information"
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
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AssignUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    When I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I select value: "Norway PB" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Update Case Details"
    Then I see success containing message: "Workflow action completed."
    And I assert that value: "Norway PB" is selected in dropdown list with name: "ORGANIZATION_UNIT"
    And I logout from application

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
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Under Investigation" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    # Send Notification
    And I click icon button with hint: "Send notification"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I select value: "Prg-NR_Norway_PB_ODD-DNB" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_SelectEIMUserResults_userName_1" in section name: "Matching Users"
    And I enter value: "test" to text field: "NOTIFICATION"
    And I click button with label: "Send"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Send Email
    When I click on select check box in row: "1" in section name: "Matching Cases"
    And I click icon button with hint: "Send Email"
    And I enter value: "test@symphony.ai" to text field: "USER_EMAIL"
    And I enter value: "test" to text field: "MESSAGE_BODY"
    And I click button with label: "Cancel"
     # TO DO - attach file
    #And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    #When I run test for following jira stories: "DNBPLATMIG-2650"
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
