#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_018 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_018
Feature: 05 TF Alert HO Workflows - 018 - Propose true hit on False Positive TF alert

  Background:
    Given I open NetReveal Environment

    # TODO – Update after ticket ISPWLM-2907 is done
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario: Testing Propose true hit on False Positive alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | False Positive        |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I remember the TF assigned to and assigned by users
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Propose true hit" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Further investigation required |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Pending"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment                   |
      | Propose true hit               |
      | System User                    |
      | False Positive                 |
      | Pending                        |
      | Further Investigation Required |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario Outline: Testing Propose true hit action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | False Positive        |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Propose true hit" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Pending"
    And I assert that Workflow completion success message is visible on Alert Details Page

    # TODO: Update user to match HO environment
    Examples:
      | user                        |
      | 0100871_tf_l1_analyst_maker |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario Outline: Checking if user without enough permissions cannot perform alert Propose true hit on a False Positive Alert (permission test, negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | False Positive        |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I assert that "Propose true hit" action is absent or not clickable

    # TODO: Update user to match HO environment
    Examples:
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
