#mvn clean verify -Dcucumber.filter.tags="@GEN_179_DelegateTask_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@NetRevealGenericPermissionsOther
@GEN_179_DelegateTask
@NetRevealGenericPermissionsTask_D1
@NetRevealGenericPermissionsOther_D1
@GEN_179_DelegateTask_D1

Feature:  Permissions - 179 - Tasks - Delegate

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can delegate a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task on Daily Tasks Page
    And I access first not locked Task assigned to "<user>" by clicking Task description on Daily Tasks Page
    And I delegate Task to "admin lastname" on Daily Tasks Page
    Then I assert that task is delegate to "admin lastname" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I access first not locked Weekly Task by clicking Task description on Weekly Tasks Page
    And I delegate Weekly Task to "admin lastname" on Weekly Tasks Page
    Then I assert that Weekly task is delegate to "admin lastname" on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task on Overdue Tasks Page
    And I access first not locked Overdue Task assigned to "<user>" by clicking Task description on Overdue Tasks Page
    And I delegate Overdue Task to "admin lastname" on Overdue Tasks Page
    Then I assert that Overdue task is delegate to "admin lastname" on Overdue Tasks Page
    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |