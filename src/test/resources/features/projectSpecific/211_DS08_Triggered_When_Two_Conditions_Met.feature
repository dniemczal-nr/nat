#mvn clean verify -Dcucumber.filter.tags="@PRO_211_DS08_Triggered_When_Two_Conditions_Met" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_211_DS08_Triggered_When_Two_Conditions_Met
@BHFSGEP-6094
@BHFSGEP-6095
@screenshot

Feature: Project Specific - 211 - DS08 - triggered when two conditions are met

  Background:
    Given I open NetReveal Environment

  Scenario Outline: DS08 - triggered when two conditions are met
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
    And I enter value: "DS08-Refund Ratio" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS08-Refund Ratio" in: " REASON_NAME"

    Examples:
      | user  | id                         | alert           |
      | admin | Customer_QAR5_6094_01_MAIN | A20221109388830 |
      | admin | Customer_QAR5_6094_02_MAIN | A20221109388829 |
      | admin | Customer_QAR5_6094_03_MAIN | A20221109388828 |
      | admin | Customer_QAR5_6094_04_MAIN | A20221109388826 |
      | admin | Customer_QAR5_6094_05_MAIN | A20221109388824 |
      | admin | Customer_QAR5_6094_06_MAIN | A20221109388822 |
      | admin | Customer_QAR5_6095_01_MAIN | A20221109390838 |
      | admin | Customer_QAR5_6095_02_MAIN | A20221109390836 |
      | admin | Customer_QAR5_6095_03_MAIN | A20221109390834 |
      | admin | Customer_QAR5_6095_04_MAIN | A20221109390832 |