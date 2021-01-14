#mvn clean verify -Dcucumber.filter.tags="@GEN_175_DeleteTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver87.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@NetRevealGenericPermissionsOther
@GEN_175_DeleteTask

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