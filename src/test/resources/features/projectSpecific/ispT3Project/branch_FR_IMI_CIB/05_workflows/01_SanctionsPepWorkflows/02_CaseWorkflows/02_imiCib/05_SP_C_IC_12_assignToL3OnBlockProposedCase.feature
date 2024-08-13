#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_12 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_12
  #  DEL-07 Chapter: 2.6.3.13
  # Can be done by NM L3 AML Officer
Feature: 05 SP Case IC Workflows - 12 - Assign to L3 a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user "<userLogin>" with permissions can assign to L3 a case
    When I log into NetReveal as "<userLogin>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value             |
      | Type/Sub-Type | Sanctions & PEP   |
      | Status        | Block Proposed L2 |
      | Date From     | 01/05/2009        |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I select key action type: "Propose Block L3"
    And I search for "<assignToUserName>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "Block Investigation L3" on Case Details Page
    And I assert that WLM Case Reason value is: "<reason>"
    And I assert that Case is Assigned to "<assignToUserName>" on Case Details Page
    And I assert that Case is Assigned by "<loggedUserName>" on Case Details Page

    Examples:
      | userLogin                   | loggedUserName                | assignToUserName              | reason          |
      | 0100871_nm_l3_aml_officer_1 | 0100871_NM_L3_AML_Officer_1_n | 0100871_NM_L3_AML_Officer_2_n | Suspected Match |

  Scenario Outline: Checking if user "<user>" with INSUFFICIENT permissions cannot assign a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value             |
      | Type/Sub-Type | Sanctions & PEP   |
      | Status        | Block Proposed L2 |
      | Date From     | 01/05/2009        |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Propose Block L3" action is absent or not clickable

    Examples:
      | user                            | fromStatus | toStatus |
      | 0100871_nm_l1_analyst_maker_1   | fromStatus | toStatus |
      | 0100871_nm_l1_analyst_checker_1 | fromStatus | toStatus |
      | 0100871_nm_l1_supervisor_1      | fromStatus | toStatus |
      | 0100871_nm_l2_fiuac_ho_1        | fromStatus | toStatus |
      | nm_governance_2                 | fromStatus | toStatus |
      | 0100871_aml_com_audit_group_1   | fromStatus | toStatus |
      | 0100871_nm_qa_team_1            | fromStatus | toStatus |
      | 0100871_nm_exclusion_approver_1 | fromStatus | toStatus |
