#mvn clean verify -Dcucumber.filter.tags="@PRO_268_DS12_Not_Triggered_If_Turned_Off_For_All_Views" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_268_DS12_Not_Triggered_If_Turned_Off_For_All_Views
@BHFSGEP-7017
@screenshot

Feature: Project Specific - 268 - DS12 is not triggered if turned off for all views

  Background:
    Given I open NetReveal Environment

  Scenario Outline: DS12 is not triggered if turned off for all views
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
    And I enter value: "DS12" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                   | alert           |
      | admin | BAE_CUST_6872_QA_001 | A20230221573423 |