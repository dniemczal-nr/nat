#mvn clean verify -Dtags="@GEN_177_MarkTaskAsToDo" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@GEN_177_MarkTaskAsToDo
@ignore

Feature:  Permissions - 177 - Tasks - Mark as To Do

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can mark a Daily Task as to do
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task if there is no Daily Task added on Daily Tasks Page
    And I mark first task as To Do on Daily Tasks Page
    Then I assert that task is marked as "To Do" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task if there is no Weekly Task added on Weekly Tasks Page
    And I mark first Weekly task as To Do on Weekly Tasks Page
    Then I assert that first Weekly Task is marked as "To Do" on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task if there is no Overdue Task added on Overdue Tasks Page
    And I mark first Overdue task as To Do on Overdue Tasks Page
    Then I assert that first Overdue Task is marked as "To Do" on Overdue Tasks Page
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