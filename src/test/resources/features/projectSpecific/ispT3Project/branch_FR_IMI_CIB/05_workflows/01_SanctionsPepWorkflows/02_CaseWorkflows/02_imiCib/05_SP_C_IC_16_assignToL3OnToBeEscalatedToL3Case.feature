#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_16 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_16
  #  DEL-07 Chapter: 2.6.3.17
  # Can be done by NM L3 AML Officer
Feature: 05 SP Case IC Workflows - 16 - Assign to L3 a S&P Case functionality (on to be escalated to L3)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user "<userLogin>" can perform 'Assign to L3 investigator' action changing status from "<fromStatus>" to "<toStatus>"
    When I log into NetReveal as "<userLogin>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <fromStatus>    |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I click key action type: "Assign to L3 investigator" on Case Details Page
    And I search for "<assignToUserLogin>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "<toStatus>" on Case Details Page
    And I assert that WLM Case Reason value is: "<reason>"
    And I assert that Case is Assigned to "<assignToUserLogin>" on Case Details Page
    And I assert that Case is Assigned by "<userLogin>" on Case Details Page
    When I click on Audit button on Case Details Page
    And I fill DateFrom filter field with datetime from 2 minutes before to gather newest log entry on Case Details Page
    And I store all entries from Audit Logs on WLM Case Details Page
    Then I assert that there is Audit Logs entry that contains following columns values on Case Details Page:
      | field       | value        |
      | From Status | <fromStatus> |
      | To Status   | <toStatus>   |
      | Reason      | <reason>     |

    Examples:
      | userLogin                   | assignToUserLogin           | fromStatus            | toStatus               | reason                            |
      | 0100871_nm_l3_aml_officer_1 | 0100871_nm_l3_aml_officer_2 | To Be Escalated To L3 | Under Investigation L3 | Additional Investigation Required |
      | 0100871_nm_l3_aml_officer_1 | 0100871_nm_l3_aml_officer_2 | To Be Escalated To L3 | Under Investigation L3 | Other                             |


  Scenario Outline: Checking if user "<user>" cannot perform 'Assign to L3 investigator' action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Sanctions & PEP       |
      | Status        | To Be Escalated To L3 |
      | Date From     | 01/05/2009            |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Assign to L3 investigator" action is absent or not clickable on Case Details Page

    Examples:
      | user                          |
      | 0100871_nm_l2_fiuac_ho_1      |
      | nm_governance_2               |
      | 0100871_aml_com_audit_group_1 |
      | 0100871_nm_qa_team_1          |