#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_08
  #  DEL-07 Chapter: 2.6.3.8
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Case IC Workflows - 08 - Release L2 for a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user "<user>" can perform 'Release L2' action changing status from "<fromStatus>" to "<toStatus>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <fromStatus>    |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I click key action type: "Release L2" on Case Details Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "<toStatus>" on Case Details Page
    When I click on Audit button on Case Details Page
    And I fill DateFrom filter field with datetime from 1 minute before for user "<userLogin>" to gather newest log entry on Case Details Page
    And I store all entries from Audit Logs on WLM Case Details Page
    Then I assert that there is Audit Logs entry that contains following columns values on Case Details Page:
      | field       | value        |
      | From Status | <fromStatus> |
      | To Status   | <toStatus>   |
      | Reason      | <reason>     |

    Examples:
      | user                     | fromStatus             | toStatus    | reason                              |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Recipient Not identified            |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Client Not Identified               |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Origin of Funds Not Identified      |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Destination of Funds Not Identified |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | No Economic Justification           |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Schema Not Identified               |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Recipient Identified                |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Client Identified                   |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Origin of Funds Identified          |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Destination of Funds Identified     |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Economic Justification              |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Schema Identified                   |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 | Released L2 | Other                               |


  Scenario Outline: Checking if user "<user>" cannot perform 'Release L2' action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                  |
      | Type/Sub-Type | Sanctions & PEP        |
      | Status        | Under Investigation L2 |
      | Date From     | 01/05/2009             |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Release L2" action is absent or not clickable on Case Details Page

    Examples:
      | user                          |
      | 0100871_nm_l3_aml_officer_1   |
      | nm_governance_2               |
      | 0100871_aml_com_audit_group_1 |
      | 0100871_nm_qa_team_1          |