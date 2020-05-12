#mvn clean verify -Dtags="@TC467144" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmCaseWorkflow
@WlmCaseWorkflowUpdateCaseDetails

@TC467144
Feature: WLM SAN & PEP Case Workflow Update Case Details
  As a users described in outline
  I want to be able to update case details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Update Case Details;
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field     | value               |
      | Case Name | %t%                 |
      | Status    | Under Investigation |
    And I select first case link on All Cases page
    And I edit case details on Wlm Case Details Page
    Then Success prompt is visible on Any Page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value     |
      | Action | Edit Case |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field       | value               |
      | Action      | Edit Case           |
      | Comment     | Update Case Details |
      | From Status | Under Investigation |
      | To Status   | Under Investigation |
      | Reason      | Update Required     |
    And I log out

    Examples:
      | USER                      |
     #Investigators users
      | eqh_nonmdm_abs_inv        |
      | eqh_nonmdm_onboard_inv    |
      | eqh_fincen_investigator   |
      | eqh_realtime_investigator |
    #Supervisor users
      | eqh_nonmdm_abs_sup        |
      | eqh_nonmdm_onboard_sup    |
      | eqh_fincen_supervisor     |
      | eqh_realtime_supervisor   |
