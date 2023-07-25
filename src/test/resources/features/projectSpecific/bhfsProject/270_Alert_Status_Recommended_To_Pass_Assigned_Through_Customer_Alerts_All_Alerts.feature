#mvn clean verify -Dcucumber.filter.tags="@PRO_270_Alert_Status_Recommended_To_Pass_Assigned_Through_Customer_Alerts_All_Alerts" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_270_Alert_Status_Recommended_To_Pass_Assigned_Through_Customer_Alerts_All_Alerts
@BHFSGEP-6914
@BHFSGEP-6915
@screenshot

Feature: Project Specific - 270 - When Alert with status Recommended to Pass is Assigned through Customer Alerts > All Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: When Alert with status Recommended to Pass is Assigned through Customer Alerts > All Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts with id "<id>" and type "CDD - IDV" in status "<status>" on All Alerts Page
    And I wait here for: "2" seconds
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I click element by text: "Assigned To"
    And I select multiple available checkbox on all Alerts Page
    And I click element by id: "EIMBHFS_MatchingAlerts_SearchResultsEIM_AssignAlert_38"
    And I enter value: "test cddinvestigator" to text field with ValueName: "USER_NAME"
    And I select value: "CDD Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I select value: "Alert Ready For Treatment" from dropdown list with name: "REASON_CODE"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I select value: "Re-assign in absence" from dropdown list with name: "REASON_CODE"
    And I select value: "Suspected - Alert to be referred for further investigation" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    When I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait here for: "2" seconds
    And I click element by text: "Assigned To"
    And I wait for end of the processing

    Examples:
      | user               | id      | status            |
      | test-cddsupervisor | CDDIDV% | Recommend to Pass |
      | test-cddsupervisor | CDDIDV% | Recommend to Fail |