#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_049 -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_050
Feature: 05 TF Alert IC Workflows - 050 - Assign on any active TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario: Testing Assign on Pending TF alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | W%                   |
      | Active/Inactive   | Active                |
      | Status            | Pending               |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I remember the TF assigned to and assigned by users
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Assign" on Alert Details Page TF without remembering the alert ID
    And I search for "0101800TF L1 Analyst Maker" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Investigation Needed |
    And I fill the comment, reason and hit save on "Investigation Needed" and Comment screen
    Then I assert that Alert status is "Pending"
    And I assert TF alert is assigned by "System User"
    And I assert TF alert is assigned to "0101800TF L1 Analyst Maker"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment         |
      | Assign               |
      | System User          |
      | Pending              |
      | Pending              |
      | Investigation Needed |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario Outline: Testing Assign on active alerts with a user with sufficient permissions (initial status test)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | W%                   |
      | Active/Inactive   | Active                |
      | Status            | <status>              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page TF without remembering the alert ID
    And I search for "0101800TF L1 Analyst Maker" user and select it in group on the Search EIM User Page
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "<status>"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user                           | status                    |
      | 0101800_tf_l1_analyst_maker    | Assigned                  |
      | 0101800_tf_l1_analyst_checker  | Block Investigation L2    |
      | 0101800_tf_l1_supervisor       | Block Proposed L2 (M)     |
      | 0101800_tf_l2_fiuac_ho_maker   | False Positive            |
      | 0101800_tf_qa_team             | Pending                   |
      | 0101800_tf_l1_analyst_checker  | Possible True Hit         |
      | 0101800_tf_l1_supervisor       | QA Review (WLM TF)        |
      | 0101800_tf_l2_fiuac_ho_maker   | QA Review (WLM TF) (L2)   |
      | 0101800_tf_l2_fiuac_ho_checker | QA Review (WLM TF) (M)    |
      | 0101800_tf_qa_team             | Release Proposed L2 (M)   |
      | 0101800_tf_l1_supervisor       | To Be Escalated To L2     |
      | 0101800_tf_l2_fiuac_ho_maker   | To Be Escalated To L2 (S) |
      | 0101800_tf_l2_fiuac_ho_checker | Under Investigation L1    |
      | 0101800_tf_qa_team             | Under Investigation L2    |
      # Out of scope for now
#      | 0101800_tf_l2_fiuac_ho_checker | Linked                    |
#      | 0101800_tf_l1_analyst_maker    | Pending RFI               |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario Outline: Checking if user with enough permissions cannot perform Request Information on an inactive TF Alert (initial status test, negative)
    When I log into NetReveal as "0101800_tf_l1_analyst_maker"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | W%                   |
      | Active/Inactive   | Inactive              |
      | Status            | <status>              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Assign" action is absent or not clickable


    Examples:
      | status                      |
      | Blocked L1 (M)              |
      | Blocked L2                  |
      | Blocked and Freezed L2      |
      | Blocked and Rejected L1 (M) |
      | Blocked and Rejected L2     |
      | Released L1                 |
      | Released L1 (M)             |
      | Released L1 (S)             |
      | Released L2                 |
#      |  Closed - Massive closure |
#      |  Linked – Blocked L2 |
#      |  Linked – Released L2 |
#      |  Match Excluded |
#      |  Released (ME) |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_04
  Scenario Outline: Checking if user without enough permissions cannot perform Request Info on a Pending TF Alert (permission test, negative)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | W%                   |
      | Active/Inactive   | Active                |
      | Status            | Pending               |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Assign" action is absent or not clickable

    Examples:
      | user                                 |
      | 0101800_tf_competence_center_manager |
      | 0101800_tf_compliance_audit          |
 #      | isp_am                               |
 #      | me_approver                          |
 #      | me_creator                           |
 # #      | nm_governance_2                      |
      | tf_compliance_audit                  |
      | tf_first_level_control               |
      | tf_governance_2                      |
      | tf_second_level_control              |
      | tf_third_level_control               |
