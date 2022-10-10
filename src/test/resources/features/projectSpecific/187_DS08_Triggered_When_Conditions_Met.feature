#mvn clean verify -Dcucumber.filter.tags="@PRO_187_DS08_Triggered_When_Conditions_Met" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_187_DS08_Triggered_When_Conditions_Met
@BHFSGEP-5650
@screenshot

Feature: Project Specific - 187 - DS08 triggered when 3 conditions are met

  Background:
    Given I open NetReveal Environment

  Scenario Outline: DS08 triggered when 3 conditions are met
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "Alerts"
    And I clear field Alert Identifier
    Then I see text: "AML - Suspicious Activity" in : " DOMAIN_CODE"
    When I clear field Alert Identifier
    And I clear and enter with alertid: "A20220915343905"
    And I click on link with text: "A20220915343905"
    And I enter value: "DS08-Refund Ratio" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS08-Refund Ratio" in : " REASON_NAME"

    Examples:
      | user  | id                       |
      | admin | ACN-CUST-TM_V5650-00002% |
