#mvn clean verify -Dcucumber.filter.tags="@PRO_264_DS11_AML_Alert_Triggered_Daily_When_All_Conditions_Met_Positive_Case" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_264_DS11_AML_Alert_Triggered_Daily_When_All_Conditions_Met_Positive_Case
@BHFSGEP-6178
@BHFSGEP-6756
@screenshot

Feature: Project Specific - 264 - DS11/11c - AML Alert triggered when All conditions are met-positive case..

  Background:
    Given I open NetReveal Environment

  Scenario Outline: DS11/11c - AML Alert triggered when All conditions are met-positive case.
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
    And I enter value: "DS11-Credit card booked same property" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS11-Credit card booked same property" in: " REASON_NAME"

    Examples:
      | user  | id                   | alert           |
      | admin | BAE_CUST_6178_QA_002 | A20230130519663 |
      | admin | BAE_CUST_6756_QA_001 | A20230201528816 |
