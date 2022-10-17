#mvn clean verify -Dcucumber.filter.tags="@PRO_193_Partner_Risk_Rating_Manual_Override" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_193_Partner_Risk_Rating_Manual_Override
@BHFSGEP-5791
@screenshot

Feature: Project Specific - 193 - Partner risk rating manual override (CDD Manual Risk Adjustment) - range (-2410;200)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner risk rating manual override (CDD Manual Risk Adjustment) - range (-2410;200)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I am searching for all customers with type "<customerType>" and category "<customer category>"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "CDD Risk"
    Then I do not see link with text: "Adjust Risk"
    And I do not see button with label: "Adjust Risk"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Score Contributions"
    And I do not see link with text: "Adjust Risk"
    When I click on link with text: "CDD Score History"
    Then I do not see link with text: "Adjust Risk"

    Examples:
      | user         | customerType | customer category | id  |
      | cdd-test2-l3 | Personal     |                   | %0% |
