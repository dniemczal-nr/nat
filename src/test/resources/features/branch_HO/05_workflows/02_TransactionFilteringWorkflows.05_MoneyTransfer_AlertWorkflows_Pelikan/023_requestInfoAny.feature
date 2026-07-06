#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_023 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_023
Feature: 05 TF Alert HO Workflows - 023 - Request information and info received on any active TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_02
  Scenario: Testing Request Info Sanctions and Info Received on Assigned TF alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                |
      | Active/Inactive   | Active                |
      | Status            | Assigned              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I select key action "Request Info Sanctions" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Further Information Required |
    And I fill the comment, reason and hit save on "Further Information Required" and Comment screen
    Then I assert that Alert status is "Pending RFI"
    And I assert audit log contains the following entries
      | Test comment                 |
      | Request Info Sanctions       |
      | System User                  |
      | Assigned                     |
      | Pending RFI                  |
      | Further Information Required |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action "Info Received" on Alert Details Page TF without remembering the alert ID
    And I verify the reasons available
      | Information Received |
    And I fill the comment, reason and hit save on "Information Received" and Comment screen
    And I assert that Alert status is "Assigned"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment         |
      | Info Received        |
      | System User          |
      | Pending RFI          |
      | Assigned             |
      | Information Received |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_02
  Scenario Outline: Testing Request Info Sanctions and Info Received on active alerts with a user with sufficient permissions (initial status and permission pairwise test)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                |
      | Active/Inactive   | Active                |
      | Status            | <status>              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I select key action "Request Info Sanctions" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Alert status is "Pending RFI"
    And I select key action "Info Received" on Alert Details Page TF without remembering the alert ID
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I assert that Alert status is "<status>"

    Examples:
      | user                                 | status                    |
      | 0101800_tf_competence_center_manager | New                       |
      | 0101800_tf_compliance_audit          | Assigned                  |
      | 0101800_tf_qa_team                   | Linked                    |
      | tf_compliance_audit                  | QA Review (WLM TF)        |
      | tf_first_level_control               | QA Review (WLM TF) (M)    |
      | tf_governance_2                      | QA Review (WLM TF) (L2)   |
      | tf_second_level_control              | To Be Escalated To L2     |
      | 0101800_tf_competence_center_manager | Under Investigation L2    |
      | 0101800_tf_l1_analyst_checker        | Block Proposed L2 (M)     |
      | 0101800_tf_l1_analyst_maker          | Block Investigation L2    |
      | 0101800_tf_l1_supervisor             | Release Proposed L2 (M)   |


  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_02
  Scenario Outline: Checking if user with enough permissions cannot perform Request Info Sanctions on an inactive TF Alert (initial status test, negative)
    When I log in as "0101800_tf_l1_analyst_maker" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                |
      | Active/Inactive   | <active>              |
      | Status            | <status>              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Request Info Sanctions" action is absent or not clickable

    Examples:
      | active   | status                      |
      | Active   | Pending RFI                 |
      | Inactive | Released L1                 |
      | Inactive | Released L1 (M)             |
      | Inactive | Linked - Released L2        |
      | Inactive | Linked - Blocked L2         |
      | Inactive | Blocked L1 (M)              |
      | Inactive | Blocked L2                  |
      | Inactive | Released L2                 |
      | Inactive | Blocked and Rejected L1 (M) |
      | Inactive | Blocked and Rejected L2     |
      | Inactive | Blocked and Freezed L2      |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_02
  Scenario Outline: Checking if user without enough permissions cannot perform Request Info on a Assigned TF Alert (permission test, negative)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                |
      | Active/Inactive   | Active                |
      | Status            | Assigned              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Request Info Sanctions" action is absent or not clickable

    Examples:
      | user |
