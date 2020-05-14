#mvn clean verify -Dtags="@TC467164" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowRequestInfo

Feature: WLM SAN & PEP Alert Workflow Request Info Action from Referred
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467164
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=REQUEST INFO; TC-467164 from Referred
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | <SOURCE>   |
      | Active/Inactive | Active     |
      | Status          | Referred   |
    #      | Subject         | Customer               |
    And I open first available alert
    And I select key action "Request Info" on Alert Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Information Required |
    When I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value        |
      | Action | Request Info |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                |
      | Action       | Request Info         |
      | Performed By | <USER_VALUE>         |
      | From Status  | Referred             |
      | To Status    | Awaiting Information |
      | Reason       | Information Required |
    And I log out

    Examples:
      | USER                       | USER_VALUE                       | TYPE                               | SOURCE    |
      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            | WLM ABS-Customers-Employees-NonMDM | Batch     |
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