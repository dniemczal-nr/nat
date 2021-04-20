#mvn clean verify -Dcucumber.filter.tags="@GEN_177_MarkTaskAsToDo_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@NetRevealGenericPermissionsOther
@GEN_177_MarkTaskAsToDo
@NetRevealGenericPermissionsTask_D1
@NetRevealGenericPermissionsOther_D1
@GEN_177_MarkTaskAsToDo_D1

Feature:  Permissions - 177 - Tasks - Mark as To Do

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can mark a Daily Task as to do
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task on Daily Tasks Page
    And I mark first not locked task as "To Do" on Daily Tasks Page
    And I access remembered Daily Task by clicking Task description on Daily Tasks Page
    Then I assert that remembered task is marked as "To Do" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I mark first not locked Weekly task as "To Do" on Weekly Tasks Page
    And I access remembered Weekly Task by clicking Task description on Weekly Tasks Page
    Then I assert that Weekly Task is marked as "To Do" on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task on Overdue Tasks Page
    And I mark first not locked Overdue Task as "To Do" on Overdue Tasks Page
    And I access remembered Overdue Task by clicking Task description on Overdue Tasks Page
    Then I assert that remembered Overdue Task is marked as "To Do" on Overdue Tasks Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |