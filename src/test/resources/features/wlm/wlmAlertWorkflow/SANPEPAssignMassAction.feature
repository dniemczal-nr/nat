#mvn clean verify -Dtags="@TC467172" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmMassAction
@WlmAlertWorkflow
@WlmAlertWorkflowAssign

Feature: WLM SAN & PEP Alert Workflow Assign Mass Action
  As a WLM User
  I want to be able to perform the Mass workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467172
  Scenario Outline: WLM SAN & PEP Alert Workflow Mass Action=ASSIGN; TC-467172
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | Batch      |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I open Watch list Manager View on all Alerts Page
    And I checked "2" checkbox of the first record listed in Search results on All Alerts Page
    And I open "Sanctions & PEP" Mass Action window on All Alert Page
    And I provide all fields for Mass Action on All Alerts page:
      | field   | value                              |
      | Action  | Assign                             |
      | Reason  | Other                              |
      | Comment | Custom comment for automated tests |
    Then I assert that Reason dropdown has at least following options on Select Reason and Comment page:
      | Alert ready for treatment |
      | Other                     |
      | Reassign in absence       |
    When I click button with role button and text "Save"
    And I search and select user "<USER_VALUE>" on Assign Alert workflow
    And I click button with role button and text "Save"
    Then Success prompt is visible on Any Page
    #first alert verification
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container
    And I open first available alert
    And I open Alert Management tab on the Alert details screen
    Then I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    And I assert that status of the alert is "New" on WLM Alert Details page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value  |
      | Action | Assign |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value        |
      | Action       | Assign       |
      | Performed By | <USER_VALUE> |
      | From Status  | New          |
      | To Status    | New          |
      | Reason       | Other        |
    And I assert that status did not changed on Audit Log Page
    And I log out
    #second alert verification
    Given I open NetReveal Environment
    And I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container
    Then I open first available alert
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    Then I assert that status of the alert is "New" on WLM Alert Details page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value  |
      | Action | Assign |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value        |
      | Action       | Assign       |
      | Performed By | <USER_VALUE> |
      | Reason       | Other        |
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER                       | USER_VALUE                       | TYPE                               |
      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_supervisor      | FinCEN Supervisor                | WLM - FinCEN                       |
#      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_investigator    | FinCEN Investigator              | WLM - FinCEN                       |
#      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_service         | FinCEN Service Center            | WLM - FinCEN                       |
#      | eqh_realtime_investigator  | RealTime Investigator            | WLM - Realtime                     |
#      | eqh_realtime_supervisor    | RealTime Supervisor              | WLM - Realtime                     |
#      | eqh_realtime_service       | RealTime Service Center          | WLM - Realtime                     |