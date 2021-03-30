#mvn clean verify -Dcucumber.filter.tags="@GEN_175_DeleteTask_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@NetRevealGenericPermissionsOther
@GEN_175_DeleteTask
@NetRevealGenericPermissionsTask_D2
@NetRevealGenericPermissionsOther_D2
@GEN_175_DeleteTask_D2

Feature:  Permissions - 175 - Tasks - Delete Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Delete a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task on Daily Tasks Page
    And I access first not locked Task assigned to "<user>" by clicking Task description on Daily Tasks Page
    And I get task description from Task Details on Daily Task Page
    And I delete Task on Daily Task Page
    Then I assert that remembered task is deleted on Daily Task Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I access first not locked Weekly Task by clicking Task description on Weekly Tasks Page
    And I get task description from Task Details on Weekly Tasks Page
    And I delete Task on Weekly Task Page
    Then I assert that remembered task is deleted on Weekly Task Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task on Overdue Tasks Page
    And I access first not locked Overdue Task assigned to "<user>" by clicking Task description on Overdue Tasks Page
    And I get task description from Task Details on Overdue Tasks Page
    And I delete Task on Overdue Task Page
    Then I assert that remembered task is deleted on Overdue Task Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |