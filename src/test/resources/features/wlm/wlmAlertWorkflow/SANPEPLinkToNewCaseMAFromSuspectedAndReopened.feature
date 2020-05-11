#mvn clean verify -Dtags="@TC467168" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmMassAction
@WlmAlertWorkflow
@WlmAlertWorkflowLinkToNewCase
@WLMSANPEPAlertWorkflow

Feature: WLM SAN & PEP Alert Workflow Link to New Case Mass Action from Reopen and Suspected
  As a WLM User
  I want to be able to perform the Mass workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467168
  Scenario Outline: WLM SAN & PEP Alert Workflow Mass Action=LINK TO NEW CASE; TC-467168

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
    And I open Watch list Manager View on all Alerts Page
    And I checked "2" checkbox of the first record listed in Search results on All Alerts Page
    And I open "Sanctions & PEP" Mass Action window on All Alert Page
    And I provide all fields for Mass Action on All Alerts page:
      | field   | value                              |
      | Action  | Link to New Case                   |
      | Reason  | Doubt Present                      |
      | Comment | Custom comment for automated tests |
    Then I assert that Reason dropdown has at least following options on Select Reason and Comment page:
      | Doubt Present        |
      | Regrouping of Alerts |
    When I click button with role button and text "Save"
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
    And I provide data and execute Create New Case workflow:
      | field             | value           |
      | Name              | AutoTest        |
      | Description       | AutoTest        |
      | Type/Sub-Type     | Sanctions & PEP |
      | Organization Unit | Europe          |
    And I provide data and execute Create New Case workflow next Page:
      | field    | value      |
      | Due Date | 10/10/2021 |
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
    And I assert that status of the alert is "Linked" on WLM Alert Details page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value            |
      | Action | Link to New Case |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value            |
      | Action       | Link to New Case |
      | Performed By | <USER_VALUE>     |
      | To Status    | Linked           |
      | Reason       | Doubt Present    |
    And I log out
    #second alert verification
    Given I open NetReveal Environment
    And I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container
    And I open first available alert
    And I open Alert Management tab on the Alert details screen
    Then I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    And I assert that status of the alert is "Linked" on WLM Alert Details page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value            |
      | Action | Link to New Case |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value            |
      | Action       | Link to New Case |
      | Performed By | <USER_VALUE>     |
      | To Status    | Linked           |
      | Reason       | Doubt Present    |
    And I log out

    Examples:
      | USER                       | USER_VALUE                       | INITIAL_STATUS | TYPE                               |
      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            | Reopened       | WLM ABS-Customers-Employees-NonMDM |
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
#      | eqh_nonmdm_abs_sup         | NonMDM ABS Supervisor            | Suspected      | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_sup     | NonMDM Onboarding Supervisor     | Suspected      | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_supervisor      | FinCEN Supervisor                | Suspected      | WLM - FinCEN                       |
#      | eqh_realtime_supervisor    | RealTime Supervisor              | Suspected      | WLM - Realtime                     |
#      | eqh_nonmdm_abs_inv         | NonMDM ABS Investigator          | Suspected      | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_inv     | NonMDM Onboarding Investigator   | Suspected      | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_investigator    | FinCEN Investigator              | Suspected      | WLM - FinCEN                       |
#      | eqh_realtime_investigator  | RealTime Investigator            | Reopened       | WLM - Realtime                     |
#      | eqh_nonmdm_abs_service     | NonMDM ABS Service Center        | Suspected      | WLM ABS-Customers-Employees-NonMDM |
#      | eqh_nonmdm_onboard_service | NonMDM Onboarding Service Center | Suspected      | WLM NonMDM-EQH-Network-Onboarding  |
#      | eqh_fincen_service         | FinCEN Service Center            | Suspected      | WLM - FinCEN                       |
#      | eqh_realtime_service       | RealTime Service Center          | Reopened       | WLM - Realtime                     |