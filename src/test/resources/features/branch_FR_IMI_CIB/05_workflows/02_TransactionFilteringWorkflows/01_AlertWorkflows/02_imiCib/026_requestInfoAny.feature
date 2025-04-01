#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_026 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_026
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_027
Feature: 05 TF Alert IC Workflows - 026 - Request information and info received on any active TF alert, then Info Received

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_02
  Scenario: Testing Request Information and Info Received on Pending TF alert as admin (permissionless)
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
    And I select key action "Request Info" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Further Information Required |
    And I fill the comment, reason and hit save on "Further Information Required" and Comment screen
    Then I assert that Alert status is "Pending RFI"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action "Info Received" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Information Received |
    And I fill the comment, reason and hit save on "Information Received" and Comment screen
    And I assert that Alert status is "Pending"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment                 |
      | Request Info                 |
      | System User                  |
      | Pending                      |
      | Pending RFI                  |
      | Further Information Required |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert audit log contains the following entries
      | Test comment         |
      | Info Received        |
      | System User          |
      | Pending RFI          |
      | Pending              |
      | Information Received |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_02
  Scenario Outline: Testing Request Info and Info Received on active alerts with a user with sufficient permissions (initial status and permission pairwise test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Active                |
      | Status          | <status>              |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Request Info" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Pending RFI"
    And I select key action "Info Received" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I assert that Alert status is "<status>"

    Examples:
      | user                                      | status                            |
      | 0108684_tf_l1_analyst_maker_1             | New                               |
      | 0108684_tf_l1_analyst_checker_1           | Assigned                          |
      | 0108684_tf_l1_supervisor_1                | Pending                           |
      | 0108684_tf_l2_fiuac_ho_maker_1            | Pending Review L3 (C) (FL2)       |
      | 0108684_tf_l2_fiuac_ho_checker_1          | Block Investigation AMLO From L1  |
      | 0108684_tf_l1_local_aml_officer_maker_1   | Block Investigation L3            |
      | 0108684_tf_l1_local_aml_officer_checker_1 | Pending L3 From L1                |
      | 0108684_tf_l1_analyst_maker_1             | Release Proposed L2 (M)           |
      | 0108684_tf_l1_analyst_maker_1             | Under Investigation L1            |
      | 0108684_tf_l1_analyst_maker_1             | Linked                            |
      | 0108684_tf_l1_analyst_maker_1             | QA Review (WLM TF)                |
      | 0108684_tf_l1_analyst_maker_1             | QA Review (WLM TF) (M)            |
      | 0108684_tf_l1_analyst_maker_1             | QA Review (WLM TF) (AMLO)         |
      | 0108684_tf_l1_analyst_maker_1             | QA Review (WLM TF) (L2)           |
      | 0108684_tf_l1_analyst_maker_1             | QA Review (WLM TF) (L3)           |
      | 0108684_tf_l1_analyst_maker_1             | QA Review (WLM TF) (L3 From L1)   |
      | 0108684_tf_l1_analyst_maker_1             | To Be Escalated To L2             |
      | 0108684_tf_l1_analyst_maker_1             | To Be Escalated From L1 To L3     |
      | 0108684_tf_l1_analyst_maker_1             | To Be Escalated To L2 (S)         |
      | 0108684_tf_l1_analyst_maker_1             | Under Investigation L2            |
      | 0108684_tf_l1_analyst_maker_1             | Under Investigation L3 From L1    |
      | 0108684_tf_l1_analyst_maker_1             | Under Investigation L3 (M) (FL 2) |
      | 0108684_tf_l1_analyst_maker_1             | Under Investigation AMLO From L1  |
      | 0108684_tf_l1_analyst_maker_1             | Under Investigation AMLO From L3  |
      | 0108684_tf_l1_analyst_maker_1             | False Positive                    |
      | 0108684_tf_l1_analyst_maker_1             | False Positive L3 From L1         |
      | 0108684_tf_l1_analyst_maker_1             | False Positive L3 (M) (FL 2)      |
      | 0108684_tf_l1_analyst_maker_1             | Possible True Hit                 |
      | 0108684_tf_l1_analyst_maker_1             | Possible True Hit L3 From L1      |
      | 0108684_tf_l1_analyst_maker_1             | Possible True Hit L3 (M)          |
      | 0108684_tf_l1_analyst_maker_1             | Block Proposed L2 (M)             |
      | 0108684_tf_l1_analyst_maker_1             | Block Proposed L2 (C)             |
      | 0108684_tf_l1_analyst_maker_1             | To Be Escalated To L3             |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_02
  Scenario Outline: Checking if user with enough permissions cannot perform Request Information on an inactive TF Alert (initial status test, negative)
    When I log in as "0108684_tf_l1_analyst_maker_1" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | <active>              |
      | Status          | <status>              |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Pending RFI" action is absent or not clickable

    Examples:
      | active   | status                      |
      | Active   | Pending RFI                 |
      | Inactive | Released L1                 |
      | Inactive | Released L1 (M)             |
      | Inactive | Released L2                 |
      | Inactive | Released L3 (C)             |
      | Inactive | Blocked L1 (M)              |
      | Inactive | Blocked L3                  |
      | Inactive | Blocked AMLO                |
      | Inactive | Released AMLO               |
      | Inactive | Released L3 From L1 (C)     |
      | Inactive | Released L1 (S)             |
      | Inactive | Closed - Massive closure    |
      | Inactive | Blocked and Rejected L1 (M) |
      | Inactive | Blocked and Rejected L3     |
      | Inactive | Blocked and Freezed L3      |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_02
  Scenario Outline: Checking if user without enough permissions cannot perform Request Info on a Pending TF Alert (permission test, negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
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
    And I assert that "Request Info" action is absent or not clickable

    Examples:
      | user                                      |
      | 0108684_tf_l2_local_analyst_maker_1       |
      | 0108684_tf_l2_local_aml_officer_checker_1 |
      | 0108684_tf_l3_aml_function_1              |
      | tf_first_level_control_1                  |
      | tf_second_level_control_1                 |
      | tf_third_level_control_1                  |
      | tf_governance 2                           |
      | tf_compliance_audit_1                     |
      | 0108684_tf_compliance_audit_1             |
      | 0108684_tf_qa_team_1                      |
      | 0108684_tf_competence_center_manager_1    |
