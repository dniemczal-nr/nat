#mvn clean verify -Dcucumber.filter.tags="@PRO_250_AML_Alert_Triggered_Daily_When_All_Conditions_Met_Negative_Case" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_250_AML_Alert_Triggered_Daily_When_All_Conditions_Met_Negative_Case
@BHFSGEP-6791
@BHFSGEP-6792
@BHFSGEP-6793
@BHFSGEP-6794
@screenshot

Feature: Project Specific - 250 - AML Alert triggered daily when All conditions are not met or either three conditions are met- Negative Case -1

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML Alert triggered daily when All conditions are not met or either three conditions are met- Negative Case -1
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
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                   | alert           |
      | admin | BAE_CUST_6790_QA_004 | A20230202530938 |
      | admin | BAE_CUST_6790_QA_005 | A20230202530943 |
      | admin | BAE_CUST_3735_QA_002 | A20230202530948 |
      | admin | BAE_CUST_3735_QA_004 | A20230202530973 |