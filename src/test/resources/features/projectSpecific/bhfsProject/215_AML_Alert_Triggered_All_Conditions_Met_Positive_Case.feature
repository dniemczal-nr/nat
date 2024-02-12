#mvn clean verify -Dcucumber.filter.tags="@PRO_215_AML_Alert_Triggered_All_Conditions_Met_Positive_Case"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_215_AML_Alert_Triggered_All_Conditions_Met_Positive_Case
@BHFSGEP-6178
@screenshot

Feature: Project Specific - 215 - AML Alert triggered when All conditions are met-positive case.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML Alert triggered when All conditions are met-positive case.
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
    And I see text: "The same card has been used to pay this property 6 times within the last 60.0 days and the value of these transactions was 10500.0 and 70.0% or more of all transactions on this property were cancellations within 1 year." in: " DESCRIPTION"
    When I click on link with text: "<alert>"
    And I clear field with title: "Scenario Name"
    And I enter value: "DS11-Credit card booked same property" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS11-Credit card booked same property" in: " REASON_NAME"
    And I see text: "The same card has been used to pay this property 6 times within the last 60.0 days and the value of these transactions was 10500.0 and 70.0% or more of all transactions on this property were cancellations within 1 year." in: " REASON_DESCRIPTION"

    Examples:
      | user  | id                      | alert           |
      | admin | CUS_DT_3731_tc6178_01_P | A20221129405194 |
