#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_02
  #  DEL-07 Chapter: 2.6.3.2
  # Can be done by NM L2 FIUAC HO, NM L3 AML Officer, NM QA Team
Feature: 05 SP Case IC Workflows - 02 - Assign a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can assign a case
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <status>        |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I select key action type: "Assign"
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "<status>" on Case Details Page
    And I assert that WLM Case Reason value is: "<reason>"
    And I assert that Case is Assigned to "<assignToUser>" on Case Details Page
    And I assert that Case is Assigned by "<currentUser>" on Case Details Page

    Examples:
      | user                        | status                 | assignToUser                | reason                           | currentUser                 |
      | 0100871_nm_l2_fiuac_ho_1    | Under Investigation L2 | 0100871_nm_l2_fiuac_ho_2    | Case Officer absent              | 0100871_nm_l2_fiuac_ho_1    |
      | 0100871_nm_l3_aml_officer_1 | Pending RFI            | 0100871_nm_l3_aml_officer_2 | Case officer left                | 0100871_nm_l3_aml_officer_1 |
      | 0100871_nm_qa_team_1        | Stop Proposed L2      | 0100871_nm_qa_team_2        | Case officer return from absence | 0100871_nm_qa_team_1        |
      | 0100871_nm_l2_fiuac_ho_1    | Stop Investigation L3 | 0100871_nm_l2_fiuac_ho_2    | Change in responsibility         | 0100871_nm_l2_fiuac_ho_1    |
      | 0100871_nm_l2_fiuac_ho_1    | Case QA                | 0100871_nm_l2_fiuac_ho_2    | Case officer left                | 0100871_nm_l2_fiuac_ho_1    |
      | 0100871_nm_l2_fiuac_ho_1    | To Be Escalated To L3  | 0100871_nm_l2_fiuac_ho_2    | Case officer return from absence | 0100871_nm_l2_fiuac_ho_1    |
      | 0100871_nm_l2_fiuac_ho_1    | Under Investigation L3 | 0100871_nm_l2_fiuac_ho_2    | Change in responsibility         | 0100871_nm_l2_fiuac_ho_1    |


  Scenario Outline: Checking if the user with insufficient permissions cannot assign a case
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <status>        |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Assign" action is absent or not clickable

    Examples:
      | user                                 | status                 |
      | 0100871_nm_l1_analyst_maker_1        | Under Investigation L2 |
      | 0100871_nm_l1_analyst_maker_1        | Pending RFI            |
      | 0100871_nm_l1_analyst_checker_1      | Stop Proposed L2      |
      | 0100871_nm_l1_supervisor_1           | Stop Investigation L3 |
      | nm_governance_2                      | Case QA                |
      | 0100871_aml_compliance_audit_group_1 | To Be Escalated To L3  |
      |  0100871_nm_l1_analyst_maker_1     | Under Investigation L3 |
      
#      | 0100871_nm_l1_analyst_maker_1   |
#      | 0100871_nm_l1_analyst_checker_1 |
#      | 0100871_nm_l1_supervisor_1      |
#      | nm_governance_2                 |
#      | 0100871_aml_com_audit_group_1   |
#      
#      | 0100871_nm_l2_fiuac_ho_1        |
#      | 0100871_nm_l3_aml_officer_1     |
#      | 0100871_nm_qa_team_1            |

