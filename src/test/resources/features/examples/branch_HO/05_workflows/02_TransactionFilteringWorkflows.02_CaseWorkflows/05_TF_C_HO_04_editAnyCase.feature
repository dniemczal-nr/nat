@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows_04
  #  DEL-07 Chapter: 3.3.3.4
  # Can be done by TF L2 FIUAC HO Maker,TF L2 FIUAC HO Checker
Feature: 05 TF Case IC Workflows - 04 - Edit a TF Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can edit a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | <status>              |
      | Date From     | 01/05/2009            |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that Case status is "<status>" on Case Details Page
    When I edit and save Case Name, Description, Risk, OrgUnit and Alternative Identifier on the Case Details Page with following data:
      | field             | value           |
      | Name              | TF_TC           |
      | Description       | New description |
      | Risk              | High            |
      | Organization Unit | Intesa Sanpaolo |
    And I click on Audit button on Case Details Page
    Then I assert that Case status is "<status>" on Case Details Page
    And I assert that case edition record is present in the Audit Log on Case Log page
    And I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Action                     | Edit Case              |
      | Comment                    | Update Case Details    |
      | Performed By               | <performedBy>          |
      | From Status                | <status>               |
      | To Status                  | <status>               |
      | Reason                     | Update Required        |

    Examples:
      | user                            | status                    | performedBy                   |
      | 0101800_tf_l2_fiuac_ho_maker    | Under Investigation L2    | 0101800TF L2 FIUAC HO Maker   |
      | 0101800_tf_l2_fiuac_ho_maker    | Pending RFI               | 0101800TF L2 FIUAC HO Maker   |
      | 0101800_tf_l2_fiuac_ho_checker  | Block Proposed L2 (M)     | 0101800TF L2 FIUAC HO Checker |
      | 0101800_tf_l2_fiuac_ho_checker  | Release Proposed L2 (M)   | 0101800TF L2 FIUAC HO Checker |
      | 0101800_tf_l2_fiuac_ho_maker    | Block Investigation L2    | 0101800TF L2 FIUAC HO Maker   |
      | 0101800_tf_l2_fiuac_ho_maker    | Case QA                   | 0101800TF L2 FIUAC HO Maker   |






