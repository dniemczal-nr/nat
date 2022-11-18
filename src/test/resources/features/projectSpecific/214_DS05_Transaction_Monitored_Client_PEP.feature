#mvn clean verify -Dcucumber.filter.tags="@PRO_214_DS05_Transaction_Monitored_Client_PEP" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_214_DS05_Transaction_Monitored_Client_PEP
@BHFSGEP-5142
@BHFSGEP-6113
@BHFSGEP-6114
@screenshot

Feature: Project Specific - 214 - DS05 Transaction for monitored client - PEP

  Background:
    Given I open NetReveal Environment

  Scenario Outline: DS05 Transaction for monitored client - PEP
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
    And I see text: "A partner/property which is on watchlist(Sanctioned/Pep) recieved a single transaction amount which is greater than 1000.0" in: " DESCRIPTION"
    When I click on link with text: "<alert>"
    And I clear field with title: "Scenario Name"
    And I enter value: "DS05 Transaction for a monitored client" to filter field: "AlertDetDetailsScenarioName_filterCell_0"
    Then I see text: "DS05 Transaction for a monitored client" in: " REASON_NAME"
    And I see text: "A partner/property which is on watchlist(Sanctioned/Pep) recieved a single transaction amount which is greater than 1000.0" in: " REASON_DESCRIPTION"

    Examples:
      | user  | id                | alert           |
      | admin | %5142%            | A20221109390839 |
      | admin | %BHFS2524_QA_C001 | A20221109390840 |
      | admin | %6113%002C        | A20221109390841 |
      | admin | %6113%003C        | A20221109390845 |
      | admin | %6114%003C        | A20221109390846 |
      | admin | Test_BQA2_02_B    | A20221109390844 |
