
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFiltering_02_CaseWorkflows_01
  #  DEL-07 Chapter: 3.3.3.1
  # Can be done by TF L2 FIUAC HO Maker
Feature: 05 TF Case HO Workflows - 01 - Create a TF Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can create a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                |
      | Name              | Create WLM Case Test |
      | Description       | Create Case WLM      |
      | Type/Sub-Type     | Transaction Filtering|
      | Organization Unit | Intesa Sanpaolo      |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation L2" on Case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"

    Examples:
      | user                            |
      | 0101800_tf_l2_fiuac_ho_maker    |