
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_03_MoneyTransfer_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_03_MoneyTransfer_AlertWorkflows_08
    # DEL-07 Chapter: 3.8.3.14
  # Can be done by NM L1 Analyst Maker
Feature: 05 TF Alert HO Workflows - 08 - Assign (no status change) on any active TF MoneyTransfer alert (key action)

  Background:
    Given I open NetReveal Environment
  Scenario Outline: Checking if user with relevant permissions can Assign any active TF MoneyTransfer alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Active          |
      | Status          | <fromStatus>    |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page TF without remembering the alert ID
    And I search for "0101800TF L2 FIUAC HO Checker" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Investigation Needed |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Assigned"
    And I assert TF alert is last updated by "0101800TF L1 Analyst Maker"
    And I assert TF alert is assigned to "0101800TF L2 FIUAC HO Checker"
    And I assert audit log contains the following entries
      | Test comment                |
      | Assign                      |
      | 0101800TF L1 Analyst Maker  |
      | <fromStatus>                |
      | <toStatus>                  |
      | Investigation Needed        |

    Examples:
      | user                            | fromStatus                | toStatus   |
      | 0101800_tf_l1_analyst_maker     | New                       | Assigned   |
      | 0101800_tf_l1_analyst_maker     | Assigned                  | Assigned   |
      | 0101800_tf_l1_analyst_maker     | QA Review                 | QA Review  |
      | 0101800_tf_l1_analyst_maker     | Pending RFI               | Pending RFI|


