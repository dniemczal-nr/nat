@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows_02
  #  DEL-07 Chapter: 3.3.3.2
  # Can be done by TF L2 FIUAC HO Maker,TF L2 FIUAC HO Checker, TF QA Team
Feature: 05 TF Case HO Workflows - 02 - Assign a TF Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can assign a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | <status>              |
      | Date From     | 01/05/2009            |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I select key action type: "<value>"
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    When I click on Audit button on Case Details Page
    Then I assert that Case status is "<status>" on Case Details Page
    And I assert that Case is Assigned to "<assignToUser>" on Case Details Page
    And I assert that Case is Assigned by "<currentUser>" on Case Details Page
    And I assert that case "<value>" action record is present in the Audit Log on Case Log page
    And I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Action                     | Assign                 |
      | Comment                    | Test comment           |
      | Performed By               | <currentUser>          |
      | From Status                | <status>               |
      | To Status                  | <status>               |
      | Reason                     | <reason>               |

    Examples:
      | user                            | status                 | assignToUser                      | reason                           | currentUser                     | value |
      | 0101800_tf_l2_fiuac_ho_maker    | Under Investigation L2 | 0101800TF L2 FIUAC HO Checker     | Case Officer absent              | 0101800TF L2 FIUAC HO Maker     | Assign|
      | 0101800_tf_l2_fiuac_ho_checker  | Pending RFI            | 0101800TF L2 FIUAC HO Maker       | Case officer left                | 0101800TF L2 FIUAC HO Checker   | Assign|
      | 0101800_tf_qa_team              | Block Proposed L2 (M)  | 0101800TF L2 FIUAC HO Maker       | Case officer return from absence | 0101800TF QA Team               | Assign|
      | 0101800_tf_qa_team              | Release Proposed L2 (M)| 0101800TF L2 FIUAC HO Checker     | Change in responsibility         | 0101800TF QA Team               | Assign|
      | 0101800_tf_l2_fiuac_ho_maker    | Block Investigation L2 | 0101800TF QA Team                 | Case officer left                | 0101800TF L2 FIUAC HO Maker     | Assign|
      | 0101800_tf_l2_fiuac_ho_checker  | Case QA                | 0101800TF QA Team                 | Case Officer absent              | 0101800TF L2 FIUAC HO Checker   | Assign|


  Scenario Outline: Checking if the user with insufficient permissions cannot assign a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | <status>              |
      | Date From     | 01/05/2009            |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Assign" action is absent or not clickable

    Examples:
      | user                                 | status                              |
     # | 0101800_tf_l1_analyst_maker          | Under Investigation L2              |
      #| 0101800_tf_l1_analyst_checker        | Pending RFI                         |
     # | 0101800_tf_l1_supervisor             | Block Proposed L2 (M)               |
      | tf_governance_2                      | Release Proposed L2 (M)             |
      | 0101800_tf_compliance_audit          | Under Investigation L2              |
      | 0101800_tf_competence_center_manager | Case QA                             |
     # | tf_first_level_control               | Under Investigation L2              |
      | tf_second_level_control              | Pending RFI                         |
      | tf_third_level_control               | Block Proposed L2 (M)               |
      #| isp_am                               | Release Proposed L2 (M)             |
     # | me_approver                          | Block Investigation L2              |
     # | me_creator                           | Case QA                             |
      #| 0100788_tf_l2_local_analyst_maker                  |
      #| 0100797_tf_l2_local_aml_officer_checker            |
      #| 00035_tf_l1_local_aml_officer_maker                |
     #| tf_l1_local_aml_officer_checker                     |
    # | tf_l3_aml_function                                  |
             # https://netreveal.atlassian.net/browse/ISPWLMGEP-2933
