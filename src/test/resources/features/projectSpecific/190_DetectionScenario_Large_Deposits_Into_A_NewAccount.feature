#mvn clean verify -Dcucumber.filter.tags="@PRO_190_DetectionScenario_Large_Deposits_Into_A_NewAccount" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_190_DetectionScenario_Large_Deposits_Into_A_NewAccount
@BHFSGEP-5109
@screenshot

Feature: Project Specific - 190 - Detection Scenario - Large Deposits Into A New Account

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Detection Scenario - Large Deposits Into A New Account
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "Alerts"
    And I clear field Alert Identifier
    Then I see text: "AML - Suspicious Activity" in : " DOMAIN_CODE"
    When I clear field Alert Identifier
    And I clear and enter with alertid: "A20220921348996"
    And I click on link with text: "A20220921348996"
    And I enter value: "DS02 Large deposits into a new account" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS02 Large deposits into a new account" in : " REASON_NAME"

    Examples:
      | user  | id                  |
      | admin | QA3_BHFS_5454_0004% |
