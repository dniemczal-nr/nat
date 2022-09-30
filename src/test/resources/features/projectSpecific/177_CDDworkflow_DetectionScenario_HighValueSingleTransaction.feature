#mvn clean verify -Dcucumber.filter.tags="@PRO_177_CDDworkflow_DetectionScenario_HighValueSingleTransaction" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_177_CDDworkflow_DetectionScenario_HighValueSingleTransaction
@BHFSGEP-5108
@screenshot

Feature: Project Specific - 177 - QC CDD workflow - Detection Scenario - High Value Single Transaction

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC CDD workflow - Detection Scenario - High Value Single Transaction
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I enter value: "<id>" to text field with ValueName: "SOURCE_TXN_NUM"
    And I click element by id: "Search"
    And I select the first available Transaction on Transactions Page
    Then I see link with text: "Transaction Summary"
    When I click on link with text: "Alerts"
    Then I see link with text: "Alerts List"
    And I see text: "No records found" in : "dataTables_empty"
    When I click element by id: "back"
    Then I see link with text: "Transaction Summary"
    When I click first link on table with class: "tabArea standard"
    Then I see link with text: "Summary"
    And I see link with text: "Alerts"
    When I click on link with text: "Alerts"
    Then I see link with text: "All Alerts"
    When I clear field Alert Identifier
    And I clear and enter with alertid: "A20220922349016"
    And I click on link with text: "A20220922349016"
    Then I see link with text: "Detections 247.0"
    And I see link with text: "Alerts"
    And I see text: "DS01 High Value Single Transaction" in : " REASON_NAME"

    Examples:
      | user  | id                     |
      | admin | Trx_CUS_5108_00001_A01 |
