@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows_03
  #  DEL-07 Chapter: 3.3.3.3
  # Can be done by TF L2 FIUAC HO Maker,TF L2 FIUAC HO Checker, TF QA Team
Feature: 05 TF Case HO Workflows - 03 - Assign TF Cases functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can assign cases (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | <status>              |
      | Date From     | 01/05/2009            |
    And I select first available Case checkbox on all Cases Page
    And I assign case to user "<assignToUser>" (mass action) with reason "<reason>" on All Cases Page
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that Case status is "<status>" on Case Details Page
    And I assert that Case is Assigned to "<assignToUser>" on Case Details Page
    And I assert that Case is Assigned by "<currentUser>" on Case Details Page
    When I click on Audit button on Case Details Page
    Then I assert that case "<value>" action record is present in the Audit Log on Case Log page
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






