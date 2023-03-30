@all
@common
@P1
@WLM_SanctionsAndPepTypeSubtypeFilterMyAlerts
Feature: [WLM][P1] Screen - Sanctions & PEP type/subtype filter is not working in My active alerts screen

  Background:
    Given I open environment

  @DNBPLATMIG-4434
  Scenario Outline: [AC S12] Sanctions & PEP type/subtype filter is not working in My active alerts screen
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I select value: "<mainValue>" from dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "My Alerts"
    When I select 2 values: "<mainValue>" and "AML - Suspicious Activity" from multi-choice dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I sort and validate sorted values for column: "Type/Sub-Type" with field "DOMAIN_NAME" in section: "My Alerts"
    When I enter value: "<mainValue>" to filter field: "Type/Sub-Type"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "My Alerts"
    And I logout from application

    Examples:
      | user  | password | mainValue             | dropdownName |
      | admin | password | WLM - Sanctions & PEP | DOMAIN_ID    |