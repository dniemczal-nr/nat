#mvn clean verify -Dtags="@TC467170" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowRefer

Feature: WLM SAN & PEP Alert Workflow Reopen Action from Disproved
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467170
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=REOPEN; TC-467170 from Disproved
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | <SOURCE>   |
      | Active/Inactive | Inactive   |
      | Status          | Disproved  |
    And I open first available alert on All Alerts Page
    Then The only Key Action Buttons present and enabled on the Alert Details page are: "Reopen"
    When I select key action "Reopen" on Alert Details Page
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Additional Investigation Required |
      | Other                             |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "Reopened" on WLM Alert Details page
    When I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
      | Closed on       |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value  |
      | Action | Reopen |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                             |
      | Action       | Reopen                            |
      | Performed By | <USER_VALUE>                      |
      | To Status    | Reopened                          |
      | Reason       | Additional Investigation Required |
    And I log out

    Examples:
      | USER                    | USER_VALUE                   | TYPE                               | SOURCE    |
      | eqh_nonmdm_abs_sup      | NonMDM ABS Supervisor        | WLM ABS-Customers-Employees-NonMDM | Batch     |
      | eqh_nonmdm_onboard_sup  | NonMDM Onboarding Supervisor | WLM NonMDM-EQH-Network-Onboarding  | Batch     |
      | eqh_fincen_supervisor   | FinCEN Supervisor            | WLM - FinCEN                       | Batch     |
      | eqh_realtime_supervisor | RealTime Supervisor          | WLM - Realtime                     | Real Time |

  Scenario Outline: Negative Testing - WLM SAN & PEP Alert Workflow Action=REOPEN by other than supervisor users
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | <SOURCE>   |
      | Active/Inactive | Inactive   |
      | Status          | Disproved  |
#      | Subject         | Customer               |
    And I open first available alert on All Alerts Page
    Then The Key Action Buttons not present on the Alert Details page: "Reopen"

    Examples:
      | USER                      | TYPE                               | SOURCE    |
      | eqh_nonmdm_abs_inv        | WLM ABS-Customers-Employees-NonMDM | Batch     |
      | eqh_nonmdm_onboard_inv    | WLM NonMDM-EQH-Network-Onboarding  | Batch     |
      | eqh_fincen_investigator   | WLM - FinCEN                       | Batch     |
      | eqh_realtime_investigator | WLM - Realtime                     | Real Time |