#mvn clean verify -Dtags="@WlmCaseWorkflowCloseActionFromUnderInvestigation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmCaseWorkflow
@WlmCaseWorkflowCloseActionFromUnderInvestigation

@TC467131
Feature: WLM SAN & PEP Case Workflow Close Action From Under Investigation
  As a users described in outline
  I want to be able to close case that is on status under investigation

  Background:
    Given I open NetReveal Environment

  @TC467131reasonDropdownTest
  Scenario Outline: WLM SAN & PEP Case Workflow Action=Close, assert reason dropdown;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field     | value               |
      | Case Name | %t%                 |
      | Status    | Under Investigation |
    And I select first case link on All Cases page
    And I select key action "Close" on WLM Case Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Client Identified                   |
      | Client Not Identified               |
      | Destination Of Funds Identified     |
      | Destination of funds not identified |
      | Economic Justification              |
      | No economic justification           |
      | Origin of Funds Identified          |
      | Origin of funds not identified      |
      | Other                               |
      | Recipient Identified                |
      | Recipient not Identified            |
      | Schema Identified                   |
      | Schema Not Identified               |
    And I log out

    Examples:
      | USER                      |
     #Investigators users
      | eqh_nonmdm_abs_inv        |


  Scenario Outline: WLM SAN & PEP Case Workflow Action=Close,;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field     | value               |
      | Case Name | %t%                 |
      | Status    | Under Investigation |
    And I select first case link on All Cases page
    And I select key action "Close" on WLM Case Details Page
    When I select Reason "Other" and default Comment on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then Success prompt is visible on Any Page
    And I assert that status of the case is "Closed" on WLM Case Details page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value |
      | Action | Close |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field        | value               |
      | Action       | Close               |
      | Comment      | AutoTest            |
      | Performed By | <USER_VALUE>        |
      | From Status  | Under Investigation |
      | To Status    | Closed              |
      | Reason       | Other               |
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
