#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_10
    # DEL-07 Chapter: 3.8.3.16
  # Can be done by NM L1 Analyst Maker
Feature: 05 TF Alert HO Workflows - 10 - Request Info Sanctions on any active TF WU alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Testing Request Info Sanctions on active alerts with a user with sufficient permissions
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Alert ID          | WWR%                  |
      | Active/Inactive   | Active                |
      | Status            | <status>              |
    And I select the non armament first not locked alert on All Alerts Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select key action "Request Info Sanctions" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Further Information Required |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Pending RFI"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert audit log contains the following entries
      | Test comment                |
      | Request Info Sanctions      |
      | 0101800TF L1 Analyst Maker  |
      | <status>                    |
      | Pending RFI                 |
      | Further Information Required|

    Examples:
      | user                                 | status                 |
      | 0101800_tf_l1_analyst_maker          | New                    |
      | 0101800_tf_l1_analyst_maker          | Assigned               |
      | 0101800_tf_l1_analyst_maker          | QA Review              |

  Scenario Outline: Testing Request Info Sanctions and Info Received on active alerts with a user with sufficient permissions
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Alert ID          | WWR%                  |
      | Active/Inactive   | Active                |
      | Status            | <status>              |
    And I select the non armament first not locked alert on All Alerts Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select key action "Request Info Sanctions" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Further Information Required |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Pending RFI"
    And I select key action "Info Received" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I assert that Alert status is "<status>"

    Examples:
      | user                                 | status                 |
      | 0101800_tf_l1_analyst_maker          | New                    |
      | 0101800_tf_l1_analyst_maker          | Assigned               |
      | 0101800_tf_l1_analyst_maker          | QA Review              |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_05
  Scenario Outline: Checking if user with enough permissions cannot perform Request Information on an inactive TF Alert (initial status test, negative)
    When I log in as "0101800_tf_l1_analyst_maker" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Alert ID          | WWR%                  |
      | Active/Inactive   | <active>              |
      | Status            | <status>              |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Request Info Sanctions" action is absent or not clickable

    Examples:
      | active   | status                      |
      | Active   | Pending RFI                 |
      | Inactive | Blocked L1                  |
      | Inactive | Released L1                 |

