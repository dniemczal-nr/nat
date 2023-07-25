#mvn clean verify -Dcucumber.filter.tags="@PRO_224_DS12_High_Daily_Amount_Expected" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_224_DS12_High_Daily_Amount_Expected
@BHFSGEP-6353
@BHFSGEP-6354
@screenshot

Feature: Project Specific - 224 - AML Alert triggered when daily transaction amount is equal to 25% of the average daily transaction amounts from last 90 days on the property

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML Alert triggered when daily transaction amount is equal to 25% of the average daily transaction amounts from last 90 days on the property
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
    And I enter value: "DS12-High Daily Amount Expected" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS12-High Daily Amount Expected" in: " REASON_NAME"
    And I see text: "The total daily amount of transactions received by the property is greater than or equal to 25.0% more than the daily average amount of transactions received by the property." in: " REASON_DESCRIPTION"

    Examples:
      | user  | id                      | alert           |
      | admin | CUS_DT_3725_T1_QA1_prop | A20221207423381 |
