#mvn clean verify -Dcucumber.filter.tags="@PRO_179_Trigger_AMLalert_For_DS04" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_179_Trigger_AMLalert_For_DS04
@BHFSGEP-5254
@screenshot

Feature: Project Specific - 179 - Trigger an AML alert for DS04

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Trigger an AML alert for DS04
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Transaction Summary"
    When I click on link with text: "Alerts"
    And I clear and enter with alertid: "<alert id>"
    And I click first link on table with id: "309360"
    Then I see link with text: "Detections 42.0"
    When I enter value: "DS04" to filter field: "SMAlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS04-Property monthly refund - High Risk country" in : " REASON_NAME"

    Examples:
      | user  | id                     | alert id        |
      | admin | ACN-CUST-TM_V01-00012% | A20220805309360 |
