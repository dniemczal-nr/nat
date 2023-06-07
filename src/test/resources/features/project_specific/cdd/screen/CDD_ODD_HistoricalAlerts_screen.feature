@all
@screen
@P1
@CDD_ODD_HistoricalAlerts
Feature: [CDD][P1][DNBPLATMIG-1858][DNBPLATMIG-3280][DNBPLATMIG-3327] Test Cases for Audit Log screen

  Background:
    Given I open environment

  @DNBPLATMIG-1858
  @DNBPLATMIG-3280
  @DNBPLATMIG-3327
  Scenario: [AC S1][AC S3] CDD/ODD Historical Alerts - CDD/ODD alerts to have read-only access
    When I log into application by login: "cdd_dnb" and password: "Password1"
    And I select menu option: "Group Work->CDD/ODD Historical Alerts" to call screen
    And I see page with title: "CDD/ODD Historical Alerts"
    And I enter value: "CDD201905142833915" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see page with title: "Historical Alert"
    And I see section with name: "Historical Alert Details"
    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER"
    And I see section with name: "Retail Customer Summary (No Registration Record)"
    And I see section with name: "Score Contributions"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Customer CDD Risk History"
    And I click button with label: "Audit Log"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->CDD/ODD Historical Alerts" to call screen
    And I see page with title: "CDD/ODD Historical Alerts"
    And I enter value: "CDD201905142833915" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see page with title: "Historical Alert"
    And I see section with name: "Historical Alert Details"
    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER"
    And I click button with label: "Audit Log"
    And I see page with title: "Audit Log"
    When I select value: "Assign to me" from dropdown list with name: "ACTION_CDD_HISTORICAL"
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Audit Log"
    Then I see value: "Assign to me" in field: "cell_DNB_EIM_65_AuditAction_1" in row: "1" in section name: "Audit Log"
    And I click button with label: "Clear"
    When I select value: "Link To New Case" from dropdown list with name: "ACTION_CDD_HISTORICAL"
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Audit Log"
    Then I see value: "Link To New Case" in field: "cell_DNB_EIM_65_AuditAction_1" in row: "1" in section name: "Audit Log"
    When I run test for following jira stories: "DNBPLATMIG-3280"
    Then I click icon button with hint: "Export to CSV"
    And I logout from application