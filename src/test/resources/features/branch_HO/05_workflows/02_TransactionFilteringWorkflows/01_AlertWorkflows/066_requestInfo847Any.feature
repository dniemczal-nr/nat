#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_066 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_066
Feature: 05 TF Alert HO Workflows - 065 - Request information and info received on any active TF alert, then Info Received

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario: Testing Request Information and Info Received on Pending TF alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | Pending               |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Request Info 847" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Further Information Required |
    And I fill the comment, reason and hit save on "Further Information Required" and Comment screen
    Then I assert that Alert status is "Pending RFI"
    And I assert that Workflow completion success message is visible on Alert Details Page
    # TODO update after specification updated
    And I select key action "Info Received" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Information Received |
    And I fill the comment, reason and hit save on "Information Received" and Comment screen
    And I assert that Alert status is "Pending"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment                 |
      | Request Info 847             |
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

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario Outline: Testing Request Info and Info Received on active alerts with a user with sufficient permissions (initial status and permission pairwise test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | <status>              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Request Info 847" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Pending RFI"
    And I select key action "Info Received" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I assert that Alert status is "<status>"

    Examples:
      | user                       | status                    |
      | user_placeholder_fillemall | Assigned                  |
      | user_placeholder_fillemall | Block Investigation L2    |
      | user_placeholder_fillemall | Block Proposed L2 (M)     |
      | user_placeholder_fillemall | False Positive            |
      | user_placeholder_fillemall | Linked                    |
      | user_placeholder_fillemall | Pending                   |
      | user_placeholder_fillemall | Pending RFI               |
      | user_placeholder_fillemall | Possible True Hit         |
      | user_placeholder_fillemall | QA Review (WLM TF)        |
      | user_placeholder_fillemall | QA Review (WLM TF) (L2)   |
      | user_placeholder_fillemall | QA Review (WLM TF) (M)    |
      | user_placeholder_fillemall | Release Proposed L2 (M)   |
      | user_placeholder_fillemall | To Be Escalated To L2     |
      | user_placeholder_fillemall | To Be Escalated To L2 (S) |
      | user_placeholder_fillemall | Under Investigation L1    |
      | user_placeholder_fillemall | Under Investigation L2    |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario Outline: Checking if user with enough permissions cannot perform Request Information on an inactive TF Alert (initial status test, negative)
    When I log in as "0100871_tf_l1_analyst_maker" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | <active>              |
      | Status            | <status>              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Request Info 847" action is absent or not clickable

    Examples:
      | active   | status                      |
      | Active   | Pending RFI                 |
      | Inactive | Blocked L1 (M)              |
      | Inactive | Blocked L2                  |
      | Inactive | Blocked and Freezed L2      |
      | Inactive | Blocked and Rejected L1 (M) |
      | Inactive | Blocked and Rejected L2     |
      | Inactive | Released L1                 |
      | Inactive | Released L1 (M)             |
      | Inactive | Released L1 (S)             |
      | Inactive | Released L2                 |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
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
    And I assert that "Request Info 847" action is absent or not clickable

    Examples:
      | user                                 |
      | 0100871_tf_l3_aml_function           |
      | tf_first_level_control               |
      | tf_second_level_control              |
      | tf_third_level_control               |
      | tf_governance_2                      |
      | tf_compliance_audit                  |
      | 0100871_tf_compliance_audit          |
      | 0100871_tf_qa_team                   |
      | 0100871_tf_competence_center_manager |
