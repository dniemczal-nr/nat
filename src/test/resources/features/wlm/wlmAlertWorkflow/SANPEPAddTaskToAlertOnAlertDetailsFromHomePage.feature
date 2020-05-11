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
    When I open menu item: "My Work->Home"
    And I open first not locked alert on top 10 list of home page
    And I move to "Tasks" from Assemble and View Alert Information
    And I click on add new task on task Page
    And I fill all new task fields on New Task Page
      | field       | value                       |
      | Description | Automated added Description |
      | Due Date    | 10/10/2021                  |
      | Status      | To Do                       |
      | Priority    | Low                         |
    And I click button with role button and text "Save"
    Then Success prompt is visible on Any Page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value    |
      | Action | Add Task |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value         |
      | Action       | Add Task      |
      | Performed By | <USER_VALUE>  |
      | Reason       | Task Required |
    And I assert does comment field on Alert Audit Log contains text "Created a New Task on Alert"
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER                       | USER_VALUE                       |
      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            |
      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     |
      | eqh_fincen_supervisor      | FinCEN Supervisor                |
      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          |
      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   |
      | eqh_fincen_investigator    | FinCEN Investigator              |
      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        |
      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center |
      | eqh_fincen_service         | FinCEN Service Center            |
#      | eqh_realtime_supervisor    | RealTime Supervisor              |
#      | eqh_realtime_investigator  | RealTime Investigator            |
#      | eqh_realtime_service       | RealTime Service Center          |