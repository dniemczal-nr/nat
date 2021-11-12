@all
@common
@P2
@AlertWorkflowsBAU
Feature: [BAU][P2] Alert Workflow

  Background:
    Given I open environment

  @DNBES-17
  Scenario: Alert Workflow - The text field and reason drop down must not be mandatory in following key actions:
  reassagning an alert, Request for information, Reopening an alert, Linking to an existing case

    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom "
    And I store value in field: "CASE_NAME"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom ", score: "99"
    And I reassign alert with username: "test 1"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click Key Action button with label: "Information Received"
    And I select value: "Further Information Received from BU" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Triage"
    And I click Key Action button with label: "Close"
    And I select first value from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Closed"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page

  @DNBES-17
  Scenario: Alert Workflow - Home Page - The text field and reason drop down must not be mandatory in following mass
  actions: reassagning an alert, Linking to an existing case

    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom "
    And I store value in field: "CASE_NAME"
    And I go to Home Page
    And I click on tab with label: "AML Alerts"
    And I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "AML Alerts"
    And I click on select check box in row: "1" in section name: "AML Alerts"
    And I click on link with text: "Assign"
    And I enter value: "admin lastname" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear filters on interactive section
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "admin lastname" in row: "1" in column with text: "Assigned To" in section name: "AML Alerts"
    And I click on select check box in row: "1" in section name: "AML Alerts"
    And I click icon button with hint: "Link alert(s) to an existing case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page


  @DNBES-17
  Scenario: Alert Workflow - Searching Alerts screen - The text field and reason drop down must not be mandatory in
  following key actions: reassagning an alert, Linking to an existing case

    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom "
    And I store value in field: "CASE_NAME"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom ", score: "99"
    And I store value in field: "ALERT_IDENTIFIER"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on link with text: "Assign"
    And I enter value: "admin lastname" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I see value: "admin lastname" in row: "1" in column with text: "Assigned To" in section name: "Matching Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click icon button with hint: "Link alert(s) to an existing case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page

  @DNBES-17
  Scenario: Alert Workflow - Open AML Alerts section - The text field and reason drop down must not be mandatory in
  following key actions: reassagning an alert, Linking to an existing case

    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom "
    And I store value in field: "CASE_NAME"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom ", score: "99"
    And I store value in field: "ALERT_IDENTIFIER"
    And I link Alert to New Customer as Main Subject with customerName: "%RUDD%"
    And I click on select check box in row: "1" in section name: "Open AML Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "test 1" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see value: "test 1" in row: "1" in column with text: "Assigned To" in section name: "Open AML Alerts"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click icon button with hint: "Link alert(s) to an existing case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
@DNBES-57
Scenario: Alert Workflow - AML Migration 7.7 Phase2: When an alert is "assigned to me" this action should disappear, and "assign" function should be edited to "reassign". This is should only be the workflow for Alerts NOT for cases.
Then I am on login page
When I log into application by login: "admin" and password: "password"
And I click on tab with label: "AML Alerts"
And I click radio button with label: "Unassigned"
And I click button with label: "Search"
And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "AML Alerts"
And I see alert status: "New"
Then I see workflow actions specified by configuration parameter: "WORKFLOW.AML.ALERT.STATUS.NEW_NOT_ASSIGNED.ACTIONS"
And I click Key Action button with label: "Assign To Me"
And I see alert status: "Triage"
Then I see workflow actions specified by configuration parameter: "WORKFLOW.AML.ALERT.STATUS.TRIAGE_ASSIGNED.ACTIONS"
And I click Key Action button with label: "Reassign"
And I click button with label: "Save"
And I enter value: "test 1" to text field: "USER_NAME"
And I click button with label: "Search"
And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
And I see alert status: "Triage"
Then I see workflow actions specified by configuration parameter: "WORKFLOW.AML.ALERT.STATUS.TRIAGE_NOT_ASSIGNED.ACTIONS"
Then I am on login page

@DNBES-305
Scenario: Alert Workflow -New reason code for closing of Transaction Monitoering Alerts
Then I am on login page
And I log into application by login: "admin" and password: "password"
And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom ", score: "99"
And I click Key Action button with label: "Reassign"
And I select value: "Suspicious activity unrelated to scenario triggers." from dropdown list with name: "REASON_CODE"
And I click button with label: "Save"
And I enter value: "test 1" to text field: "USER_NAME"
And I click button with label: "Search"
And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
And I click Key Action button with label: "Close"
And I see following values in dropdown field
| VALUE                                                          | DROPDOWN FIELD NAME |
| Activity that warrants close follow-up.                        | REASON_CODE         |
| Awaiting further activity.                                     | REASON_CODE         |
| Customer behavior appears normal.                              | REASON_CODE         |
| Customer behavior appears normal.                              | REASON_CODE         |
| Previously MT-reported. Awaiting submitting additional report. | REASON_CODE         |
| Sent BU - unrelated to scenario triggers.                      | REASON_CODE         |
| Suspicious activity. Sent to AMLU for further investigation.   | REASON_CODE         |
And I select value: "Awaiting further activity." from dropdown list with name: "REASON_CODE"
And I enter value: "test" to text field: "COMMENT"
And I click button with label: "Save"
And I see alert status: "Closed"
And I logout from application

