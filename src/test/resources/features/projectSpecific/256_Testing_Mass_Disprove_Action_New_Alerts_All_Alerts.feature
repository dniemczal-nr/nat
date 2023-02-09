#mvn clean verify -Dcucumber.filter.tags="@PRO_256_Testing_Mass_Disprove_Action_New_Alerts_All_Alerts" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_256_Testing_Mass_Disprove_Action_New_Alerts_All_Alerts
@BHFSGEP-6753
@screenshot

Feature: Project Specific - 256 - Testing mass Disprove action on New alerts - All Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Testing mass Disprove action on New alerts - My Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "2" seconds
    And I select first alert checkbox on All Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Matches Disproved" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You have selected Alerts with incorrect Status to Disprove." in: "ab-notification warning"
    When I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Matches Disproved" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You have selected Alerts with incorrect Status to Disprove." in: "ab-notification warning"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I wait here for: "2" seconds
    And I enter value: "0" to text field with title: "Age in Days From"
    And I enter value: "13" to text field with title: "Age in Days To"
    And I select first alert checkbox on All Alerts Page
    And I clear field with title: "Age in Days From"
    And I clear field with title: "Age in Days To"
    And I enter value: "12" to text field with title: "Age in Days From"
    And I enter value: "13" to text field with title: "Age in Days To"
    And I select first alert checkbox on All Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Matches Disproved" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You have selected Alerts with incorrect Status to Disprove." in: "ab-notification warning"

    Examples:
      | user                 | id | status id |
      | test-wlminvestigator | W% | New       |