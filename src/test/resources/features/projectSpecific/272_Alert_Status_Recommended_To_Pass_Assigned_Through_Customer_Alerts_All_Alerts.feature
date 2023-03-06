#mvn clean verify -Dcucumber.filter.tags="@PRO_272_Alert_Status_Recommended_To_Pass_Assigned_Through_Customer_Alerts_All_Alerts" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_272_Alert_Status_Recommended_To_Pass_Assigned_Through_Customer_Alerts_All_Alerts
@BHFSGEP-6916
@screenshot

Feature: Project Specific - 272 - When Alert with status Recommended to Pass is Assigned through Customer Alerts > All Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: When Alert with status Recommended to Pass is Assigned through Customer Alerts > All Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts with id "<id>" and type "CDD - IDV" in status "Recommend to Fail" on All Alerts Page
    And I wait here for: "2" seconds
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I click element by text: "Assigned To"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I select first alert checkbox on All Alerts Page
    And I hove over element with title: "Assign"
    And I click element by text: "Assign to me"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait here for: "2" seconds
    And I click element by text: "Assigned To"
    And I wait for end of the processing

    Examples:
      | user               | id      |
      | test-cddsupervisor | CDDIDV% |