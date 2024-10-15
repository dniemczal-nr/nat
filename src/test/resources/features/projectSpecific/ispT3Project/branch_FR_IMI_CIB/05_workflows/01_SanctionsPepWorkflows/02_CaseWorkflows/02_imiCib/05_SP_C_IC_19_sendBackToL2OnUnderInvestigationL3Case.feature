#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_19 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_19
  #  DEL-07 Chapter: 2.6.3.20
  # Can be done by NM L3 AML Officer
Feature: 05 SP Case IC Workflows - 19 - Send back to L2 a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user "<user>" can perform 'Send back to L2' action changing status from "<fromStatus>" to "<toStatus>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <fromStatus>    |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I click key action type: "Send back to L2" on Case Details Page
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
      | user                        | fromStatus             | toStatus               | reason                                            |
      | 0100871_nm_l3_aml_officer_1 | Under Investigation L3 | Under Investigation L2 | Additional Information Received From Other Source |
      | 0100871_nm_l3_aml_officer_1 | Under Investigation L3 | Under Investigation L2 | Additional Information Received From Business     |
      | 0100871_nm_l3_aml_officer_1 | Under Investigation L3 | Under Investigation L2 | Additional Alert                                  |
      | 0100871_nm_l3_aml_officer_1 | Under Investigation L3 | Under Investigation L2 | Other                                             |


  Scenario Outline: Checking if user "<user>" cannot perform 'Send back to L2' action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                  |
      | Type/Sub-Type | Sanctions & PEP        |
      | Status        | Under Investigation L3 |
      | Date From     | 01/05/2009             |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Send back to L2" action is absent or not clickable on Case Details Page

    Examples:
      | user                          |
      | 0100871_nm_l2_fiuac_ho_1      |
      | nm_governance_2               |
      | 0100871_aml_com_audit_group_1 |
      | 0100871_nm_qa_team_1          |