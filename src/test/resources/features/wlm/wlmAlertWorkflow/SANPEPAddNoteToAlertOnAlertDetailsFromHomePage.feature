#mvn clean verify -Dtags="@TC467195" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowAddNote
Feature: Add Note - Adding note to alert on Alert Details
  As different users
  I want to be able to add note to Alert on Alert Details from Home Page -> Alert Details
  So that all values will be populated in audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467195
  Scenario Outline: Add Note - Adding note on Alert Details - KA TC-467195
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "My Work->Home"
    And I open first not locked alert on top 10 list of home page
    And I open "Notes" tab on Alert Details Page
    And I click on attach new note on Alert Details Page
    And I enter note less then max chars to alert
    And I click button with role button and text "Save"
    Then Success prompt is visible on Any Page
    When I click on attach new note on Alert Details Page
    And I add note more then max chars to alert
    And I click button with role button and text "Save"
    Then Error validation prompt with text "Add Note exceeds maximum length of 4,000." is displayed on All Details Page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value    |
      | Action | Add Note |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value              |
      | Action       | Add Note           |
      | Performed By | <USER_VALUE>       |
      | Reason       | Information logged |
      | Comment      | Added note         |
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER                       | USER_VALUE                       |
      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            |
#      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     |
#      | eqh_fincen_supervisor      | FinCEN Supervisor                |
#      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          |
#      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   |
#      | eqh_fincen_investigator    | FinCEN Investigator              |
#      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        |
#      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center |
#      | eqh_fincen_service         | FinCEN Service Center            |
#      | eqh_realtime_supervisor    | RealTime Supervisor              |
#      | eqh_realtime_investigator  | RealTime Investigator            |
#      | eqh_realtime_service       | RealTime Service Center          |