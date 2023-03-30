@all
@common
@P1
@WLM_SanctionsAndPepTypeSubtypeFilter
Feature: [WLM][P1] Screen - Sanctions & PEP type/subtype filter is not working in My active alerts screen

  Background:
    Given I open environment

  @DNBPLATMIG-4434
  Scenario Outline: [AC S12] Sanctions & PEP type/subtype filter is not working in My active alerts screen
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<mainValue>" from dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_CODE" have expected value: "<mainValue> in section name: "Matching Alerts"
    When I select following values in dropdown field
      | VALUE                    | DROPDOWN FIELD NAME |
      | <mainValue>              | <dropdownName>      |
      | AML - Suspcious Activity | <dropdownName>      |
    And I click on column header with label: "Type/Sub-Type" to sort
    Then I sort and validate sorted values for column: "DOMAIN_CODE" in section: "Matching Alerts"
    When I enter value: "<mainValue>" to filter field: "Type/Sub-Type"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_CODE" have expected value: "<mainValue> in section name: "Matching Alerts"
    And I logout from application

    Examples:
      | user  | password | mainValue             | dropdownName |
      | admin | password | WLM - Sanctions & PEP | DOMAIN_ID    |