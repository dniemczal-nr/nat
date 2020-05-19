#mvn clean verify -Dtags="@TC467175" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmMassAction
@WlmAlertWorkflow
@WlmAlertAddNote

Feature: WLM SAN & PEP Alert Workflow Add Note Mass Action from All Alerts
  As a WLM User
  I want to be able to perform the Mass workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467175
  Scenario Outline: WLM SAN & PEP Alert Workflow Mass Action=ASSIGN; TC-467175
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | <TYPE>     |
      | Alert Source  | <SOURCE>   |
    And I open Watch list Manager View on all Alerts Page
    And I checked "2" checkbox of the first record listed in Search results on All Alerts Page
    And I click on mass action "Add Note" with image link on All Alerts Page
    And I enter note less then max chars to alert
    And I click button with role button and text "Save"
    Then Success prompt is visible on Any Page
    #first alert verification
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container on All Alerts Page
    And I open first available alert on All Alerts Page
    And I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value    |
      | Action | Add Note |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value        |
#      | Action       | Add Note |
      | Performed By | <USER_VALUE> |
      | Reason       | Other        |
    And I assert that status did not changed on Audit Log Page
    And I log out
    #second alert verification
    Given I open NetReveal Environment
    And I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container on All Alerts Page
    And I open first available alert on All Alerts Page
    And I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value    |
      | Action | Add Note |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value        |
      | Action       | Add Note     |
      | Performed By | <USER_VALUE> |
      | Reason       | Other        |
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER                      | USER_VALUE                     | TYPE                               | SOURCE    |
      | eqh_nonmdm_abs_sup        | NonMDM ABS Supervisor          | WLM ABS-Customers-Employees-NonMDM | Batch     |
      | eqh_nonmdm_onboard_sup    | NonMDM Onboarding Supervisor   | WLM NonMDM-EQH-Network-Onboarding  | Batch     |
      | eqh_fincen_supervisor     | FinCEN Supervisor              | WLM - FinCEN                       | Batch     |
      | eqh_nonmdm_abs_inv        | NonMDM ABS Investigator        | WLM ABS-Customers-Employees-NonMDM | Batch     |
      | eqh_nonmdm_onboard_inv    | NonMDM Onboarding Investigator | WLM NonMDM-EQH-Network-Onboarding  | Batch     |
      | eqh_fincen_investigator   | FinCEN Investigator            | WLM - FinCEN                       | Batch     |
      | eqh_realtime_supervisor   | RealTime Supervisor            | WLM - Realtime                     | Real Time |
      | eqh_realtime_investigator | RealTime Investigator          | WLM - Realtime                     | Real Time |