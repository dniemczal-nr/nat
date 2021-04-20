#mvn clean verify -Dcucumber.filter.tags="@GEN_173_CreateAndDelegateTask_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@NetRevealGenericPermissionsOther
@GEN_173_CreateAndDelegateTask
@NetRevealGenericPermissionsTask_D1
@NetRevealGenericPermissionsOther_D1
@GEN_173_CreateAndDelegateTask_D1

Feature:  Permissions - 173 - Tasks - Create and Delegate Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Daily View"
    And I create and delegate to "admin lastname" new Daily Task on Delegated Task Daily Page
    Then I assert that remembered Task is present on Delegated Task Daily Page
    When I access specified Task by clicking Task description on Delegated Task Daily Page
    Then I assert that Task is delegated to "admin lastname" on Delegated Task Daily Page
    When I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Weekly View"
    And I create and delegate to "admin lastname" new Weekly Task on Delegated Task Weekly Page
    Then I assert that remembered Weekly Task is present on Delegated Task Weekly Page
    When I access specified Task by clicking Task description on Delegated Task Weekly Page
    Then I assert that Task is delegated to "admin lastname" on Delegated Task Weekly Page
    When I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Overdue"
    And I create and delegate to "admin lastname" new Overdue Task on Delegated Task Overdue Page
    Then I assert that remembered Task is present on Delegated Task Overdue Page
    When I access specified Task by clicking Task description on Delegated Task Overdue Page
    Then I assert that Task is delegated to "admin lastname" on Delegated Task Overdue Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |