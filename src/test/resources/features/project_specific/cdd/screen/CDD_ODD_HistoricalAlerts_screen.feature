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
  Scenario Outline: [AC S1][AC S3] CDD/ODD Historical Alerts - CDD/ODD alerts to have read-only access - read-only user
    When I log into application by login: "cdd_dnb" and password: "Password1"
    And I select menu option: "Group Work->CDD/ODD Historical Alerts" to call screen
    Then I see page with title: "CDD/ODD Historical Alerts"
    When I enter value: "<alertID>" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see page with title: "Historical Alert: <alertID>"
    And I see section with name: "Historical Alert Details"
    And I see value: "<alertID>" in field: "pairRight fieldspan_DNB_CDD_65_HistAlertsDet_AlertID"
    And I see section with name: "Retail Customer Summary (No Registration Record)"
    And I see section with name: "Score Contributions"
    When I click on tab with label: "Alerts"
    And I click on tab with label: "Customer CDD Risk History"
    And I click button with label: "Audit Log"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application

    Examples:
      | alertID            |
      | CDD201905142833915 |

  @DNBPLATMIG-1858
    @DNBPLATMIG-3280
    @DNBPLATMIG-3327
  Scenario Outline: [AC S1][AC S3] CDD/ODD Historical Alerts - CDD/ODD alerts to have read-only access - admin user
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->CDD/ODD Historical Alerts" to call screen
    And I see page with title: "CDD/ODD Historical Alerts"
    And I enter value: "<alertID>" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see page with title: "Historical Alert: <alertID>"
    And I see section with name: "Historical Alert Details"
    And I see value: "<alertID>" in field: "pairRight fieldspan_DNB_CDD_65_HistAlertsDet_AlertID"
    When I click button with label: "Audit Log"
    Then I see page with title: "Audit Log"
    When I select value: "Assign to me" from dropdown list with name: "ACTION_CDD_HISTORICAL"
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "Audit Log"
    And I see value: "Assign to me" in field: "cell_DNB_EIM_65_AuditAction_1" in row: "1" in section name: "Audit Log"
    When I click button with label: "Clear"
    And I select value: "Link To New Case" from dropdown list with name: "ACTION_CDD_HISTORICAL"
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "Audit Log"
    And I see value: "Link To New Case" in field: "cell_DNB_EIM_65_AuditAction_1" in row: "1" in section name: "Audit Log"
    When I run test for following jira stories: "DNBPLATMIG-3280"
    And I click icon button with hint: "Export to CSV"
    # TODO validating correcting exporting to CSV in test automation
    And I logout from application

    Examples:
      | alertID            |
      | CDD201905142833915 |