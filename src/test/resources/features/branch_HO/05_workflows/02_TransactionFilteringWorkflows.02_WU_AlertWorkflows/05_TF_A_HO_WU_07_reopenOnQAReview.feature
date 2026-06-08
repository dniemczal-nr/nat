#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_07 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_07
    # DEL-07 Chapter: 3.8.3.10
  # Can be done by TF QA Team
Feature: 05 TF Alert HO Workflows - 07 - Reopen on a QA Review TF WU alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Reopen a QA Review alert (key action) workflow as a user that has the access to it
    When I log in as "admin" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WWR%                   |
      | Active/Inactive | Active                 |
      | Status          | QA Review              |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Reopen"
    And I verify the reasons available
      | Suspected Match |
    And I fill the comment, reason and hit save on "Suspected Match" and Comment screen
    Then I assert that Alert status is "New"
    And I assert TF alert is last updated by "System User"
    And I assert that last updated alert is not flagged
    And I assert audit log contains the following entries
      | Test comment       |
      | Reopen             |
      | System User        |
      | QA Review          |
      | New                |
      | Suspected Match    |

  Scenario Outline: Checking if user with relevant permissions can Reopen a QA Review Alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WWR%                   |
      | Active/Inactive | Active                 |
      | Status          | QA Review              |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Reopen"
    And I fill the comment, reason and hit save on "Suspected Match" and Comment screen
    Then I assert that Alert status is "New"
    And I assert that last updated alert is not flagged
    And I assert audit log contains the following entries
      | Test comment       |
      | Reopen             |
      | 0101800TF QA Team  |
      | QA Review          |
      | New                |
      | Suspected Match    |


    Examples:
      | user                 |
      | 0101800_tf_qa_team   |

  Scenario Outline: Checking if user without relevant permissions cannot Reopen a QA Review Alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WWR%                   |
      | Active/Inactive | Active                 |
      | Status          | QA Review              |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Reopen" action is absent or not clickable

    Examples:
      | user                                              |
      | 0101800_tf_l1_analyst_checker_1                    |
      | 0101800_tf_l1_supervisor_1                         |
      | tf_second_level_control                            |
      | tf_third_level_control                             |
      | tf_governance_2                                    |
      | 0101800_tf_compliance_audit                        |
      | 0101800_tf_l1_analyst_maker                        |
      | 0101800_tf_competence_center_manager               |
