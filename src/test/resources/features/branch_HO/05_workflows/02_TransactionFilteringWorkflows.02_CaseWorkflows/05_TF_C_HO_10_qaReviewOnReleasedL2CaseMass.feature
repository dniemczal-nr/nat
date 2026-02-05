@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows_10
  #  DEL-07 Chapter: 3.3.3.9
  # Can be done by TF QA Team
Feature: 05 TF Case HO Workflows - 10 - QA Review for a TF Case functionality (mass action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can qa review a case (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Released L2           |
      | Date From     | 01/05/2009            |
    And I fetch and store available open for qa cases from the DB
    And I search for remembered available open for qa case
    And I select first available Case checkbox on all Cases Page
    And I click on Open for QA on All Cases Page(Mass Action)
    And I fill the comment, reason and hit save on Case "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Case QA               |
      | Date From     | 01/05/2009            |
    And I fetch and store the newest flagged case identifier from the DB
    And I click on first Case Name to see Case Details on all Cases Page
    And I assert that linked Alerts status is "Linked" on Alert Details Page
    When I click on Audit button on Case Details Page
    Then I assert that Case status is "Case QA" on Case Details Page
    And I assert that case "<value>" action record is present in the Audit Log on Case Log page
    And I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Action                     | QA Review              |
      | Comment                    | Test comment           |
      | Performed By               | <performedBy>          |
      | From Status                | Released L2            |
      | To Status                  | Case QA                |
      | Reason                     | <reason>               |
          # QA review status in spec!!!!!!!!!!!!!!


    Examples:
      | user                 | reason | performedBy       | value              |
      | 0101800_tf_qa_team   | All    | 0101800TF QA Team | QA Review          |



  Scenario Outline: Checking if the user with insufficient permissions cannot qa review a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Released L2           |
      | Date From     | 01/05/2009            |
    And I select first available Case checkbox on all Cases Page
    Then I click on Open for QA on All Cases Page(Mass Action)
    And  I assert that "Open for QA" action is absent or not clickable

    Examples:
      | user                                               |
      #| 0101800_tf_l1_analyst_maker                        |
     # | 0101800_tf_l1_analyst_checker                      |
     # | 0101800_tf_l1_supervisor                           |
      | 0101800_tf_l2_fiuac_ho_checker                     |
      | 0101800_tf_l2_fiuac_ho_maker                       |
     #| 0100788_tf_l2_local_analyst_maker                  |
      #| 0100797_tf_l2_local_aml_officer_checker           |
      #| 00035_tf_l1_local_aml_officer_maker               |
     #| tf_l1_local_aml_officer_checker                    |
    # | tf_l3_aml_function                                 |
             # https://netreveal.atlassian.net/browse/ISPWLMGEP-2933
    #  | tf_first_level_control                              |
      | tf_second_level_control                             |
      | tf_third_level_control                              |
      | tf_governance_2                                     |
      | 0101800_tf_compliance_audit                         |
      | 0101800_tf_competence_center_manager                |
    #  | isp_am                                              |
    #  | me_approver                                         |
    #  | me_creator                                          |

     







