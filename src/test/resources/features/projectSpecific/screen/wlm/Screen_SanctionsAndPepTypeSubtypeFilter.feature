@all
@screen
@P1
@WLM_SanctionsAndPepTypeSubtypeFilter

Feature: [WLM][P1] Screen WLM - Sanctions & PEP type/subtype filter is not working

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4434
  Scenario Outline: [AC S12][DNBPLATMIG-4434] My active alerts screen
    When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I maximise section: "Search My Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I select value: "<mainValue>" from dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "My Alerts"
    When I click button with label: "Clear"
    And I select current date to
    And I select 2 values: "<mainValue>" and "AML - Suspicious Activity" from multi-choice dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I sort and validate sorted values for column: "Type/Sub-Type" with field "DOMAIN_NAME" in section: "My Alerts"
    When I enter value: "<mainValue>" to filter field: "Type/Sub-Type"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "My Alerts"
    And I logout from application

    Examples:
      | mainValue             | dropdownName |
      | WLM - Sanctions & PEP | DOMAIN_ID    |

  @DNBPLATMIG-4435
  Scenario Outline: [AC S12][DNBPLATMIG-4435] All alerts screen
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I click button with label: "Clear"
    And I select current date to
    And I select value: "<mainValue>" from dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "Matching Alerts"
    When I click button with label: "Clear"
    And I select current date to
    And I select 2 values: "<mainValue>" and "AML - Suspicious Activity" from multi-choice dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I sort and validate sorted values for column: "Type/Sub-Type" with field "DOMAIN_NAME" in section: "Matching Alerts"
    When I enter value: "<mainValue>" to filter field: "Type/Sub-Type"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "Matching Alerts"
    And I logout from application

    Examples:
      | mainValue             | dropdownName |
      | WLM - Sanctions & PEP | DOMAIN_ID    |