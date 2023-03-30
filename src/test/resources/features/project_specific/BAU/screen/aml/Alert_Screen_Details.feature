@all
@common
@P2
@AlertScreenDetailsBAU
Feature: [BAU][P2] Alert Screen Details

  Background:
    Given I open environment

#  @DNBES-43
#  Scenario: Alert Screen - Counterparty bank country visible in Contributing Transactions overview «+/- Columns» and in the «Transactions» tab in Subject view
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I click on tab with label: "AML Alerts"
#    And I enter value: "AML - Suspicious Activity" to filter field: "Type/Sub-Type"
#    And I enter value: "Triage" to filter field: "Status"
#    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Open AML Alerts"
#    And I click element with label: "Contributing Transactions"
##    And I see following columns in section
##      | COLUMN NAME               | SECTION NAME              |
##      | Counterparty Country      | Contributing Transactions |
##      | Counterparty Bank Country | Contributing Transactions |
#    And I see icon button with hint: "Export to CSV"
#    And I logout from application

  @DNBES-65
  Scenario: Alert Screen - The Audit Log must have its own tab next to Alert Management
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
#    And I click element with label: "AML Alerts"
#    And I enter value: "AML - Suspicious Activity" to filter field: "Type/Sub-Type"
#    And I enter value: "New" to filter field: "Status"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "AML Alerts"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I see following values in table in section with following name
      | VALUE            | FIELD NAME           | ROW NUMBER | SECTION NAME |
      | Create Alert     | cell_EIM_AuditAction | 1          | Audit Log    |
      | Money Laundering | cell_EIM_AuditReason | 1          | Audit Log    |
    And I logout from application

  @DNBES-273
  Scenario: Alert Screen - Add an auto search on audit log page on alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "%RUDD%"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I see at least: "1" rows in section name: "Audit Log"
    And I logout from application

