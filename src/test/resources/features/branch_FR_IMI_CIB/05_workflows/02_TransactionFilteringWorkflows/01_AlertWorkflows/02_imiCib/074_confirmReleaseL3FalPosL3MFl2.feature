#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_074 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_074
Feature: 05 TF Alert IC Workflows - 074 - Confirm Release L3 on False Positive L3 (M) (FL 2) TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_04
  Scenario: Testing Confirm Release L3 on False Positive L3 (M) (FL 2) alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                        |
      | Type/Sub-Type   | Transaction Filtering        |
      | Alert ID        | WS%                          |
      | Active/Inactive | Active                       |
      | Status          | False Positive L3 (M) (FL 2) |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I remember the TF assigned to and assigned by users
    And I select key action "Confirm Release L3" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Match Closed as False Positive and Excluded |
      | Match Closed as False Positive              |
    And I fill the comment, reason and hit save on "Match Closed as False Positive" and Comment screen
    Then I assert that Alert status is "Released L3 (C)"
    And I assert TF alert assigned by not changed if was assigned
    And I assert TF alert assigned to not changed if was assigned
    And I assert TF alert is assigned by "System User" if was unassigned
    And I assert TF alert is assigned to "System User" if was unassigned
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment                   |
      | Confirm Release L3             |
      | System User                    |
      | False Positive L3 (M) (FL 2)   |
      | Released L3 (C)                |
      | Match Closed as False Positive |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_04
  Scenario Outline: Testing Confirm Release L3 on False Positive L3 (M) (FL 2) alert action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                        |
      | Type/Sub-Type   | Transaction Filtering        |
      | Alert ID        | WS%                          |
      | Active/Inactive | Active                       |
      | Status          | False Positive L3 (M) (FL 2) |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Confirm Release L3" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Released L3 (C)"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user                                      |
      | 0108684_tf_l1_local_aml_officer_checker_1 |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_04
  Scenario Outline: Checking if user without enough permissions cannot perform Confirm Release L3 on an False Positive L3 (M) (FL 2) Alert (permission test, negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                        |
      | Type/Sub-Type   | Transaction Filtering        |
      | Alert ID        | WS%                          |
      | Active/Inactive | Active                       |
      | Status          | False Positive L3 (M) (FL 2) |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I assert that "Confirm Release L3" action is absent or not clickable

    Examples:
      | user                                      |
      | 0108684_tf_l1_analyst_maker_1             |
      | 0108684_tf_l1_analyst_checker_1           |
      | 0108684_tf_l1_supervisor_1                |
      | 0108684_tf_l2_fiuac_ho_maker_1            |
      | 0108684_tf_l2_fiuac_ho_checker_1          |
      | 0108684_tf_l2_local_analyst_maker_1       |
      | 0108684_tf_l2_local_aml_officer_checker_1 |
      | 0108684_tf_l1_local_aml_officer_maker_1   |
      | 0108684_tf_l3_aml_function_1              |
      | tf_first_level_control_1                  |
      | tf_second_level_control_1                 |
      | tf_third_level_control_1                  |
      | tf_governance 2                           |
      | tf_compliance_audit_1                     |
      | 0108684_tf_compliance_audit_1             |
      | 0108684_tf_qa_team_1                      |
      | 0108684_tf_competence_center_manager_1    |

