@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows_14
  #  DEL-07 Chapter: 3.3.3.14
  # Can be done by TF L2 FIUAC HO Checker
Feature: 05 TF Case HO Workflows - 14 - Investigate L2 a TF Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can investigate l2 a case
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
    Then I assert that Case status is "Block Investigation L2" on Case Details Page
   #  And I assert that Case is Assigned to "<assignToUser>" on Case Details Page
    # And I assert that Case is Assigned by "<currentUser>" on Case Details Page
    And I assert that case "<value>" action record is present in the Audit Log on Case Log page
    And I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Action                     | Investigate L2         |
      | Comment                    | Test comment           |
      | Performed By               | <performedBy>          |
      | From Status                | <status>               |
      | To Status                  | Block Investigation L2 |
      | Reason                     | <reason>               |


    Examples:
      | user                               | status                   | assignToUser                      | reason             | currentUser                     | performedBy                   | value             |
      | 0101800_tf_l2_fiuac_ho_checker     | Block Proposed L2 (M)    | 0101800_tf_l2_fiuac_ho_maker      | Suspected Match    | 0101800_tf_l2_fiuac_ho_checker  | 0101800TF L2 FIUAC HO Checker | Investigate L2    |


  Scenario Outline: Checking if the user with insufficient permissions cannot investigate l2 a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Block Proposed L2 (M) |
      | Date From     | 01/05/2009            |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Investigate L2" action is absent or not clickable

    Examples:
      | user                                               |
     # | 0101800_tf_l1_analyst_maker                        |
      #| 0101800_tf_l1_analyst_checker                      |
      #| 0101800_tf_l1_supervisor                           |
      | 0101800_tf_qa_team                                 |
     #| 0100788_tf_l2_local_analyst_maker                  |
      #| 0100797_tf_l2_local_aml_officer_checker           |
      #| 00035_tf_l1_local_aml_officer_maker               |
     #| tf_l1_local_aml_officer_checker                    |
    # | tf_l3_aml_function                                 |
             # https://netreveal.atlassian.net/browse/ISPWLMGEP-2933
      #| tf_first_level_control                              |
      | tf_second_level_control                             |
      | tf_third_level_control                              |
      | tf_governance_2                                     |
      | 0101800_tf_compliance_audit                         |
      | 0101800_tf_competence_center_manager                |
      | 0101800_tf_l2_fiuac_ho_maker                        |
      #| isp_am                                              |
      #| me_approver                                         |
      #| me_creator                                          |
