#mvn clean verify -Dcucumber.filter.tags="@GEN_174_MarkTaskAsDone_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsTask
@NetRevealGenericPermissionsOther
@GEN_174_MarkTaskAsDone
@NetRevealGenericPermissionsTask_D2
@NetRevealGenericPermissionsOther_D2
@GEN_174_MarkTaskAsDone_D2

Feature:  Permissions - 174 - Tasks - Mark as Done

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can mark a Daily Task as done
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task on Daily Tasks Page
    And I mark first not locked task as "Done" on Daily Tasks Page
    And I access remembered Daily Task by clicking Task description on Daily Tasks Page
    Then I assert that remembered task is marked as "Done" on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I mark first not locked Weekly task as "Done" on Weekly Tasks Page
    And I access remembered Weekly Task by clicking Task description on Weekly Tasks Page
    Then I assert that Weekly Task is marked as "Done" on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task on Overdue Tasks Page
    And I mark first not locked Overdue Task as "Done" on Overdue Tasks Page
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