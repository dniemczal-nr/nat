@all
@cdd_odd
@P2
@CDDCaseWorkflows
Feature: [CDD][P2] CDD ODD - CDD Case: Re open button should not appear twice

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-2617
  @DNBPLATMIG-2223
  Scenario: [DNBPLATMIG-2617][DNBPLATMIG-2223] Validation for closed CDD case
    When I select menu option: "Group Work->All Cases" to call screen
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I logout from application

  @DNBPLATMIG-2617
  Scenario: [DNBPLATMIG-2617] Linking a new case from alert
    When I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "Wolfgang Edmund Lillemork, AB Number: BA86764" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_1_tokenised_dropdown_DNB_LinkNewCase_select_tokenised_chosen"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I logout from application

  @DNBPLATMIG-2617
  Scenario: [DNBPLATMIG-2617] Validation for closed ODD case
    When I create new Case with narrativeCase: "test", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
    And I run test for following jira stories: "DNBPLATMIG-2155"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I clear step specific jiras
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I logout from application