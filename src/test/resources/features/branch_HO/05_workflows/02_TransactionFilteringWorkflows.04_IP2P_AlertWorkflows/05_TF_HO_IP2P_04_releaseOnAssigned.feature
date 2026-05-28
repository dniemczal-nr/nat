#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_04_IP2P_AlertWorkflows_04 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_04_IP2P_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_04_IP2P_AlertWorkflows_04
    # DEL-07 Chapter: 3.8.3.6
  # Can be done by TF L1 Analyst Maker

Feature: 05 TF Alert HO Workflows - 04 - Release on assigned TF IP2P alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with relevant permissions can release an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Alert ID          | WIR%                  |
      | Active/Inactive   | Active                |
      | Status            | Assigned              |
    And I select the first not locked alert on All Alerts Page
    And I remember the TF assigned to and assigned by users
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01) False Positive" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Release" on Alert Details Page TF
    And I fill the comment, reason and hit save on "<reason>" and Comment screen, staying on the alert
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Released L1"
    And I assert TF alert is assigned by "0101800TF L1 Analyst Maker" if was unassigned
    And I assert TF alert assigned to not changed if was assigned
    And I assert TF alert assigned by not changed if was assigned
    And I navigate to "Audit Log" tab on TF Alert Details Page
    And I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page


    Examples:
      | user                          | reason                                                     |
      |0101800_tf_l1_analyst_maker    | Confirmed false positive and Excluded                      |
      |0101800_tf_l1_analyst_maker    | Confirmed false positive                                   |




  Scenario Outline: Checking if user without enough permissions cannot perform alert Release on an Assigned Alert (permission test, negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Alert ID          | WIR%                  |
      | Active/Inactive   | Active                |
      | Status            | Assigned              |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Release" action is absent or not clickable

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
