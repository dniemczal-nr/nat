#mvn clean verify -Dcucumber.filter.tags="@GEN_178_UpdateTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver87.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@NetRevealGenericPermissionsOther
@GEN_178_UpdateTask

Feature:  Permissions - 178 - Tasks - Update

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update a Daily Task
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task if there is no Daily Task assigned to "<user>" added on Daily Tasks Page
    And I access first Task assigned to "<user>" by clicking Task description on Daily Tasks Page
    And I update Task description on Daily Tasks Page
    Then I assert that task description contains text entered during updating on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I access remembered Weekly Task by clicking Task description on Weekly Tasks Page
    And I update Weekly Task description on Weekly Tasks Page
    Then I assert that first Weekly task description contains text entered during updating on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task if there is no Overdue Task assigned to "<user>" added on Overdue Tasks Page
    And I access first Overdue Task assigned to "<user>" by clicking Task description on Overdue Tasks Page
    And I update Overdue Task description on Overdue Tasks Page
    Then I assert that first Overdue task description contains text entered during updating on Overdue Tasks Page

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