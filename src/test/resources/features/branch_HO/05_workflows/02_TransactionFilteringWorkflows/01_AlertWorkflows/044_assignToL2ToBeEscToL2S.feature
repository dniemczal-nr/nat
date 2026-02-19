#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_044 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_044
Feature: 05 TF Alert HO Workflows - 044 - Assign to L2 a To Be Escalated To L2 (S) TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario: Testing Assign to L2 action with an admin user (more detailed workflow test)
    When I log into NetReveal as "admin"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                     |
      | Type/Sub-Type     | Transaction Filtering     |
      | Alert ID          | W%                       |
      | Active/Inactive   | Active                    |
      | Status            | To Be Escalated To L2 (S) |
      | Organization Unit | Intesa Sanpaolo           |
    And I select the non armament first not locked alert on All Alerts Page
    And I select key action "Assign to L2" on Alert Details Page TF without remembering the alert ID
    And I search for "0101800TF L2 FIUAC HO Maker" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | To be investigated |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Under Investigation L2"
    And I assert TF alert is assigned to "0101800TF L2 FIUAC HO Maker"
    And I assert TF alert is last updated by "System User"
    And I assert TF alert is assigned by "System User"
    And I assert audit log contains the following entries
      | Test comment              |
      | Assign to L2              |
      | System User               |
      | To Be Escalated To L2 (S) |
      | Under Investigation L2    |
      | To be investigated        |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario Outline: Testing Assign to L2 action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                     |
      | Type/Sub-Type     | Transaction Filtering     |
      | Alert ID          | W%                       |
      | Active/Inactive   | Active                    |
      | Status            | To Be Escalated To L2 (S) |
      | Organization Unit | Intesa Sanpaolo           |
    And I select the non armament first not locked alert on All Alerts Page
    And I select key action "Assign to L2" on Alert Details Page TF without remembering the alert ID
    And I search for "0101800TF L2 FIUAC HO Maker" user and select it in group on the Search EIM User Page
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Under Investigation L2"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user                         |
      | 0101800_tf_l2_fiuac_ho_maker |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario Outline: Checking if user without enough permissions cannot perform TF alert Assign to L2 action
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                     |
      | Type/Sub-Type     | Transaction Filtering     |
      | Alert ID          | W%                       |
      | Active/Inactive   | Active                    |
      | Status            | To Be Escalated To L2 (S) |
      | Organization Unit | Intesa Sanpaolo           |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Assign to L2" action is absent or not clickable

    Examples:
      | user                                    |
      | 0101800_tf_l1_analyst_maker          |
      | 0101800_tf_competence_center_manager |
      | 0101800_tf_compliance_audit          |
      | 0101800_tf_l1_analyst_checker        |
      | 0101800_tf_l1_supervisor             |
      | 0101800_tf_l2_fiuac_ho_checker       |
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
