#mvn clean verify -Dcucumber.filter.tags="@PRO_222_DS10_Transaction_On_Dormant_Partner_Property" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_222_DS10_Transaction_On_Dormant_Partner_Property
@BHFSGEP-5980
@screenshot

Feature: Project Specific - 222 - DS10 Transaction on Dormant Partner’s Property

  Background:
    Given I open NetReveal Environment

  Scenario Outline: DS10 Transaction on Dormant Partner’s Property
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Alerts"
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "A%"
    Then I see text: "AML - Suspicious Activity" in: " DOMAIN_CODE"
    When I click on link with text: "<alert>"
    And I enter value: "DS10 Transaction on Dormant Property of Partner" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS10 Transaction on Dormant Property of Partner" in: " REASON_NAME"

    Examples:
      | user  | id                    | alert           |
      | admin | ACN-CUST-TM_V01-00001 | A20221207423385 |
