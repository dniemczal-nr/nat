#mvn clean verify -Dcucumber.filter.tags="@SNBV8_758" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_758

Feature: SNBV8-758 - Base Platform Configuration - Validating WLM Domain Structure

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Change WLM Domain Structure
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Domains"
    And I click on link with text: "CDD - Customer Acceptance"
    Then I see value: "CDD" in field: "DOMAIN_NAME"
    When I click on link with text: "AML"
    Then I see value: "AML" in field: "DOMAIN_NAME"
    When I click on link with text: "WLM"
    Then I see value: "WLM" in field: "DOMAIN_NAME"
    When I click on link with text: "Sanctions & PEP"
    Then I see value: "Sanctions & PEP" in field: "DOMAIN_NAME"
    When I click on link with text: "SSU"
    Then I see value: "SSU" in field: "DOMAIN_NAME"
    When I click on link with text: "SSU WLM"
    Then I see value: "SSU WLM" in field: "DOMAIN_NAME"
    When I click on link with text: "Sanctions"
    Then I see value: "Sanctions" in field: "DOMAIN_NAME"
    When I click on link with text: "Sanctions WLM"
    Then I see value: "Sanctions WLM" in field: "DOMAIN_NAME"
    When I click on link with text: "Operations WLM"
    Then I see value: "Operations WLM" in field: "DOMAIN_NAME"
    When I click on link with text: "SAMA"
    Then I see value: "SAMA" in field: "DOMAIN_NAME"
    When I click on link with text: "SAMA WLM"
    Then I see value: "SAMA WLM" in field: "DOMAIN_NAME"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    Then I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | WLM             | DOMAIN_ID           |
      | Sanctions & PEP | DOMAIN_ID           |
      | SSU             | DOMAIN_ID           |
      | SSU WLM         | DOMAIN_ID           |
      | Sanctions       | DOMAIN_ID           |
      | Sanctions WLM   | DOMAIN_ID           |
      | Operations WLM  | DOMAIN_ID           |
      | Sanctions & PEP | DOMAIN_ID           |
      | SAMA            | DOMAIN_ID           |
      | SAMA WLM        | DOMAIN_ID           |
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    Then I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | WLM             | DOMAIN_ID           |
      | Sanctions & PEP | DOMAIN_ID           |
      | SSU             | DOMAIN_ID           |
      | SSU WLM         | DOMAIN_ID           |
      | Sanctions       | DOMAIN_ID           |
      | Sanctions WLM   | DOMAIN_ID           |
      | Operations WLM  | DOMAIN_ID           |
      | Sanctions & PEP | DOMAIN_ID           |
      | SAMA            | DOMAIN_ID           |
      | SAMA WLM        | DOMAIN_ID           |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I enter value: "01/09/2022" to text field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I wait for end of the processing
    And I select value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "Sanctions WLM" in field: " DOMAIN_CODE"
    When I enter value: "Operations WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "Operations WLM" in field: " DOMAIN_CODE"
    When I enter value: "SSU WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "SSU WLM" in field: " DOMAIN_CODE"
    When I enter value: "SAMA WLM" to filter select field with title: "Type/Sub-Type"
    Then I see value: "SAMA WLM" in field: " DOMAIN_CODE"

    Examples:
      | users |
      | admin |
