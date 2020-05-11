#mvn clean verify -Dtags="@WlmCaseWorkflowAddAsociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmMassAction
@WlmCaseWorkflow
@WlmCaseWorkflowAddAsociatedParty

@TC467137
Feature: WLM SAN & PEP Case Workflow Add Associated Party
  As a users described in outline
  I want to be able to Add Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Add Associated Party;
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field     | value               |
      | Case Name | %t%                 |
      | Status    | Under Investigation |
    And I select first case link on All Cases page
    And I click Subjects button on WLM Case Details Page
    And I click "Other Associated Parties" tab on Wlm Case Details Page
    And I click "Link another Associated Party" button on Wlm Case Details Page
    And I provide and submit a search criteria on Search Subject page:
      | field                 | value    |
      | Associated Party Name | %a%      |
      | Associated Party Type | Personal |
    And I add first matched associated party to current case on Search Subject page
    And Success prompt is visible on Any Page
    And I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value                                                  |
      | Action | Link Associated Party(s) to Current Case (Mass Action) |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field       | value                                                  |
      | Action      | Link Associated Party(s) to Current Case (Mass Action) |
      | From Status | Under Investigation                                    |
      | To Status   | Under Investigation                                    |
      | Reason      | Relationship identified                                |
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
