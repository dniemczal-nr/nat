#mvn clean verify -Dtags="@WlmCaseWorkflow" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealAxaUs
#@Wlm
#@WlmSingleAction
#@WlmCaseWorkflow
#@WlmCaseWorkflowReopenActionFromClosed
@8052020

@TC467137
Feature: WLM SAN & PEP Case Workflow Reopen Action From Closed
  As a WLM Supervisor , WLM Investigator
  I want to be able to reopen case that is on status Closed

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Reopen, assert reason dropdown;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field     | value  |
      | Case Name | %t%    |
      | Status    | Closed |
    And I select first case link on All Cases page
    And I select key action "Re-Open" on WLM Case Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Additional Information Received From Other Source |
      | Additional Information Received From Business     |
      | Additional Alert                                  |
      | Other                                             |
    And I log out

    Examples:
      | USER                      | USER_VALUE                     |
     #Investigators users
      | eqh_nonmdm_abs_inv        | NonMDM ABS Investigator        |
      | eqh_nonmdm_onboard_inv    | NonMDM Onboarding Investigator |
      | eqh_fincen_investigator   | FinCEN Investigator            |
      | eqh_realtime_investigator | RealTime Investigator          |
    #Supervisor users
      | eqh_nonmdm_abs_sup        | NonMDM ABS Supervisor          |
      | eqh_nonmdm_onboard_sup    | NonMDM Onboarding Supervisor   |
      | eqh_fincen_supervisor     | FinCEN Supervisor              |
      | eqh_realtime_supervisor   | RealTime Supervisor            |

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Reopen;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field     | value  |
      | Case Name | %t%    |
      | Status    | Closed |
    And I select first case link on All Cases page
    And I select key action "Re-Open" on WLM Case Details Page
    When I select Reason "Additional Alert" and default Comment on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then Success prompt is visible on Any Page
    And I assert that status of the case is "Under Investigation" on WLM Case Details page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value |
      | Action | Re-Open |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field        | value               |
      | Action       | Re-Open             |
      | Comment      | AutoTest            |
      | Performed By | <USER_VALUE>        |
      | From Status  | Closed             |
      | To Status    | Under Investigation |
      | Reason       | Additional Alert    |
    And I log out

    Examples:
      | USER                      | USER_VALUE                     |
     #Investigators users
      | eqh_nonmdm_abs_inv        | NonMDM ABS Investigator        |
      | eqh_nonmdm_onboard_inv    | NonMDM Onboarding Investigator |
      | eqh_fincen_investigator   | FinCEN Investigator            |
      | eqh_realtime_investigator | RealTime Investigator          |
    #Supervisor users
      | eqh_nonmdm_abs_sup        | NonMDM ABS Supervisor          |
      | eqh_nonmdm_onboard_sup    | NonMDM Onboarding Supervisor   |
      | eqh_fincen_supervisor     | FinCEN Supervisor              |
      | eqh_realtime_supervisor   | RealTime Supervisor            |
