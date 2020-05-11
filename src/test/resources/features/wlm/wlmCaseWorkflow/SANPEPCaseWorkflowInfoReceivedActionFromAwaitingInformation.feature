#mvn clean verify -Dtags="@WlmCaseWorkflowInfoReceivedActionFromAwaitingInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmCaseWorkflow
@WlmCaseWorkflowInfoReceivedActionFromAwaitingInformation

@TC467132
Feature: WLM SAN & PEP Case Workflow Info Received Action From Awaiting Information
  As a users described in outline
  I want to be able to act Info Received case that is on status Awaiting Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Info Received,;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field     | value               |
      | Case Name | %t%                 |
      | Status    | Under Investigation |
    And I select first case link on All Cases page
    And I select key action "Request Info" on WLM Case Details Page
    And I select Reason "Further Information Required" and default Comment on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    And Success prompt is visible on Any Page
    And I log out
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field     | value                |
      | Case Name | %t%                  |
      | Status    | Awaiting Information |
    And I select first case link on All Cases page
    And I select key action "Info Received" on WLM Case Details Page
    When I select Reason "Information Received" and default Comment on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then Success prompt is visible on Any Page
    And I assert that status of the case is "Under Investigation" on WLM Case Details page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value         |
      | Action | Info Received |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field        | value                |
      | Action       | Info Received        |
      | Comment      | AutoTest             |
      | Performed By | <USER_VALUE>         |
      | From Status  | Awaiting Information |
      | To Status    | Under Investigation  |
      | Reason       | Information Received |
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
