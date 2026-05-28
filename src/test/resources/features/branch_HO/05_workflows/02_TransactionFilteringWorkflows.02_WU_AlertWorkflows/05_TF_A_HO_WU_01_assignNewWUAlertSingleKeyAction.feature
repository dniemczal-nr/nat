#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_01
  # DEL-07 Chapter: 3.8.3.4
  # Can be done by TF L1 Analyst Maker
Feature: 05 TF WU Alert HO Workflows - 01 - Assign a new TF WU alert (key action)

  Background:
    Given I open NetReveal Environment


  Scenario: Checking if user with relevant permissions can assign an Alert (key action)
    When I log into NetReveal as "0101800_tf_l1_analyst_maker"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Western Union   |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search for "0101800TF L2 FIUAC HO Maker" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Investigation Needed |
    And I fill the comment, reason and hit save on "Investigation Needed" and Comment screen
    Then I assert that Alert status is "Assigned"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert audit log contains the following entries
      | Test comment                |
      | Assign                      |
      | 0101800TF L1 Analyst Maker  |
      | New                         |
      | Assigned                    |
      | Investigation Needed        |



  Scenario Outline: Checking if user without relevant permissions cannot assign an Alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Western Union   |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign" action is absent or not clickable

    Examples:
      | user                                               |
      | 0101800_tf_l1_analyst_checker_1                    |
      | 0101800_tf_l1_supervisor_1                         |
      | tf_second_level_control                            |
      | tf_third_level_control                             |
      | tf_governance_2                                    |
      | 0101800_tf_compliance_audit                        |
      | 0101800_tf_qa_team                                 |
      | 0101800_tf_competence_center_manager               |
