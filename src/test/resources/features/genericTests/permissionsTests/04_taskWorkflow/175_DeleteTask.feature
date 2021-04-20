#mvn clean verify -Dcucumber.filter.tags="@GEN_175_DeleteTask_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@NetRevealGenericPermissionsOther
@GEN_175_DeleteTask
@NetRevealGenericPermissionsTask_D1
@NetRevealGenericPermissionsOther_D1
@GEN_175_DeleteTask_D1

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
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |