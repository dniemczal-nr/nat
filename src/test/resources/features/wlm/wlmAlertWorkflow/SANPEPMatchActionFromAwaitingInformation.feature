#mvn clean verify -Dtags="@TC467167" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowMatch

Feature: WLM SAN & PEP Alert Workflow Match Action from Awaiting Information
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467167
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=MATCH; TC-467167 from Awaiting Information
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value                |
      | Date From       | 01/10/2009           |
      | Type/Sub-Type   | <TYPE>               |
      | Alert Source    | Batch                |
      | Active/Inactive | Active               |
      | Status          | Awaiting Information |
    And I open first available alert
    And I select key action "Match" on Alert Details Page
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "Suspected" on WLM Alert Details page
    When I open Alert Management tab on the Alert details screen
    Then I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value |
      | Action | Match |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                |
      | Action       | Match                |
      | Performed By | <USER_VALUE>         |
      | From Status  | Awaiting Information |
      | To Status    | Suspected            |
      | Reason       | Suspected Match      |
    And I log out

    Examples:
      | USER                       | USER_VALUE                       | TYPE                               |
      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_supervisor      | FinCEN Supervisor                | WLM - FinCEN                       |
#      | eqh_realtime_supervisor    | RealTime Supervisor              | WLM - Realtime                     |
#      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_investigator    | FinCEN Investigator              | WLM - FinCEN                       |
#      | eqh_realtime_investigator  | RealTime Investigator            | WLM - Realtime                     |
#      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_service         | FinCEN Service Center            | WLM - FinCEN                       |
#      | eqh_realtime_service       | RealTime Service Center          | WLM - Realtime                     |