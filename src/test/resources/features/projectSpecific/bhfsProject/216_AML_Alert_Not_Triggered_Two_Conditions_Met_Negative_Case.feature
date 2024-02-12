#mvn clean verify -Dcucumber.filter.tags="@PRO_216_AML_Alert_Not_Triggered_Two_Conditions_Met_Negative_Case"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_216_AML_Alert_Not_Triggered_Two_Conditions_Met_Negative_Case
@BHFSGEP-6180
@screenshot

Feature: Project Specific - 216 - AML alert Not triggered either two conditions are met - Negative Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML alert Not triggered either two conditions are met - Negative Case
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
    And I see text: "A partner or their properties have initiated refunds within 3 months that meet at least 2 of the following conditions: greater than 3.0 separate refunds, 50.0% of the total no. of transaction are refunds, total amount refunded is greater than or equal to 5000.0" in: " DESCRIPTION"
    When I click on link with text: "<alert>"
    And I clear field with title: "Scenario Name"
    And I enter value: "DS08-Refund Ratio" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS08-Refund Ratio" in: " REASON_NAME"
    And I see text: "A partner or their properties have initiated refunds within 3 months that meet at least 2 of the following conditions: greater than 3.0 separate refunds, 50.0% of the total no. of transaction are refunds, total amount refunded is greater than or equal to 5000.0" in: " REASON_DESCRIPTION"
    When I clear field with title: "Scenario Name"
    And I enter value: "DS11-Credit card booked same property" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                   | alert           |
      | admin | CUS_DT_3731_6180_A-R | A20221201409238 |
      | admin | CUS_DT_3731_6180_B   | A20221201409235 |