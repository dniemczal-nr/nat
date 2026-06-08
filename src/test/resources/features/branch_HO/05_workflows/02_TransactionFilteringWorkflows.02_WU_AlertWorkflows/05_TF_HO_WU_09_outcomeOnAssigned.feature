#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_09 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_09
      # DEL-07 Chapter: 3.8.3.13
  # Can be done by TF L1 Analyst Maker

Feature: 05 TF Alert HO Workflows - 09 - Outcome on Assigned TF WU alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the false positive outcome as a user with relevant permissions
    When I log into NetReveal as "0101800_tf_l1_analyst_maker"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Alert ID          | WWR%                  |
      | Active/Inactive   | Active                |
      | Status            | Assigned              |
    And I select the first not locked alert on All Alerts Page
    And I remember the TF assigned to and assigned by users
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01) False Positive" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    Then I assert that Alert status is "Assigned"
    And I assert TF alert assigned to not changed
    And I assert TF alert assigned by not changed
    And I navigate to "Audit Log" tab on TF Alert Details Page
    And I assert that following action: "Outcome" is present on Alert Audit Log page
    And I assert that following reason: "(01) False Positive" is present on Alert Audit Log page

  Scenario Outline: Checking if user with permissions cannot perform alert Outcome on Alert in not Assigned status / active (test negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Active          |
      | Status          | <status>        |
      | Type/Sub-Type   | Western Union   |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Outcome" action is absent or not clickable

    Examples:
      | user                                               | status            |
      | 0101800_tf_l1_analyst_maker_1                      | New               |
      | 0101800_tf_l1_analyst_maker_1                      | QA Review         |

  Scenario Outline: Checking if user with permissions cannot perform alert Outcome on Alert in not Assigned status / inactive (test negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Inactive        |
      | Status          | <status>        |
      | Type/Sub-Type   | Western Union   |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Outcome" action is absent or not clickable

    Examples:
      | user                                               | status            |
      | 0101800_tf_l1_analyst_maker_1                      | Blocked L1        |
      | 0101800_tf_l1_analyst_maker_1                      | Released L1       |




