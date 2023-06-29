#mvn clean verify -Dcucumber.filter.tags="@PRO_300_Unassign_Capability_New_Workflow_Key_Action_Status_For_WLM_Workflow_And_Q_R" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_300_Unassign_Capability_New_Workflow_Key_Action_Status_For_WLM_Workflow_And_Q_R
@BHFSGEP-2997
@screenshot

Feature: Project Specific - 300 - Unassign Capability (new workflow key action & status) for WLM workflow and Q+R

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Unassign Capability (new workflow key action & status) for WLM workflow and Q+R
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click on maximise with id: "outerSectionWLM_MyAlertsSearch"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I click element by id: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    And I enter value: "New" to status type: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    And I enter value: "01/09/2012" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    And I see value: "Unassign" in field: "textbutton left" in section name: "New: Key Actions"
    When I click element by id: "WLMBHFS_Unassign_New_spanicon"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    And I see value: "Unassign" in field: "textbutton left" in section name: "New: Key Actions"
    When I click element by id: "WLMBHFS_Unassign_New_spanicon"
    Then I see notification text: "There were validation errors" in: "ab-notification error"

    Examples:
      | user                 |
      | test-wlminvestigator |