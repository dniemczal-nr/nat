#mvn clean verify -Dcucumber.filter.tags="@PRO_347_WLM_Workflow_Remove_Disprove_Action_From_Reopened_Status" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsWlm
@PRO_347_WLM_Workflow_Remove_Disprove_Action_From_Reopened_Status
@BHFSGEP-4493
@screenshot

Feature: Project Specific - 347 - WLM Workflow Remove Disprove Action From the Reopened Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Workflow - Remove Disprove Action From the Reopened Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I make sure that select view is set to "<view>" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Reopened (WLM)" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that I am not able to select key action type: "Disprove" for Alert

    Examples:
      | user                 | view    |
      | admin                | Generic |
      | test-wlmsupervisor   | Generic |
      | test-wlminvestigator | Generic |
      | test-wlml3           | Generic |
      | test-wlml4           | Generic |
      | test-wlml5           | Generic |
