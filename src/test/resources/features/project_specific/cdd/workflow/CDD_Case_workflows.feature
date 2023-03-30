@all
@common
@P2
@CDDCaseWorkflows
Feature: [CDD][P2] CDD Case Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-2617
  @DNBPLATMIG-2223
  Scenario: CDD Case: Re open button should not appear twice for Closed CDD case
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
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
    Then I am on login page

  @DNBPLATMIG-2617
  Scenario: CDD Case: Re open button should not appear twice for Closed CDD case (Link to New Case from Alert)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I enter value: "BA86764" to text field: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2617
  Scenario: ODD Case: Re open button should not appear twice for Closed ODD case
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
    When I run test for following jira stories: "DNBPLATMIG-2155"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I clear step specific jiras
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3057
  Scenario: [AC S1] Check Case UI when open case from CDD Alert by click on Case name on Alert Management tab
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I click icon button with hint: "[Alt+B] Back"
    And I click on tab with label: "Alert Management"
    And I click element by text: "[CASE_NAME]"
    And I select first value from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3057
  Scenario: [AC S1] Check Case UI when open case from ODD Alert by click on Case name on Alert Management tab
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I click icon button with hint: "[Alt+B] Back"
    And I click on tab with label: "Alert Management"
    And I click element by text: "[CASE_NAME]"
    And I select first value from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I logout from application
    Then I am on login page
