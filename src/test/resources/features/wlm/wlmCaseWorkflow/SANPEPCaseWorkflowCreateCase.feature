#mvn clean verify -Dtags="@TC467130" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmCaseWorkflow
@WlmCaseWorkflowCreateCase
@TC467130
@8052020

  
Feature: WLM SAN & PEP Case Workflow Create Case Action
  As a users described in outline
  I want to be able to create case via My Cases --> Create Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Create Case;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "My Work->My Cases->Create Case"
    And I provide data and execute Create New Case workflow:
      | field                  | value           |
      | Name                   | AutoTest        |
      | Description            | AutoTest        |
      | Type/Sub-Type          | <TYPE/SUB-TYPE> |
      | Organization Unit      | AXA-US          |
      | Alternative Identifier | TestingCase     |
    And I provide data and execute Create New Case workflow next Page:
      | field       | value                         |
      | Due Date    | 01/10/2022                    |
    Then Success prompt is visible on Any Page
    And I assert that status of the case is "Under Investigation" on WLM Case Details page
    And I assert that assignee of the case is "<USER_VALUE>" on WLM Case Details page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value       |
      | Action | Create Case |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field        | value                         |
      | Action       | Create Case                   |
      | Comment      | Creating Case                 |
      | Performed By | <USER_VALUE>                  |
      | From Status  | No Status                     |
      | To Status    | Under Investigation           |
      | Reason       | Further Investigation on Case |
    And I log out

    Examples:
      | USER                      | USER_VALUE                     | TYPE/SUB-TYPE                      |
     #Investigators users
      | eqh_nonmdm_abs_inv        | NonMDM ABS Investigator        | WLM ABS-Customers-Employees-NonMDM |
      | eqh_nonmdm_onboard_inv    | NonMDM Onboarding Investigator | WLM NonMDM-EQH-Network-Onboarding  |
      | eqh_fincen_investigator   | FinCEN Investigator            | WLM - FinCEN                       |
      | eqh_realtime_investigator | RealTime Investigator          | WLM - Realtime                     |
    #Supervisor users
      | eqh_nonmdm_abs_sup        | NonMDM ABS Supervisor          | WLM ABS-Customers-Employees-NonMDM |
      | eqh_nonmdm_onboard_sup    | NonMDM Onboarding Supervisor   | WLM NonMDM-EQH-Network-Onboarding  |
      | eqh_fincen_supervisor     | FinCEN Supervisor              | WLM - FinCEN                       |
      | eqh_realtime_supervisor   | RealTime Supervisor            | WLM - Realtime                     |


