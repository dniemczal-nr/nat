#mvn clean verify -Dtags="@TC467196" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowAddTask
Feature: Add Task - Adding task to alert on Alert Details
  As different users
  I want to be able to add task to Alert on Alert Details from Home Page -> Alert Details
  So that all values will be populated in audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467196
  Scenario Outline: Add Note - Adding note on Alert Details - KA TC-467196
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "<PATH>"
    And I open first not locked alert on top 10 list of home page
    And I move to "Tasks" from Assemble and View Alert Information
    When I click on add new task on task Page
    When I fill all new task fields on New Task Page
      | field       | value                       |
      | Description | Automated added Description |
      | Due Date    | 10/10/2021                  |
      | Status      | To Do                       |
      | Priority    | Low                         |
    And I click button with role button and title "Save"
    Then Success prompt is visible on Any Page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value         |
      | Action       | <USER_ACTION> |
      | Performed By | <USER_VALUE>  |
      | Reason       | <REASON>      |
    Then I assert does comment field on Alert Audit Log contains text "<COMMENT>"
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER          | USER_VALUE     | USER_ACTION | PATH          | REASON        | COMMENT                     |
      | wlmsupervisor | wlm supervisor | Add Task    | My Work->Home | Task Required | Created a New Task on Alert |