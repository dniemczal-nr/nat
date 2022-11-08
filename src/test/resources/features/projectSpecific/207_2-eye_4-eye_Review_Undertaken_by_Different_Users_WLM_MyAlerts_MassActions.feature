#mvn clean verify -Dcucumber.filter.tags="@PRO_207_2-eye_4-eye_Review_Undertaken_by_Different_Users_WLM_MyAlerts_MassActions" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_207_2-eye_4-eye_Review_Undertaken_by_Different_Users_WLM_MyAlerts_MassActions
@BHFSGEP-5923
@screenshot

Feature: Project Specific - 207 - 2-eye and 4-eye review must be undertaken by different users - WLM My Alerts - mass actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 2-eye and 4-eye review must be undertaken by different users - WLM My Alerts - mass actions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by text: "View: Generic"
    And I click element by text: "Watch List Manager"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Refer" from dropdown list with name: "ACTION_CODE"
    And I select value: "Investigation Needed" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    And I enter value: "sys%" to text field with ValueName: "USER_NAME"
    And I click element by id: "Search"
    And I click on link navigate to Page
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click on search my alert button to min and max
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I enter value: "07/11/2012" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Referred" from multi-choice dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Match" from dropdown list with name: "ACTION_CODE"
    And I select value: "Suspected Match" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I enter value: "07/11/2012" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I clear field in my alert with id: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    And I select value: "Suspected" from multi-choice dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I enter value: "System User" to text field with ValueName: "ASSIGNED_BY"
    And I enter value: "07/11/2012" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I clear field in my alert with id: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    And I select value: "Referred" from multi-choice dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by text: "View: Watch List Manager"
    And I click element by text: "Generic"

    Examples:
      | user  | id | status id |
      | admin | W% | New       |