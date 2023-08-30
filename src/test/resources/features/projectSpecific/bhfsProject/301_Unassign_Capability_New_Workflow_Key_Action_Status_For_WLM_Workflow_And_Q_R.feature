#mvn clean verify -Dcucumber.filter.tags="@PRO_301_Unassign_Capability_New_Workflow_Key_Action_Status_For_WLM_Workflow_And_Q_R" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_301_Unassign_Capability_New_Workflow_Key_Action_Status_For_WLM_Workflow_And_Q_R
@BHFSGEP-2997
@screenshot

Feature: Project Specific - 301 - Unassign Capability (new workflow key action & status) for WLM workflow and Q+R

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Unassign Capability (new workflow key action & status) for WLM workflow and Q+R
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I click on maximise with id: "outerSectionWLMBHFS_MyAlertsSearch"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    #And I click element by id: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    #And I enter value: "<status>" to status type: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    And I select value: "<status>" from multi-choice dropdown list with name: "STATUS_ID"
    And I enter value: "01/09/2020" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "<keyactions>"
    And I see value: "Unassign" in field: "textbutton left" in section name: "<keyactions>"
    When I click element by id: "<unassignid>"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I click element by id: "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    Then I see link with text: "<keyactions>"
    And I see value: "Unassign" in field: "textbutton left" in section name: "<keyactions>"
    When I click element by id: "<unassignid>"
    Then I see notification text: "Cannot perform this action. You are not assigned to this Alert." in: "ab-notification warning"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    #And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I select value: "<status>" from multi-choice dropdown list with name: "STATUS_ID"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "<keyactions>"
    And I see value: "Unassign" in field: "textbutton left" in section name: "<keyactions>"
    When I click element by id: "<unassignid>"
    Then I see notification text: "Cannot perform this action. You are not assigned to this Alert." in: "ab-notification warning"

    Examples:
      | user                 | status   | keyactions            | unassignid                         |
      | test-wlmsupervisor   | New      | New: Key Actions      | WLMBHFS_Unassign_New_spanicon      |
      | test-wlminvestigator | Referred | Referred: Key Actions | WLMBHFS_Unassign_Referred_spanicon |