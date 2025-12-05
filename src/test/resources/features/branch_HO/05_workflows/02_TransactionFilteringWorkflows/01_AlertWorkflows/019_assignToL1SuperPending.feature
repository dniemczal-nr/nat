#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_019 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_019
Feature: 05 TF Alert HO Workflows - 019 - Assign to L1 supervisor a Pending TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario: Testing Assign to L1 supervisor action with an admin user (more detailed workflow test)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | Pending                   |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign to L1 supervisor" on Alert Details Page TF without remembering the alert ID
    # TODO: Update user to match HO environment
    And I search for "0100871TF L1 Analyst Maker" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | To be reviewed by supervisor |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Under Investigation L1"
    # TODO: Update user to match HO environment
    And I assert TF alert is assigned to "0100871TF L1 Analyst Maker"
    And I assert TF alert is last updated by "System User"
    And I assert TF alert is assigned by "System User"
    And I assert audit log contains the following entries
      | Test comment         |
      | Assign to L1 supervisor               |
      | System User          |
      | Pending                  |
      | Under Investigation L1             |
      | To be reviewed by supervisor |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario Outline: Testing Assign to L1 supervisor action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | Pending                   |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign to L1 supervisor" on Alert Details Page TF without remembering the alert ID
    # TODO: Update user to match HO environment
    And I search for "0100871TF L1 Analyst Maker" user and select it in group on the Search EIM User Page
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Under Investigation L1"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
    # TODO: Update user to match HO environment
      | user                        |
      | 0100871_tf_l1_analyst_maker |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario Outline: Checking if user without enough permissions cannot perform TF alert Assign to L1 supervisor action
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | New                   |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign to L1 supervisor" action is absent or not clickable

    Examples:
    # TODO: Update user to match HO environment
      | user                                    |
      | 0100871_tf_l1_analyst_checker           |
      | 0100871_tf_l1_supervisor                |
      | 0100871_tf_l2_fiuac_ho_maker            |
      | 0100871_tf_l2_fiuac_ho_checker          |
      | 0100871_tf_l1_local_aml_officer_maker   |
      | 0100871_tf_l1_local_aml_officer_checker |
      | 0100871_tf_l3_aml_function              |
      | tf_first_level_control                  |
      | tf_second_level_control                 |
      | tf_third_level_control                  |
      | tf_governance_2                         |
      | tf_compliance_audit                     |
      | 0100871_tf_compliance_audit             |
      | 0100871_tf_qa_team                      |
      | 0100871_tf_competence_center_manager    |
