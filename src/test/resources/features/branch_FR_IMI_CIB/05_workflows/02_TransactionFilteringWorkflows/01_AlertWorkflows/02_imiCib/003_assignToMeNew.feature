#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_003 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_003
Feature: 05 TF Alert IC Workflows - 003 - Assign to me a new TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  Scenario: Testing Assign to me action with an admin user (more detailed workflow test)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign to me" on Alert Details Page TF without remembering the alert ID
    Then I assert that Alert status is "Assigned"
    And I assert TF alert is last updated by "System User"
    And I assert TF alert is assigned to "System User"
    And I assert TF alert is assigned by "System User"
    And I assert audit log contains the following entries
      |                      |
      | Assign to me         |
      | System User          |
      | New                  |
      | Assigned             |
      | Investigation Needed |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  Scenario Outline: Testing Assign to me action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign to me" on Alert Details Page TF without remembering the alert ID
    Then I assert that Alert status is "Assigned"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user                          |
      | 0108684_tf_l1_analyst_maker_1 |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  Scenario Outline: Checking if user without enough permissions cannot perform TF alert assignment
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign to me" action is absent or not clickable

    Examples:
      | user                                      |
      | 0108684_tf_l1_analyst_checker_1           |
      | 0108684_tf_l1_supervisor_1                |
      | 0108684_tf_l2_fiuac_ho_maker_1            |
      | 0108684_tf_l2_fiuac_ho_checker_1          |
      | 0108684_tf_l2_local_analyst_maker_1       |
      | 0108684_tf_l2_local_aml_officer_checker_1 |
      | 0108684_tf_l1_local_aml_officer_maker_1   |
      | 0108684_tf_l1_local_aml_officer_checker_1 |
      | 0108684_tf_l3_aml_function_1              |
      | tf_first_level_control_1                  |
      | tf_second_level_control_1                 |
      | tf_third_level_control_1                  |
      | tf_governance 2                           |
      | tf_compliance_audit_1                     |
      | 0108684_tf_compliance_audit_1             |
      | 0108684_tf_qa_team_1                      |
      | 0108684_tf_competence_center_manager_1    |

