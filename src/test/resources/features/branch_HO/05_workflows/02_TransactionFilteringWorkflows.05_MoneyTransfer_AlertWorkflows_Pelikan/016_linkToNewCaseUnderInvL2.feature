#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_016 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_016
Feature: 05 TF Alert HO Workflows - 016 - Link to New Case on Under Investigation L2 TF Alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_02
  Scenario: Testing Link to New Case on Under Investigation L2 alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                  |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                |
      | Active/Inactive   | Active                 |
      | Status            | Under Investigation L2 |
      | Organization Unit | Intesa Sanpaolo        |
    And I select the non armament first not locked alert on All Alerts Page
    And I select key action "Link to New Case" on Alert Details Page TF
    And I verify the reasons available
      | Doubt Present          |
      | Alert Must be Reported |
    And I fill the comment, reason and hit save on "Alert Must be Reported" and Comment screen
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | NewCaseName           |
      | Description       | NewCaseDescription    |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Organization Unit | Intesa Sanpaolo       |
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I am going back to current Alert
    And I assert that Alert status is "Linked"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment           |
      | Link to New Case       |
      | System User            |
      | Under Investigation L2 |
      | Linked                 |
      | Alert Must be Reported |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_02
  Scenario Outline: Testing Link to new Case action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                  |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                |
      | Active/Inactive   | Active                 |
      | Status            | Under Investigation L2 |
      | Organization Unit | Intesa Sanpaolo        |
    And I select the non armament first not locked alert on All Alerts Page
    And I select key action "Link to New Case" on Alert Details Page TF
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | NewCaseName           |
      | Description       | NewCaseDescription    |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Organization Unit | Intesa Sanpaolo       |
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I am going back to current Alert
    And I assert that Alert status is "Linked"

    Examples:
      | user                         |
      | 0101800_tf_l2_fiuac_ho_maker |

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_02
  Scenario Outline: Checking if user without enough permissions cannot perform alert Link to New Case on an Under Investigation L2 Alert (permission test, negative)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                  |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                |
      | Active/Inactive   | Active                 |
      | Status            | Under Investigation L2 |
      | Organization Unit | Intesa Sanpaolo        |
    And I select the non armament first not locked alert on All Alerts Page
    And I assert that "Link to New Case" action is absent or not clickable

    Examples:
      | user                                 |
      | 0101800_tf_l1_analyst_maker          |
      | 0101800_tf_competence_center_manager |
      | 0101800_tf_compliance_audit          |
      | 0101800_tf_l1_analyst_checker        |
      | 0101800_tf_l1_supervisor             |
      | 0101800_tf_l2_fiuac_ho_checker       |
      | 0101800_tf_qa_team                   |
      | tf_compliance_audit                  |
      | tf_first_level_control               |
      | tf_governance_2                      |
      | tf_second_level_control              |
      | tf_third_level_control               |
