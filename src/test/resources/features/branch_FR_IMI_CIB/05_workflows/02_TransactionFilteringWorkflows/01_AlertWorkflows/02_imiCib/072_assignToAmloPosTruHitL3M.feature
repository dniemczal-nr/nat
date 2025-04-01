#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_072 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_072
Feature: 05 TF Alert IC Workflows - 072 - Assign to AMLO on a Possible True Hit L3 (M) TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_04
  Scenario: Testing Assign to AMLO on Possible True Hit L3 (M) TF alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                    |
      | Type/Sub-Type   | Transaction Filtering    |
      | Alert ID        | WS%                      |
      | Active/Inactive | Active                   |
      | Status          | Possible True Hit L3 (M) |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I remember the TF assigned to and assigned by users
    And I select key action "Assign to AMLO" on Alert Details Page TF without remembering the alert ID
    And I search for "0108684_tf_l3_%function_2" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Further investigation required |
    And I fill the comment, reason and hit save on "Further investigation required" and Comment screen
    Then I assert that Alert status is "Block Investigation AMLO"
    And I assert TF alert assigned by not changed if was assigned
    And I assert TF alert assigned to not changed if was assigned
    And I assert TF alert is assigned by "System User" if was unassigned
    And I assert TF alert is assigned to "System User" if was unassigned
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment                   |
      | Assign to AMLO                 |
      | System User                    |
      | Possible True Hit L3 (M)       |
      | Block Investigation AMLO       |
      | Further investigation required |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_04
  Scenario Outline: Testing Assign to AMLO on a Possible True Hit L3 (M) alert with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                    |
      | Type/Sub-Type   | Transaction Filtering    |
      | Alert ID        | WS%                      |
      | Active/Inactive | Active                   |
      | Status          | Possible True Hit L3 (M) |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Assign to AMLO" on Alert Details Page TF without remembering the alert ID
    And I search for "0108684_tf_l3_%function_2" user and select it in group on the Search EIM User Page
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Block Investigation AMLO"

    Examples:
      | user                         |
      | 0108684_tf_l3_aml_function_1 |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_04
  Scenario Outline: Checking if user without enough permissions cannot Assign to AMLO a Possible True Hit L3 (M) TF Alert (permission test, negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                    |
      | Type/Sub-Type   | Transaction Filtering    |
      | Alert ID        | WS%                      |
      | Active/Inactive | Active                   |
      | Status          | Possible True Hit L3 (M) |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I assert that "Assign to AMLO" action is absent or not clickable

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
      | 0108684_tf_l1_local_aml_officer_checker_1 |
      | tf_first_level_control_1                  |
      | tf_second_level_control_1                 |
      | tf_third_level_control_1                  |
      | tf_governance 2                           |
      | tf_compliance_audit_1                     |
      | 0108684_tf_compliance_audit_1             |
      | 0108684_tf_qa_team_1                      |
      | 0108684_tf_competence_center_manager_1    |

