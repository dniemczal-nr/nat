#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_03 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_03
  #  DEL-07 Chapter: 2.6.3.3
  # Can be done by NM L2 FIUAC HO, NM L3 AML Officer, NM QA Team
Feature: 05 SP Case IC Workflows - 03 - Assign S&P Cases functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user "<userLogin>" with permissions can Assign Cases (mass action)
    When I log into NetReveal as "<userLogin>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <status>        |
      | Date From     | 01/05/2009      |
    And I select first available Case checkbox on all Cases Page
    And I assign case to user "<assignToUserName>" (mass action) with reason "<reason>" on All Cases Page
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that Case status is "<status>" on Case Details Page
    And I assert that WLM Case Reason value is: "<reason>"
    And I assert that Case is Assigned to "<assignToUserName>" on Case Details Page
    And I assert that Case is Assigned by "<loggedUserName>" on Case Details Page

    Examples:
      | userLogin                   | loggedUserName                | status                 | assignToUserName              | reason                           |
      | 0100871_nm_l2_fiuac_ho_1    | 0100871_NM_L2_FIUAC_HO_1_n    | Under Investigation L2 | 0100871_NM_L2_FIUAC_HO_2_n    | Case Officer absent              |
      | 0100871_nm_l3_aml_officer_1 | 0100871_NM_L3_AML_Officer_1_n | Pending RFI            | 0100871_NM_L3_AML_Officer_2_n | Case officer left                |
      | 0100871_nm_qa_team_1        | 0100871_NM_QA_Team_1_n        | Block Proposed L2      | 0100871_NM_QA_Team_2_n        | Case officer return from absence |
      | 0100871_nm_l2_fiuac_ho_1    | 0100871_NM_L2_FIUAC_HO_1_n    | Block Investigation L3 | 0100871_NM_L2_FIUAC_HO_2_n    | Change in responsibility         |
      | 0100871_nm_l2_fiuac_ho_1    | 0100871_NM_L2_FIUAC_HO_1_n    | Case QA                | 0100871_NM_L2_FIUAC_HO_2_n    | Case officer left                |
      | 0100871_nm_l2_fiuac_ho_1    | 0100871_NM_L2_FIUAC_HO_1_n    | To Be Escalated To L3  | 0100871_NM_L2_FIUAC_HO_2_n    | Case officer return from absence |
      | 0100871_nm_l2_fiuac_ho_1    | 0100871_NM_L2_FIUAC_HO_1_n    | Under Investigation L3 | 0100871_NM_L2_FIUAC_HO_2_n    | Change in responsibility         |






