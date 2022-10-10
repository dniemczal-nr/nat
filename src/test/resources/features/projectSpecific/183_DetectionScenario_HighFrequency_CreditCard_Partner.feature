#mvn clean verify -Dcucumber.filter.tags="@PRO_183_DetectionScenario_HighFrequency_CreditCard_Partner" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_183_DetectionScenario_HighFrequency_CreditCard_Partner
@BHFSGEP-5615
@screenshot

Feature: Project Specific - 183 - Detection Scenario - High Frequency Credit Card - Partner (10 transactions and 5k €)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Detection Scenario - High Frequency Credit Card - Partner (10 transactions and 5k €)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Transaction Summary"
    When I click on link with text: "Transaction"
    And I enter value: "<transaction id>" to text field with ValueName: "SOURCE_TXN_NUM"
    And I enter value: "01/09/2012" to text field with ValueName: "TRANSACTION_DATE_FROM"
    And I click element by id: "Search"
    And I click on link with text: "List View"
    Then I see links with text: "Trx of Customer 5615"
    And I see links with text: "Customer 5615"
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    Then I see text: "AML - Suspicious Activity" in : " DOMAIN_CODE"
    When I clear field Alert Identifier
    And I clear and enter with alertid: "A20220909336832"
    And I click on link with text: "A20220909336832"
    And I enter value: "DS06 High Frequency Credit Card" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS06 High Frequency Credit Card" in : " REASON_NAME"

    Examples:
      | user  | id                  | transaction id |
      | admin | QA3_BHFS_5615_0002% | %5615%         |
