#mvn clean verify -Dcucumber.filter.tags="@PRO_309_Unassign_Action_For_Under_Review_Status"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_309_Unassign_Action_For_Under_Review_Status
@BHFSGEP-3074
@screenshot

Feature: Project Specific - 309 - Unassign' action for 'Under Review' status (WLM Alerts)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 'Unassign' action for 'Under Review' status (WLM Alerts)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Under Review: Key Actions"
    When I click element by id: "WLMBHFS_Unassign_UnderReview"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Under Review: Key Actions"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by id: "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    Then I see link with text: "Under Review: Key Actions"
    When I click element by id: "WLMBHFS_Unassign_UnderReview"
    Then I see notification text: "Cannot perform this action. You are not assigned to this Alert" in: "ab-notification warning"

    Examples:
      | user                 |
      | test-wlminvestigator |