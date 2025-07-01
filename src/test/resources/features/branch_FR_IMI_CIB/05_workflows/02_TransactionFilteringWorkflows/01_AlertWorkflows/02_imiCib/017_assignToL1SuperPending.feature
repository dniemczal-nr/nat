#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_017 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_017
Feature: 05 TF Alert IC Workflows - 017 - Assign to L1 third user a Pending TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  @tempdebug
  Scenario: Testing Assign to L1 third user action with an admin user (more detailed workflow test)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Active                |
      | Status          | Pending               |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Assign to L1 third user" on Alert Details Page TF without remembering the alert ID
    And I search for "0100871TF L1 Supervisor 1" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | To be reviewed by third user |
    And I fill the comment, reason and hit save on "To be reviewed by third user" and Comment screen
    Then I assert that Alert status is "Under Investigation L1"
    And I assert TF alert is assigned by "System User"
    And I assert TF alert is assigned to "0100871TF L1 Supervisor 1"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment                 |
      | Assign to L1 third user      |
      | System User                  |
      | Pending                      |
      | Under Investigation L1       |
      | To be reviewed by Third User |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  Scenario Outline: Testing Assign to L1 third user action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Active                |
      | Status          | Pending               |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Assign to L1 third user" on Alert Details Page TF without remembering the alert ID
    And I search for "0100871TF L1 Supervisor 1" user and select it in group on the Search EIM User Page
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Under Investigation L1"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user                     |
      | 0100871_tf_l1_supervisor |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  Scenario Outline: Checking if user without enough permissions cannot perform Assign to L1 third user on Pending alert
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Alert ID        | WS%                   |
      | field           | value                 |
      | Active/Inactive | Active                |
      | Status          | Pending               |
      | Type/Sub-Type   | Transaction Filtering |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I assert that "Assign to L1 supervisor" action is absent or not clickable
    And I assert that "Assign to L1 third user" action is absent or not clickable

    Examples:
      | user                                    |
      | 0100871_tf_l1_analyst_maker             |
      | 0100871_tf_l1_analyst_checker           |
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

