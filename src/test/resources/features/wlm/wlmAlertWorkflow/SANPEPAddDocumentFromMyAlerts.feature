#mvn clean verify -Dtags="@TC467194" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowAddDocument
Feature: Alert Workflow - Add Document to an Alert via All Alerts
  As different users
  I want to be able to add document to Alert from My Work -> Home Page
  So that all values will be populated in documents tab and audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467194
  Scenario Outline: Add Document to an Alert TC-467194
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "My Work->Home"
    And I open first not locked alert on top 10 list of home page
    And I open "Documents" tab on Alert Details Page
#    attach new not empty file
    And I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value         |
      | Name    | newFile       |
      | comment | short comment |
    And I pass default path to "correct" file on Attach File
    And I finalize attaching file after verification
    Then Success prompt is visible on Any Page
#    try to attach empty file
    When I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value             |
      | Name    | emptyDocumentName |
      | comment | short comment     |
    And I pass default path to "empty" file on Attach File
    And I finalize attaching file after verification
    Then Error prompt is visible at Attach file page
    When I click button with role button and text "Cancel"
    Then I assert "short comment" with record of last attached file is in Attached Files List
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value        |
      | Action | Add Document |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value              |
      | Action       | Add Document       |
      | Performed By | <USER_VALUE>       |
      | Reason       | Information logged |
      | Comment      | Document added     |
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
#      | eqh_realtime_investigator  | RealTime Investigator            |
#      | eqh_realtime_supervisor    | RealTime Supervisor              |
#      | eqh_realtime_service       | RealTime Service Center          |