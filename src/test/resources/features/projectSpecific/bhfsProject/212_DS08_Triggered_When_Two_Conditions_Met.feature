#mvn clean verify -Dcucumber.filter.tags="@PRO_212_DS08_Triggered_When_Two_Conditions_Met" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_212_DS08_Triggered_When_Two_Conditions_Met
@BHFSGEP-6094
@BHFSGEP-6095
@BHFSGEP-6096
@screenshot

Feature: Project Specific - 212 - DS08 - triggered when two conditions are met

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
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                              | alert           |
      | admin | Customer_QAR5_6094_03_PROPERTY3 | A20221109388827 |
      | admin | Customer_QAR5_6094_04_PROPERTY4 | A20221109388825 |
      | admin | Customer_QAR5_6094_05_PROPERTY5 | A20221109388823 |
      | admin | Customer_QAR5_6094_06_PROPERTY6 | A20221109388821 |
      | admin | Customer_QAR5_6095_01_PROPERTY1 | A20221109390837 |
      | admin | Customer_QAR5_6095_02_PROPERTY2 | A20221109390835 |
      | admin | Customer_QAR5_6095_03_PROPERTY3 | A20221109390833 |
      | admin | Customer_QAR5_6095_04_PROPERTY4 | A20221109390831 |
      | admin | Customer_QAR5_6096_03_PROPERTY3 | A20221109390843 |
      | admin | Customer_QAR5_6096_04_PROPERTY4 | A20221109390842 |
