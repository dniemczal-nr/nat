#mvn clean verify -Dcucumber.filter.tags="@PRO_287_DS15_Alert_Triggered_On_Same_Day_Transaction_File_Processed" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_287_DS15_Alert_Triggered_On_Same_Day_Transaction_File_Processed
@BHFSGEP-7403
@screenshot

Feature: Project Specific - 287 - DS15 Alert triggered on the same day transaction file was processed

  Background:
    Given I open NetReveal Environment

  Scenario Outline: DS15 Alert triggered on the same day transaction file was processed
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
    And I enter value: "DS15-Credit card refund ratio - non High Risk country" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS15-Credit card refund ratio - non High Risk country" in: " REASON_NAME"

    Examples:
      | user  | id                   | alert           |
      | admin | BAE_CUST_7403_QA_004 | A20230405726093 |