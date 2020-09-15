#mvn clean verify -Dtags="@GEN_172_CreateTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@GEN_172_CreateTask
@ignore

Feature:  Permissions - 172 - Tasks - Create Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create a Daily TaskR
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task on Daily Tasks Page
    Then I assert that new Daily Task is created on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    Then I assert that new Weekly Task is created on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task on Overdue Tasks Page
    Then I assert that new Overdue Task is created on Overdue Tasks Page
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