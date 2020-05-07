#mvn clean verify -Dtags="@TC467173" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowAddDocument
Feature: Alert Workflow - Add Document to an Alert via All Alerts
  As different users
  I want to be able to add document to Alert from Group Work All -> Alerts
  So that all values will be populated in documents tab and audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467173
  Scenario Outline: Add Document to an Alert TC-467173
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "<PATH>"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | Batch      |
      | Active/Inactive | Active     |
      | Subject         | Customer   |
    And I open first available alert
    And I open "Documents" tab on Alert Details Page
#    attach new not empty file
    And I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value     |
      | Name    | newFile   |
      | comment | <COMMENT> |
    And I pass default path to "correct" file on Attach File
    And I finalize attaching file after verification
    Then Success prompt is visible on Any Page
#    try to attach empty file
    When I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value             |
      | Name    | emptyDocumentName |
      | comment | <COMMENT>         |
    And I pass default path to "empty" file on Attach File
    And I finalize attaching file after verification
    Then Error prompt is visible at Attach file page
    When I click button with role button and title "Cancel"
    Then I assert "<COMMENT>" with record of last attached file is in Attached Files List
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value              |
      | Action       | <USER_ACTION>      |
      | Performed By | <USER_VALUE>       |
      | Reason       | Information logged |
      | Comment      | Document added     |
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER                    | USER_VALUE                   | USER_ACTION  | PATH                   | COMMENT       | TYPE                               |
      | eqh_nonmdm_abs_sup      | NonMDM ABS Supervisor        | Add Document | Group Work->All Alerts | short comment | WLM ABS-Customers-Employees-NonMDM |
      | eqh_nonmdm_onboard_sup  | NonMDM Onboarding Supervisor | Add Document | Group Work->All Alerts | short comment | WLM NonMDM-EQH-Network-Onboarding  |
      | eqh_fincen_supervisor   | FinCEN Supervisor            | Add Document | Group Work->All Alerts | short comment | WLM - FinCEN                       |
#      | eqh_realtime_supervisor | RealTime Supervisor          | Add Document | Group Work->All Alerts | short comment | WLM - Realtime                     |