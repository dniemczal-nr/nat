#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_02
  #  DEL-07 Chapter: 2.6.3.2
  # Can be done by NM L2 FIUAC HO, NM L3 AML Officer, NM QA Team
Feature: 05 SP Case IC Workflows - 02 - Assign a S&P Case functionality

  Background:
    Given I open NetReveal Environment
    And I get and store NetReveal users data from DB

  Scenario Outline: Checking if user "<userLogin>" can perform 'Assign' action
    When I log into NetReveal as "<userLogin>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <status>        |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I click key action type: "Assign" on Case Details Page
    And I search for "<assignToUserLogin>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "<status>" on Case Details Page
    And I assert that Case is Assigned to "<assignToUserLogin>" on Case Details Page
    And I assert that Case is Assigned by "<userLogin>" on Case Details Page
    When I click on Audit button on Case Details Page
    And I fill DateFrom filter field with datetime from 1 minute before for user "<userLogin>" to gather newest log entry on Case Details Page
    And I store all entries from Audit Logs on WLM Case Details Page
    Then I assert that there is Audit Logs entry that contains following columns values on Case Details Page:
      | field       | value        |
      | From Status | <status>     |
      | To Status   | <status>     |
      | Reason      | <reason>     |

    Examples:
      | userLogin                   | status                 | assignToUserLogin           | reason                           |
      | 0100871_nm_l2_fiuac_ho_1    | Under Investigation L2 | 0100871_nm_l2_fiuac_ho_2    | Case Officer absent              |
      | 0100871_nm_l3_aml_officer_1 | Pending RFI            | 0100871_nm_l3_aml_officer_2 | Case officer left                |
      | 0100871_nm_qa_team_1        | Block Proposed L2      | 0100871_nm_qa_team_2        | Case officer return from absence |
      | 0100871_nm_l2_fiuac_ho_1    | Block Investigation L3 | 0100871_nm_l2_fiuac_ho_2    | Change in responsibility         |
      | 0100871_nm_l2_fiuac_ho_1    | Case QA                | 0100871_nm_l2_fiuac_ho_2    | Case officer left                |
      | 0100871_nm_l2_fiuac_ho_1    | To Be Escalated To L3  | 0100871_nm_l2_fiuac_ho_2    | Case officer return from absence |
      | 0100871_nm_l2_fiuac_ho_1    | Under Investigation L3 | 0100871_nm_l2_fiuac_ho_2    | Change in responsibility         |


  Scenario Outline: Checking if user "<user>" cannot perform 'Assign' action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <status>        |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Assign" action is absent or not clickable on Case Details Page

    Examples:
      | user                          | status                |
      | nm_governance_2               | Case QA               |
      | 0100871_aml_com_audit_group_1 | To Be Escalated To L3 |