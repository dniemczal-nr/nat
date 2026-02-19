#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_051 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_051
Feature: 05 TF Alert HO Workflows - 051 - Send back on Under Investigation L1 TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario: Testing Send back on Under Investigation L1 alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                  |
      | Type/Sub-Type     | Transaction Filtering  |
      | Alert ID          | W%                    |
      | Active/Inactive   | Active                 |
      | Status            | Under Investigation L1 |
      | Organization Unit | Intesa Sanpaolo        |
    And I select the non armament first not locked alert on All Alerts Page
    And I remember the TF assigned to and assigned by users
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Send back" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Additional Information Received From Other Source |
      | Additional Information Received From Business     |
      | Additional Alert                                  |
      | Other                                             |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Assigned"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment           |
      | Send back              |
      | System User            |
      | Under Investigation L1 |
      | Assigned               |
      |                        |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario Outline: Testing Send back action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                  |
      | Type/Sub-Type     | Transaction Filtering  |
      | Alert ID          | W%                    |
      | Active/Inactive   | Active                 |
      | Status            | Under Investigation L1 |
      | Organization Unit | Intesa Sanpaolo        |
    And I select the non armament first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Send back" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Assigned"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user                     |
      | 0101800_tf_l1_supervisor |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario Outline: Checking if user without enough permissions cannot perform alert Send back on a Under Investigation L1 Alert (permission test, negative)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                  |
      | Type/Sub-Type     | Transaction Filtering  |
      | Alert ID          | W%                    |
      | Active/Inactive   | Active                 |
      | Status            | Under Investigation L1 |
      | Organization Unit | Intesa Sanpaolo        |
    And I select the non armament first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I assert that "Send back" action is absent or not clickable

    Examples:
      | user                                    |
      | 0101800_tf_l1_analyst_maker          |
      | 0101800_tf_competence_center_manager |
      | 0101800_tf_compliance_audit          |
      | 0101800_tf_l1_analyst_checker        |
      | 0101800_tf_l2_fiuac_ho_checker       |
      | 0101800_tf_l2_fiuac_ho_maker         |
      | 0101800_tf_qa_team                   |
 #      | isp_am                               |
 #      | me_approver                          |
 #      | me_creator                           |
 # #      | nm_governance_2                      |
      | tf_compliance_audit                  |
      | tf_first_level_control               |
      | tf_governance_2                      |
      | tf_second_level_control              |
      | tf_third_level_control               |
