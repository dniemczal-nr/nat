#mvn clean verify -Dcucumber.filter.tags="@PRO_281_DS02_AML_Alert_Triggered_Daily_When_All_Conditions_Met_Negative_Case" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_281_DS02_AML_Alert_Triggered_Daily_When_All_Conditions_Met_Negative_Case
@BHFSGEP-7180
@BHFSGEP-7181
@BHFSGEP-7182
@screenshot

Feature: Project Specific - 281 - AML Alert with DS 02 does not triggered daily when All conditions are not met or either of two conditions are met- Negative Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML Alert with DS 02 does not triggered daily when All conditions are not met or either of two conditions are met- Negative Case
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
    And I enter value: "DS02-Large deposits into a new account" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                     | alert           |
      | admin | BAE_QA_CUST_6969_00052 | A20230308609691 |
      | admin | BAE_QA_CUST_6969_00054 | A20230308609693 |
      | admin | BAE_QA_CUST_6969_00084 | A20230308609687 |