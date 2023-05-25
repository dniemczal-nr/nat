@all
@common
@cdd_odd
@P1
@AltinnPermissionCDD_ODD
Feature: [CDD][P1] Altinn Permissions CDD and ODD

  Background:
    Given I open environment

  @DNBPLATMIG-2400
  @DNBPLATMIG-2228
  @DNBPLATMIG-2150
  Scenario: [DNBPLATMIG-2400][DNBPLATMIG-2228][DNBPLATMIG-2150] Norwegian groups: CDD Case Write Access (Altinn)
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "CDD" to filter field: "Alert Identifier"
    And I enter value: "Norway" to filter field: "Organization Unit"
    And I enter value: "a" to filter field: "Main Customer"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I logout from application
    When I log into application by login: "test_nor_cddcase" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I enter value: "[CASE_NAME]" to text field: "NAME"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I enter value: "admin lastname" to filter field: "Assigned To"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_NOTASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
#    And I create Altinn Report with caseReasons: "Annet"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  @DNBPLATMIG-2228
  @DNBPLATMIG-2150
  Scenario: [DNBPLATMIG-2400][DNBPLATMIG-2228][DNBPLATMIG-2150] Norwegian groups: ODD Case Write Access
    When I log into application by login: "test_nor_oddcase" and password: "Password1"
    And I create new Case with narrativeCase: "Test", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
#  I do not see button with label: "Report to Regulator"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I create Altinn Report with caseReasons: "Annet"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  @DNBPLATMIG-2228
  @DNBPLATMIG-2150
  Scenario: [DNBPLATMIG-2400][DNBPLATMIG-2228][DNBPLATMIG-2150] Non Norwegian groups: ODD Case Write Access (Report to Regulator)
    When I log into application by login: "test_non_nor_oddcase" and password: "Password1"
    And I create new Case with narrativeCase: "Test", type: "CDD - ODD", organizationUnit: "Germany PB"
#  I see button with label: "Report to Regulator"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NON_NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Report to Regulator"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NON_NORWEGIAN_REPORTED.ACTIONS"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-2865"
    And I see case status: "Under Investigation"
    And I clear step specific jiras
    And I click Key Action button with label: "Report to Regulator"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Reported and Closed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  @DNBPLATMIG-2228
  @DNBPLATMIG-2150
  Scenario: [DNBPLATMIG-2400][DNBPLATMIG-2228][DNBPLATMIG-2150] Non Norwegian groups: ODD Case Write Access
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "Singapore" to filter field: "Org. Unit"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I logout from application
    When I log into application by login: "test_non_nor_cddcase" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I go to Case with name: "[CASE_NAME]"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NOT_ASSIGNED_NON_NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Report to Regulator"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NON_NORWEGIAN_REPORTED.ACTIONS"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click Key Action button with label: "Report to Regulator"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see section with name: "Reported and Closed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2281
  @DNBPLATMIG-2150
  Scenario: [DNBPLATMIG-2281][DNBPLATMIG-2150] "Report to Regulator" should not be visible for non norwegian Org_untit
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "Norway" to filter field: "Organization Unit"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I logout from application
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I enter value: "[CASE_NAME]" to text field: "NAME"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_NOTASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2783
  @DNBPLATMIG-2944
  Scenario: [DNBPLATMIG-2783][DNBPLATMIG-2944] Post submission data on case the post submission tab
    When I log into application by login: "admin" and password: "password"
    And I create case with type: "AML - Suspicious Activity" and Submit to Altinn
    Then I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Altinn Accepted" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Post Submission Data"
    And I see any element with id: "DNB_ALT_FullList_PostSubmissionDatarow0"
    Then I logout from application

