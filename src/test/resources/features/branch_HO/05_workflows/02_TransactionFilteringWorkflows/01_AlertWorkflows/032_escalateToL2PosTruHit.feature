#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_032 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_032
Feature: 05 TF Alert HO Workflows - 032 - Escalate to L2 on False Positive TF alert

  Background:
    Given I open NetReveal Environment

    # TODO – Update after ticket ISPWLM-2907 is done
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_03
  Scenario: Testing Escalate to L2 on Possible True Hit alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | W%                    |
      | Active/Inactive   | Active                |
      | Status            | Possible True Hit     |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I remember the TF assigned to and assigned by users
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Escalate to L2" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | To be investigated |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "To Be Escalated To L2"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
  # expectedEntry will contain the comment, action, performedBy, from status, to status and
      | Test comment          |
      | Escalate to L2        |
      | System User           |
      | Possible True Hit     |
      | To Be Escalated To L2 |
      | To be investigated    |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_03
  Scenario Outline: Testing Escalate to L2 action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | W%                    |
      | Active/Inactive   | Active                |
      | Status            | Possible True Hit     |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Escalate to L2" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "To Be Escalated To L2"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user                          |
      | 0101800_tf_l1_analyst_checker |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_03
  Scenario Outline: Checking if user without enough permissions cannot perform alert Escalate to L2 on a Possible True Hit Alert (permission test, negative)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | W%                    |
      | Active/Inactive   | Active                |
      | Status            | Possible True Hit     |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I assert that "Escalate to L2" action is absent or not clickable

    Examples:
      | user                                 |
      | 0101800_tf_l1_analyst_maker          |
      | 0101800_tf_competence_center_manager |
      | 0101800_tf_compliance_audit          |
      | 0101800_tf_l1_supervisor             |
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
