#mvn clean verify -Dtags="@TC467185" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowRefer

Feature: WLM SAN & PEP Alert Workflow Refer Action from Reopen
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467185
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=REFER; TC-467185 from <INITIAL_STATUS>
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | <TYPE>           |
      | Alert Source    | Batch            |
      | Active/Inactive | Active           |
      | Status          | <INITIAL_STATUS> |
      | Subject         | Customer         |
    And I open first available alert
    And I select key action "<USER_ACTION>" on Alert Details Page
    And I search and select user "<USER_VALUE>" on Assign Alert workflow
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Investigation Needed |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "<NEW_STATUS>" on WLM Alert Details page
    When I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                |
      | Action       | <USER_ACTION>        |
      | Performed By | <USER_VALUE>         |
      | From Status  | <INITIAL_STATUS>     |
      | To Status    | <NEW_STATUS>         |
      | Reason       | Investigation Needed |
    And I log out

    Examples:
      | USER                    | USER_VALUE                     | USER_ACTION | INITIAL_STATUS | NEW_STATUS | TYPE                               |
      | eqh_nonmdm_abs_inv      | NonMDM ABS Investigator        | Refer       | Reopened       | Referred   | WLM ABS-Customers-Employees-NonMDM |
      | eqh_nonmdm_onboard_inv  | NonMDM Onboarding Investigator | Refer       | Reopened       | Referred   | WLM NonMDM-EQH-Network-Onboarding  |
      | eqh_fincen_investigator | FinCEN Investigator            | Refer       | Reopened       | Referred   | WLM - FinCEN                       |
#      | eqh_realtime_investigator | RealTime Investigator          | Refer       | Reopened       | Referred   | WLM - Realtime                     |
      | eqh_nonmdm_abs_sup      | NonMDM ABS Supervisor          | Refer       | Reopened       | Referred   | WLM ABS-Customers-Employees-NonMDM |
      | eqh_nonmdm_onboard_sup  | NonMDM Onboarding Supervisor   | Refer       | Reopened       | Referred   | WLM NonMDM-EQH-Network-Onboarding  |
      | eqh_fincen_supervisor   | FinCEN Supervisor              | Refer       | Reopened       | Referred   | WLM - FinCEN                       |
#      | eqh_realtime_supervisor   | RealTime Supervisor            | Refer       | Reopened       | Referred   | WLM - Realtime                     |