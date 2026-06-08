#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_08
    # DEL-07 Chapter: 3.8.3.14
   # Can be done by NM L1 Analyst Maker and TF QA Team
Feature: 05 TF Alert HO Workflows - 09 - Assign (no status change) on any active TF WU alert (key action)

  Background:
    Given I open NetReveal Environment
  Scenario Outline: Checking if user with relevant permissions can Assign any active TF WU alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Active          |
      | Status          | <fromStatus>    |
      | Type/Sub-Type   | Western Union   |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page TF without remembering the alert ID
    And I search for "0101800TF L2 FIUAC HO Checker" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Investigation Needed |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "<toStatus>"
    And I assert TF alert is last updated by "<updatedBy>"
    And I assert TF alert is assigned to "0101800TF L2 FIUAC HO Checker"
    And I assert audit log contains the following entries
      | Test comment                |
      | Assign                      |
      | <updatedBy>                 |
      | <fromStatus>                |
      | <toStatus>                  |
      | Investigation Needed        |

    Examples:
      | user                            | fromStatus                | toStatus   | updatedBy                  |
      | 0101800_tf_l1_analyst_maker     | New                       | Assigned   | 0101800TF L1 Analyst Maker |
      | 0101800_tf_l1_analyst_maker     | Assigned                  | Assigned   | 0101800TF L1 Analyst Maker |
      | 0101800_tf_l1_analyst_maker     | QA Review                 | QA Review  | 0101800TF L1 Analyst Maker |
      | 0101800_tf_l1_analyst_maker     | Pending RFI               | Pending RFI| 0101800TF L1 Analyst Maker |
      | 0101800_tf_qa_team              | Assigned                  | Assigned   | 0101800TF QA Team          |
      | 0101800_tf_qa_team              | QA Review                 | QA Review  | 0101800TF QA Team          |
      | 0101800_tf_qa_team              | Pending RFI               | Pending RFI| 0101800TF QA Team          |

  Scenario Outline: Checking if user with enough permissions cannot perform Assign on an inactive Western Union TF Alert (initial status test, negative)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Inactive        |
      | Status          | <status>        |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Assign" action is absent or not clickable


    Examples:
      | user                            | status                |
      | 0101800_tf_l1_analyst_maker     | Released (ME)         |
      | 0101800_tf_l1_analyst_maker     | Blocked L1            |
      | 0101800_tf_l1_analyst_maker     | Released L1           |

  Scenario Outline: Checking if user without enough permissions cannot perform Assign on active alerts (permission test, negative)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Active          |
      | Status          | <status>        |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Assign" action is absent or not clickable

    Examples:
      | user                                               | status      |
      | 0101800_tf_l1_analyst_checker_1                    | Assigned    |
      | 0101800_tf_l1_supervisor_1                         | QA Review   |
      | tf_second_level_control                            | New         |
      | tf_third_level_control                             | QA Review   |
      | tf_governance_2                                    | Pending RFI |
      | 0101800_tf_compliance_audit                        | QA Review   |
      | 0101800_tf_competence_center_manager               | Assigned    |



