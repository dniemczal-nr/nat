#mvn clean verify -Dtags="@TC467177" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowRemoveDocument
Feature: Alert Workflow - Remove Document to an Alert via All Alerts
  As different users
  I want to be able to remove document to Alert from My Work Home Page
  So that all values will be populated in audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467177
  Scenario Outline: Remove Document to an Alert TC-467177
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | <SOURCE>      |
      | Active/Inactive | Active     |
#      | Subject         | Customer   |
    And I open first available alert
    And I open "Documents" tab on Alert Details Page
    And I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value     |
      | Name    | newFile   |
      | comment | short comment |
    And I pass default path to "correct" file on Attach File
    And I finalize attaching file after verification
    Then Success prompt is visible on Any Page
    When I click on delete attachment on Attach File
    Then Success prompt is visible on Any Page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | Remove Document |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                          |
      | Action       | Remove Document                  |
      | Performed By | <USER_VALUE>                   |
      | Reason       | Information no longer relevant |
    And I assert does comment field on Alert Audit Log contains text "Removed  document"
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER               | USER_VALUE            | TYPE                               | SOURCE |
      | eqh_nonmdm_abs_sup | NonMDM ABS Supervisor | WLM ABS-Customers-Employees-NonMDM | Batch  |
#      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     | WLM NonMDM-EQH-Network-Onboarding  | Batch     |
#      | eqh_fincen_supervisor      | FinCEN Supervisor                | WLM - FinCEN                       | Batch     |
#      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          | WLM ABS-Customers-Employees-NonMDM | Batch     |
#      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   | WLM NonMDM-EQH-Network-Onboarding  | Batch     |
#      | eqh_fincen_investigator    | FinCEN Investigator              | WLM - FinCEN                       | Batch     |
#      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        | WLM ABS-Customers-Employees-NonMDM | Batch     |
#      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center | WLM NonMDM-EQH-Network-Onboarding  | Batch     |
#      | eqh_fincen_service         | FinCEN Service Center            | WLM - FinCEN                       | Batch     |
#      | eqh_realtime_supervisor    | RealTime Supervisor              | WLM - Realtime                     | Real Time |
#      | eqh_realtime_investigator  | RealTime Investigator            | WLM - Realtime                     | Real Time |
#      | eqh_realtime_service       | RealTime Service Center          | WLM - Realtime                     | Real Time |