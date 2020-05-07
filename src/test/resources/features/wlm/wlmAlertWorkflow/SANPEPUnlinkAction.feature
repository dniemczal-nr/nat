#mvn clean verify -Dtags="@TC467171" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowUnlink

Feature: WLM SAN & PEP Alert Workflow Unlink Action from Linked
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467171
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=UNLINK; TC-467171 from <INITIAL_STATUS>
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
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Creation of a specific Case |
      | Irrelevant regroupment      |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "Suspected" on WLM Alert Details page
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                       |
      | Action       | <USER_ACTION>               |
      | Performed By | <USER_VALUE>                |
      | To Status    | Suspected                   |
      | Reason       | Creation of a specific Case |
    And I log out

    Examples:
      | USER                    | USER_VALUE                   | USER_ACTION          | INITIAL_STATUS | TYPE                               |
      | eqh_nonmdm_abs_sup      | NonMDM ABS Supervisor        | Unlink               | Linked         | WLM ABS-Customers-Employees-NonMDM |
      | eqh_nonmdm_onboard_sup  | NonMDM Onboarding Supervisor | Unlink               | Linked         | WLM NonMDM-EQH-Network-Onboarding  |
      | eqh_fincen_supervisor   | FinCEN Supervisor            | Unlink               | Linked         | WLM - FinCEN                       |
#      | eqh_realtime_supervisor | RealTime Supervisor          | Unlink               | Linked         | WLM - Realtime                     |