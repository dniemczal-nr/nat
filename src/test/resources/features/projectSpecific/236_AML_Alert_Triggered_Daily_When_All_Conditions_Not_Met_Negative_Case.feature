#mvn clean verify -Dcucumber.filter.tags="@PRO_236_AML_Alert_Triggered_Daily_When_All_Conditions_Not_Met_Negative_Case" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_236_AML_Alert_Triggered_Daily_When_All_Conditions_Not_Met_Negative_Case
@BHFSGEP-6558
@screenshot

Feature: Project Specific - 236 - AML Alert triggered daily when All conditions are not met or either two conditions are met- Negative Case -1

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML Alert triggered daily when All conditions are not met or either two conditions are met- Negative Case -1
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
    And I enter value: "DS13-Refund Amount vs Cancellation Rate" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                   | alert           |
      | admin | BAE_CUST_6557_QA_004 | A20230111494269 |
      | admin | BAE_CUST_6557_QA_003 | A20230111494254 |

