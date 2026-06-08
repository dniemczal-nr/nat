#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_03 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_03
    # DEL-07 Chapter: 3.8.3.5
  # Can be done by TF L1 Analyst Maker

Feature: 05 TF Alert HO Workflows - 03 - Stop on assigned TF WU alert

  Background:
    Given I open NetReveal Environment

  Scenario: Checking if user with relevant permissions can block an Alert (key action)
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
    And I select "(01) False Positive" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Block" on Alert Details Page TF
    And I verify the reasons available
      |Confirmed as relevant|
    And I fill the comment, reason and hit save on "Confirmed as relevant" and Comment screen
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Blocked L1"
    And I assert TF alert is last updated by "0101800TF L1 Analyst Maker"
    And I navigate to "Audit Log" tab on TF Alert Details Page
    And I assert that following action: "Block" is present on Alert Audit Log page
    And I assert that following reason: "Confirmed as relevant" is present on Alert Audit Log page



  Scenario: Checking if it's possible to navigate to next alert after blocking from Assigned
    When I log into NetReveal as "0100871_tf_l1_analyst_maker"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Alert ID          | WWR%                  |
      | Active/Inactive   | Active                |
      | Status            | Assigned              |
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Block"
    And I fill the comment, reason and go to next alert from Reason and Comment screen
    Then I assert that Workflow completion success message is visible on Alert Details Page

  Scenario Outline: Checking if user can stay on current alert after blocking from Assigned
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Alert ID          | WWR%                  |
      | Active/Inactive   | Active                |
      | Status            | Assigned              |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I hove over Key Actions button
    And I select key action type: "Block"
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "Blocked L1"
    And I assert that the alert did not change
    And I navigate to "Audit Log" tab on TF Alert Details Page
    And I assert that following action: "Block" is present on Alert Audit Log page
    And I assert that following reason: "Confirmed as relevant" is present on Alert Audit Log page

    Examples:
      | user                          |
      | 0101800_tf_l1_analyst_maker   |


  Scenario Outline: Checking if user without enough permissions cannot perform alert Block on an Assigned Alert (permission test, negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Western Union   |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Block" action is absent or not clickable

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
