#mvn clean verify -Dcucumber.filter.tags="@PRO_210_2-eye_4-eye_Review_Undertaken_by_Different_Users_CustomerSummaryScreen" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_210_2-eye_4-eye_Review_Undertaken_by_Different_Users_CustomerSummaryScreen
@BHFSGEP-5924
@screenshot

Feature: Project Specific - 210 - 2-eye and 4-eye review must be undertaken by different users - Customer Summary screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 2-eye and 4-eye review must be undertaken by different users - Customer Summary screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    Then I see link with text: "All Alerts"
    And I see link with text: "Open WLM Alerts"
    When I click on link with text: "Open WLM Alerts"
    And I clear field with title: "Status"
    And I enter value: "Suspected" to text field with title: "Status"
    And I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "07/11/2012" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I enter value: "System User" to text field with ValueName: "allAlerts.ASSIGNED_TO"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Awaiting Information" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    Then I see link with text: "All Alerts"
    And I see link with text: "Open WLM Alerts"
    When I click on link with text: "Open WLM Alerts"
    And I clear field with title: "Status"
    And I enter value: "Awaiting Information" to text field with title: "Status"
    And I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "07/11/2012" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I enter value: "System User" to text field with ValueName: "EIMBHFS_AlertsSearch__EIMBHFS_AssignedToSep"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Reopened" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    Then I see link with text: "All Alerts"
    And I see link with text: "Open WLM Alerts"
    When I click on link with text: "Open WLM Alerts"
    And I clear field with title: "Status"
    And I enter value: "Reopened" to text field with title: "Status"
    And I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"

    Examples:
      | user  | id | status id |
      | admin | W% | New       |