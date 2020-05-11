#mvn clean verify -Dtags="@TC467166" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowDisprove

Feature: WLM SAN & PEP Alert Workflow Disprove Action from Awaiting Information
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467166
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=DISPROVE; TC-467166 from Awaiting Information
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
    And I open first available alert with number of matches "1"
    And I take note of the Reason of Match & Watchlist Entry ID in All Matches section for verification
    And I select key action "Disprove" on Alert Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Match Disproved and Excluded |
    When I take note of the Exclusion List for verification
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "Disproved" on WLM Alert Details page
    When I open Alert Management tab on the Alert details screen
    Then I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
      | Closed on       |
    And I verify in All Matches section that All Matches has Excluded value "Yes"
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value    |
      | Action | Disprove |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                        |
      | Action       | Disprove                     |
      | Performed By | <USER_VALUE>                 |
      | To Status    | Disproved                    |
      | Reason       | Match Disproved and Excluded |
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I verify that the Excluded Match is added into List Data section of the Exclusion List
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