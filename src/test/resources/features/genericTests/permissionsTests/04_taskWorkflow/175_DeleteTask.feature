#mvn clean verify -Dtags="@GEN_175_DeleteTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@GEN_175_DeleteTask
@ignore

Feature:  Permissions - 175 - Tasks - Delete Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Delete a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task if there is no Daily Task added on Daily Tasks Page
    And I get task description from first available task on Daily Task Page
    And I delete first task using trash icon on Daily Task Page
    Then I assert that task is deleted on Daily Task Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task if there is no Weekly Task added on Weekly Tasks Page
    And I get task description from first available task on Weekly Task Page
    And I delete first task using trash icon on Weekly Task Page
    Then I assert that task is deleted on Weekly Task Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task if there is no Overdue Task added on Overdue Tasks Page
    And I get task description from first available task on Overdue Task Page
    And I delete first task using trash icon on Overdue Task Page
    Then I assert that task is deleted on Overdue Task Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |