#mvn clean verify -Dcucumber.filter.tags="@PRO_272_Alert_Status_Recommended_To_Pass_Assigned_Through_Customer_Alerts_All_Alerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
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
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend to Pass" from dropdown list with name: "STATUS_ID"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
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