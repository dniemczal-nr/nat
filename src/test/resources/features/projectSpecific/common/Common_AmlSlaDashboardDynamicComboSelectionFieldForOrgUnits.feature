@all
@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardDynamicComboForOrgUnits

Feature: [DNBPLATMIG-6585][DASHBOARDS] Dynamic combo selection shall be available for organization unit in SLA dashboard

  Background:
    Given I open environment

  @DNBPLATMIG-6263
  Scenario: Dynamic combo selection test
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    And I select values: "Norway Asset Management|Norway LC|Norway Livsforsikring|Norway PB|Norway PM" from multi-choice list with name: "ORGUNIT_ID"
    And I select value: "AML - External" from multi-choice dropdown list with name: "DOMAIN_ID"
    And I select value: "AML - External Employee" from multi-choice dropdown list with name: "DOMAIN_ID"
    And I select value: "AML - Suspicious Activity" from multi-choice dropdown list with name: "DOMAIN_ID"
    Then I click button with label: "Search"
    When I click button with text: "View: Alerts List"
    And I open section with text: "Alert Attributes" if it is not opened
    And I select value: "AML - External" from multi-choice dropdown list with name: "WW_DOMAIN_ID"
    And I select value: "AML - External Employee" from multi-choice dropdown list with name: "WW_DOMAIN_ID"
    And I select value: "AML - Suspicious Activity" from multi-choice dropdown list with name: "WW_DOMAIN_ID"
    And I select value: "Norway Asset Management" from multi-choice dropdown list with name: "SLA_ORGUNIT_ID"
    And I select value: "Norway LC" from multi-choice dropdown list with name: "SLA_ORGUNIT_ID"
    And I select value: "Norway Livsforsikring" from multi-choice dropdown list with name: "SLA_ORGUNIT_ID"
    And I select value: "Norway PB" from multi-choice dropdown list with name: "SLA_ORGUNIT_ID"
    And I select value: "Norway PM" from multi-choice dropdown list with name: "SLA_ORGUNIT_ID"
    Then I click button with label: "Search"