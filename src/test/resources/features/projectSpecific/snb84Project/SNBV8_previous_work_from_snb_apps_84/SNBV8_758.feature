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
    And I change search view to "Watch List Manager" on All Alerts Page
    And I open section with text: "Supplementary Attributes" if it is not opened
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
    And I change search view to "Watch List Manager" on All Alerts Page
    And I open section with text: "Supplementary Attributes" if it is not opened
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
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts Generic View:
      | field         | value           |
      | Date From     | 01/05/2025      |
      | Type/Sub-Type | Sanctions & PEP |
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    Then I see value: "Sanctions WLM" in field: " DOMAIN_CODE"
    When I enter value: "Operations WLM" to filter field: "Type/Sub-Type"
    Then I see value: "Operations WLM" in field: " DOMAIN_CODE"
    When I enter value: "SSU WLM" to filter field: "Type/Sub-Type"
    Then I see value: "SSU WLM" in field: " DOMAIN_CODE"
    When I enter value: "SAMA WLM" to filter field: "Type/Sub-Type"
    Then I see value: "SAMA WLM" in field: " DOMAIN_CODE"

    Examples:
      | users |
      | admin |