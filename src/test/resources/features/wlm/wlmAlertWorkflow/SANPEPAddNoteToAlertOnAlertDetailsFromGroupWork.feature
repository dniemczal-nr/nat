#mvn clean verify -Dtags="@TC467174" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowAddNote
Feature: Add Note - Adding note to alert on Alert Details
  As different users
  I want to be able to add note to Alert on Alert Details from Group Work -> All Alerts -> Alert Details
  So that all values will be populated in audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467174
  Scenario Outline: Add Note - Adding note on Alert Details - KA TC-467174
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | Batch      |
      | Active/Inactive | Active     |
#      | Subject         | Customer   |
    And I open first available alert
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
      | Comment      | Added Note         |
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER                       | USER_VALUE                       | TYPE                               |
      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_supervisor      | FinCEN Supervisor                | WLM - FinCEN                       |
#      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_investigator    | FinCEN Investigator              | WLM - FinCEN                       |
#      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_service         | FinCEN Service Center            | WLM - FinCEN                       |
#      | eqh_realtime_supervisor    | RealTime Supervisor              | WLM - Realtime                     |
#      | eqh_realtime_investigator  | RealTime Investigator            | WLM - Realtime                     |
#      | eqh_realtime_service       | RealTime Service Center          | WLM - Realtime                     |