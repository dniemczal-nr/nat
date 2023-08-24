#mvn clean verify -Dcucumber.filter.tags="@PRO_185_QCWLM_MakeDisprove_OutcomeActions_Unavailable_NewStatus" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_185_QCWLM_MakeDisprove_OutcomeActions_Unavailable_NewStatus
@BHFSGEP-4966
@screenshot

Feature: Project Specific - 185 - QC WLM Alert workflow - make Disprove, Outcome actions unavailable from New status to ensure 4-Eye review

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC WLM Alert workflow - make Disprove, Outcome actions unavailable from New status to ensure 4-Eye review
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    #And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    #And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "New" from multi-choice dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait for end of the processing
    And I select first checkbox on Alert Details Page
    And I click element by text: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    Then I see value: "WLM - Sanction & PEP Actions" in field: "ui-dialog-title"
    When I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Matches Disproved" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "You have selected Alerts with incorrect Status to Disprove" in: "ab-notification warning"
    When I select the first not locked alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    And I do not see link with text: "Disprove"
    And I see header with name: "Outcome" in field: "cell_WLM_AllMatchesMatchOutcome"
    And I see value: "Refer" in field: "collapsibleButtonsOuter"
    When I click element by id: "WLM__uReferSingleAlert(New)_EimInt"
    And I enter value: "test wlmsupervisor" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I select value: "Investigation Needed" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed." in: "ab-notification success"
    And I see link with text: "Referred: Key Actions"
    And I see link with text: "Request Info"
    And I see link with text: "Disprove"
    And I see header with name: "Outcome" in field: "cell_WLM_AllMatchesMatchOutcome"
    And I see link with text: "Outcome"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "test wlminvestigator" to text field with ValueName: "allWlmAlerts.ASSIGNED_TO"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Referred" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "3" seconds
    And I clear field with title: "Status"
    And I enter value: "Referred" to text field with title: "Status"
    And I select first checkbox on Alert Details Page
    And I select first checkbox on Alert Details Page
    And I click element by text: "Key Actions"
    And I click element by text: "Sanctions & PEP"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Matches Disproved" from dropdown list with name: "REASON_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10"
    Then I see notification text: "Workflow action completed." in: "ab-notification success"

    Examples:
      | user                 |
      | test-wlminvestigator |
