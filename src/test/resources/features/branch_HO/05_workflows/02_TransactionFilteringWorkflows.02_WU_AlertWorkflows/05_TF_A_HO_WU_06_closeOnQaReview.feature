#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_06 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_06
    # DEL-07 Chapter: 3.8.3.9
  # Can be done by TF QA Team
Feature: 05 TF WU Alert Workflows - 06 - Close on QA Review TF WU alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Testing Close on QA Review TF alert as admin (permissionless)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Type/Sub-Type   | Western Union          |
      | Alert ID        | WWR%                   |
      | Active/Inactive | Active                 |
      | Status          | QA Review              |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Close" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Investigation Complete  |
      | Other                   |
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Released L1"
    And I assert that "QA Review" action is absent or not clickable
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment            |
      | Close                   |
      | System User             |
      | QA Review               |
      | Released L1             |
      | <reason>                |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      |user   | reason                                  |
      |admin  | Investigation Complete                  |
      |admin  | Other                                   |

  Scenario Outline: Testing Close action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Type/Sub-Type   | Western Union          |
      | Alert ID        | WWR%                   |
      | Active/Inactive | Active                 |
      | Status          | QA Review              |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Close" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Investigation Complete  |
      | Other                   |
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Released L1"
    And I assert TF alert is last updated by "0101800TF QA Team"
    And I assert audit log contains the following entries
      | Test comment            |
      | Close                   |
      | 0100871TF QA Team       |
      | QA Review               |
      | Released L1             |
      | <reason>                |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      |user                | reason                                  |
      |0101800_tf_qa_team  | Investigation Complete                  |
      |0101800_tf_qa_team  | Other                                   |

  Scenario Outline: Checking if user without enough permissions cannot perform alert Close on a QA Review TF WU Alert (permission test, negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Type/Sub-Type   | Western Union          |
      | Alert ID        | WWR%                   |
      | Active/Inactive | Active                 |
      | Status          | QA Review              |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Close" action is absent or not clickable

    Examples:
      | user                                               |
      | 0101800_tf_l1_analyst_checker_1                    |
      | 0101800_tf_l1_supervisor_1                         |
      | tf_second_level_control                            |
      | tf_third_level_control                             |
      | tf_governance_2                                    |
      | 0101800_tf_compliance_audit                        |
      | 0101800_tf_l1_analyst_maker                        |
      | 0101800_tf_competence_center_manager               |
