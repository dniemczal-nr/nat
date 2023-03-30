@all
@common
@P1
@WLM_SanctionsAndPepTypeSubtypeFilterAllAlerts
Feature: [WLM][P1] Screen - Sanctions & PEP type/subtype filter is not working in All alerts screen

  Background:
    Given I open environment

  @DNBPLATMIG-4435
  Scenario Outline: [AC S12] Sanctions & PEP type/subtype filter is not working in All alerts screen
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<mainValue>" from dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "Matching Alerts"
    When I select 2 values: "<mainValue>" and "AML - Suspicious Activity" from multi-choice dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I sort and validate sorted values for column: "Type/Sub-Type" with field "DOMAIN_NAME" in section: "Matching Alerts"
    When I enter value: "<mainValue>" to filter field: "Type/Sub-Type"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "Matching Alerts"
    And I logout from application

    Examples:
      | user  | password | mainValue             | dropdownName |
      | admin | password | WLM - Sanctions & PEP | DOMAIN_ID    |