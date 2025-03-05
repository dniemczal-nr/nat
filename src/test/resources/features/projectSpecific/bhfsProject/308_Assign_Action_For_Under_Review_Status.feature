#mvn clean verify -Dcucumber.filter.tags="@PRO_308_Assign_Action_For_Under_Review_Status"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_308_Assign_Action_For_Under_Review_Status
@BHFSGEP-3073
@screenshot

Feature: Project Specific - 308 - 'Assign' action for 'Under Review' status (WLM Alerts)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 'Assign' action for 'Under Review' status (WLM Alerts)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I clear field with title: "Age in Days From"
    And I clear field with title: "Age in Days To"
    And I select today date for field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I select today date for field: "LATEST_ACTION_TIMESTAMP_TO"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Review" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Under Review: Key Actions"
    When I click element by id: "WLM__uAlertAssign_EimInt"
    And I enter value: "WLM09 Supervisor" to text field with ValueName: "USER_NAME"
    And I select value: "WLM Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user               | id | status id    |
      | test-wlmsupervisor | w% | Under Review |