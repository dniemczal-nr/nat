#mvn clean verify -Dtags="@TC467189" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowConfirm

Feature: WLM SAN & PEP Alert Workflow Confirm Action from Awaiting Information
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467189
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=CONFIRM; TC-467189 from Awaiting Information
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
    And I select key action "Confirm" on Alert Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Other |
    When I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List   |
      | On PEP List         |
      | On RCA List         |
      | On Other Watch List |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    When I assert that status of the alert is "Confirmed" on WLM Alert Details page
    And I verify the following fields in Main KYC/CDD Risk Factors Section:
      | field               | value |
      | PEP                 | Yes   |
      | RCA                 | Yes   |
      | On Other Watch List | Yes   |
      | Sanctioned          | Yes   |
    And I open Alert Management tab on the Alert details screen
    Then I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
      | Closed on       |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value   |
      | Action | Confirm |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value        |
      | Action       | Confirm      |
      | Performed By | <USER_VALUE> |
      | To Status    | Confirmed    |
      | Reason       | Other        |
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