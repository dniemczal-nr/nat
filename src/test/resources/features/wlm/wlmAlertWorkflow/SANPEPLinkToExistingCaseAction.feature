#mvn clean verify -Dtags="@TC467180" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowLinkToExistingCase

Feature: WLM SAN & PEP Alert Workflow Link to Existing Case Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467180
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=LINK TO EXISTING CASE; TC-467180
    Given I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | <TYPE>           |
      | Alert Source    | Batch            |
      | Active/Inactive | Active           |
      | Status          | <INITIAL_STATUS> |
    And I open first available alert
    And I save alert identifier value for opened alert on WLM Alert Details page
    And I select key action "Link to Existing Case" on Alert Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Doubt Present        |
      | Regrouping of Alerts |
    And I verify that the PEP Type dropdown has the following values on Select Reason and Comment page:
      | Domestic      |
      | Foreign       |
      | International |
      | Unknown       |
    When I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List   |
      | On PEP List         |
      | On RCA List         |
      | On Other Watch List |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    When I provide and submit a search criteria on Search Case page:
      | field     | value |
      | Case Name | A%    |
    And I select first case link on All Alerts page
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "Linked" on WLM Alert Details page
    And I verify the following fields in Main KYC/CDD Risk Factors Section:
      | field               | value |
      | PEP                 | Yes   |
      | RCA                 | Yes   |
      | On Other Watch List | Yes   |
      | Sanctioned          | Yes   |
    When I open Alert Management tab on the Alert details screen
    Then I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value                 |
      | Action | Link to Existing Case |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                 |
      | Action       | Link to Existing Case |
      | Performed By | <USER_VALUE>          |
      | To Status    | Linked                |
      | Reason       | Doubt Present         |
    And I log out

    Examples:
      | USER                       | USER_VALUE                       | INITIAL_STATUS | TYPE                               |
      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            | Suspected      | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     | Suspected      | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_supervisor      | FinCEN Supervisor                | Suspected      | WLM - FinCEN                       |
#      | eqh_realtime_supervisor    | RealTime Supervisor              | Suspected      | WLM - Realtime                     |
#      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          | Suspected      | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   | Suspected      | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_investigator    | FinCEN Investigator              | Suspected      | WLM - FinCEN                       |
#      | eqh_realtime_investigator  | RealTime Investigator            | Suspected      | WLM - Realtime                     |
#      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        | Suspected      | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center | Suspected      | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_service         | FinCEN Service Center            | Suspected      | WLM - FinCEN                       |
#      | eqh_realtime_service       | RealTime Service Center          | Suspected      | WLM - Realtime                     |
#      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            | Reopened       | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     | Reopened       | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_supervisor      | FinCEN Supervisor                | Reopened       | WLM - FinCEN                       |
#      | eqh_realtime_supervisor    | RealTime Supervisor              | Reopened       | WLM - Realtime                     |
#      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          | Reopened       | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   | Reopened       | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_investigator    | FinCEN Investigator              | Reopened       | WLM - FinCEN                       |
#      | eqh_realtime_investigator  | RealTime Investigator            | Reopened       | WLM - Realtime                     |
#      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        | Reopened       | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center | Reopened       | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_service         | FinCEN Service Center            | Reopened       | WLM - FinCEN                       |
#      | eqh_realtime_service       | RealTime Service Center          | Reopened       | WLM - Realtime                     |