#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_090 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_090
Feature: 05 TF Alert IC Workflows - 090 - Assign on any active TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_05
  Scenario: Testing Assign on Pending TF alert as admin (permissionless)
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
    And I select key action "Assign" on Alert Details Page TF without remembering the alert ID
    And I search for "0100871_tf_l1_analyst_maker_1" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Investigation required |
    And I fill the comment, reason and hit save on "Investigation required" and Comment screen
    Then I assert that Alert status is "Pending"
    And I assert TF alert is assigned by "System User"
    And I assert TF alert is assigned to "0100871_tf_l1_analyst_maker_1"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment           |
      | Assign                 |
      | System User            |
      | Pending                |
      | Pending                |
      | Investigation required |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_05
  Scenario Outline: Testing Assign on active alerts with a user with sufficient permissions (initial status test)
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
    And I select key action "Assign" on Alert Details Page TF without remembering the alert ID
    And I search for "0100871_tf_l1_analyst_maker_1" user and select it in group on the Search EIM User Page
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "<status>"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user                                      | status                            |
      | 0100871_tf_l1_analyst_maker             | Assigned                          |
      | 0100871_tf_l1_analyst_checker           | Pending                           |
      | 0100871_tf_l1_supervisor                | Pending Review L3 (C) (FL2)       |
      | 0100871_tf_l2_fiuac_ho_maker            | Block Investigation AMLO From L1  |
      | 0100871_tf_l2_fiuac_ho_checker          | Block Investigation L3            |
      | 0100871_tf_l1_local_aml_officer_maker   | Pending L3 From L1                |
      | 0100871_tf_l1_local_aml_officer_checker | Release Proposed L2 (M)           |
      | 0100871_tf_l3_aml_function              | Under Investigation L1            |
      | 0100871_tf_qa_team                      | Linked                            |
      | 0100871_tf_l1_analyst_checker           | QA Review (WLM TF)                |
      | 0100871_tf_l1_analyst_checker           | QA Review (WLM TF) (M)            |
      | 0100871_tf_l1_analyst_checker           | QA Review (WLM TF) (AMLO)         |
      | 0100871_tf_l1_supervisor                | QA Review (WLM TF) (L2)           |
      | 0100871_tf_l1_supervisor                | QA Review (WLM TF) (L3)           |
      | 0100871_tf_l1_supervisor                | QA Review (WLM TF) (L3 From L1)   |
      | 0100871_tf_l2_fiuac_ho_maker            | To Be Escalated To L2             |
      | 0100871_tf_l2_fiuac_ho_maker            | To Be Escalated From L1 To L3     |
      | 0100871_tf_l2_fiuac_ho_maker            | To Be Escalated To L2 (S)         |
      | 0100871_tf_l2_fiuac_ho_checker          | Under Investigation L2            |
      | 0100871_tf_l2_fiuac_ho_checker          | Under Investigation L3 From L1    |
      | 0100871_tf_l2_fiuac_ho_checker          | Under Investigation L3 (M) (FL 2) |
      | 0100871_tf_l1_local_aml_officer_maker   | Under Investigation AMLO From L1  |
      | 0100871_tf_l1_local_aml_officer_maker   | Under Investigation AMLO From L3  |
      | 0100871_tf_l1_local_aml_officer_maker   | False Positive                    |
      | 0100871_tf_l1_local_aml_officer_checker | False Positive L3 From L1         |
      | 0100871_tf_l1_local_aml_officer_checker | False Positive L3 (M) (FL 2)      |
      | 0100871_tf_l1_local_aml_officer_checker | Possible True Hit                 |
      | 0100871_tf_l3_aml_function              | Possible True Hit L3 From L1      |
      | 0100871_tf_l3_aml_function              | Possible True Hit L3 (M)          |
      | 0100871_tf_l3_aml_function              | Block Proposed L2 (M)             |
      | 0100871_tf_qa_team                      | Block Proposed L2 (C)             |
      | 0100871_tf_qa_team                      | To Be Escalated To L3             |
      | 0100871_tf_qa_team                      | Pending RFI                       |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_05
  Scenario Outline: Checking if user with enough permissions cannot perform Request Information on an inactive TF Alert (initial status test, negative)
    When I log in as "0100871_tf_l1_analyst_maker" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Inactive              |
      | Status          | <status>              |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign" action is absent or not clickable

    Examples:
      | status                      |
      | Released L1                 |
      | Released L1 (M)             |
      | Released L2                 |
      | Released L3 (C)             |
      | Blocked L1 (M)              |
      | Blocked L3                  |
      | Blocked AMLO                |
      | Released AMLO               |
      | Released L3 From L1 (C)     |
      | Released L1 (S)             |
      | Closed - Massive closure    |
      | Blocked and Rejected L1 (M) |
      | Blocked and Rejected L3     |
      | Blocked and Freezed L3      |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_05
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
    And I assert that "Assign" action is absent or not clickable

    Examples:
      | user                                      |
      | tf_first_level_control               |
      | tf_second_level_control              |
      | tf_third_level_control               |
      | tf_governance_2                      |
      | tf_compliance_audit                  |
      | 0100871_tf_compliance_audit          |
      | 0100871_tf_competence_center_manager |

