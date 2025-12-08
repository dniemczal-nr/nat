#mvn clean verify -Dcucumber.filter.tags="@GEN_175_DeleteTaskDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_closing
@TaskDpa
@GEN_175_DeleteTaskDpa

Feature:  Permissions - 175 - Tasks - Delete Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Delete a Daily Task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task if there is no Daily Task added on Daily Tasks Page
    And I get task description from first available task on Daily Task Page
    And I delete first task using trash icon on Daily Task Page
    Then I assert that task is deleted on Daily Task Page
    When I change latest_action_timestamp for Task for dpa purposes and set year <year>
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task if there is no Weekly Task added on Weekly Tasks Page
    And I get task description from first available task on Weekly Task Page
    And I delete first task using trash icon on Weekly Task Page
    Then I assert that task is deleted on Weekly Task Page
    When I change latest_action_timestamp for Task for dpa purposes and set year <year>
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task if there is no Overdue Task added on Overdue Tasks Page
    And I get task description from first available task on Overdue Task Page
    And I delete first task using trash icon on Overdue Task Page
    Then I assert that task is deleted on Overdue Task Page
    When I change latest_action_timestamp for Task for dpa purposes and set year <year>

    Examples:
      | user  | year |
      | admin | 2010 |
      | admin | 2023 |