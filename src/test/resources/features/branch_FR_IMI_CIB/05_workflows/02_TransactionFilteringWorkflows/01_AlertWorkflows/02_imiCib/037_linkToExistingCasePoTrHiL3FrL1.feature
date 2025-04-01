#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_037 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_037
Feature: 05 TF Alert IC Workflows - 037 - Link to Existing Case on Possible True Hit L3 From L1 TF Alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_02
  Scenario: Prepare the case to be linked (transaction filtering)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | NewCaseName           |
      | Description       | NewCaseDescription    |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | Shared                |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation L2" on Case Details Page

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_02
  Scenario: Testing Link to Existing Case on Possible True Hit L3 From L1 alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                        |
      | Type/Sub-Type   | Transaction Filtering        |
      | Alert ID        | WS%                          |
      | Active/Inactive | Active                       |
      | Status          | Possible True Hit L3 From L1 |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Link to Existing Case" on Alert Details Page TF without remembering the alert ID
    And I am searching for all Cases in status "Under Investigation L2" and type "Transaction Filtering" on All Cases Page
    And I select the first available case on search for cases worfkflow screen
    And I verify the reasons available
      | Regrouping of Alerts |
    And I fill the comment, reason and hit save on "Regrouping of Alerts" and Comment screen
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I am going back to current Alert
    And I assert that Alert status is "Linked"
    And I assert TF alert is last updated by "System User"
    And I assert audit log contains the following entries
      | Test comment                 |
      | Link to Existing Case        |
      | System User                  |
      | Possible True Hit L3 From L1 |
      | Linked                       |
      | Regrouping of Alerts         |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_02
  Scenario Outline: Testing Link to Existing Case action with a user with sufficient permissions (permission test)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                        |
      | Type/Sub-Type   | Transaction Filtering        |
      | Alert ID        | WS%                          |
      | Active/Inactive | Active                       |
      | Status          | Possible True Hit L3 From L1 |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Link to Existing Case" on Alert Details Page TF without remembering the alert ID
    And I am searching for all Cases in status "Under Investigation L2" and type "Transaction Filtering" on All Cases Page
    And I select the first available case on search for cases worfkflow screen
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I am going back to current Alert
    And I assert that Alert status is "Linked"

    Examples:
      | user                           |
      | 0108684_tf_l2_fiuac_ho_maker_1 |

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_02
  Scenario Outline: Checking if user without enough permissions cannot perform alert Link to Existing case on an Possible True Hit L3 From L1 Alert (permission test, negative)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                        |
      | Type/Sub-Type   | Transaction Filtering        |
      | Alert ID        | WS%                          |
      | Active/Inactive | Active                       |
      | Status          | Possible True Hit L3 From L1 |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I assert that "Link to Existing Case" action is absent or not clickable

    Examples:
      | user                                      |
      | 0108684_tf_l1_analyst_maker_1             |
      | 0108684_tf_l1_analyst_checker_1           |
      | 0108684_tf_l1_supervisor_1                |
      | 0108684_tf_l2_fiuac_ho_checker_1          |
      | 0108684_tf_l2_local_analyst_maker_1       |
      | 0108684_tf_l2_local_aml_officer_checker_1 |
      | 0108684_tf_l1_local_aml_officer_maker_1   |
      | 0108684_tf_l1_local_aml_officer_checker_1 |
      | 0108684_tf_l3_aml_function_1              |
      | tf_first_level_control_1                  |
      | tf_second_level_control_1                 |
      | tf_third_level_control_1                  |
      | tf_governance 2                           |
      | tf_compliance_audit_1                     |
      | 0108684_tf_compliance_audit_1             |
      | 0108684_tf_qa_team_1                      |
      | 0108684_tf_competence_center_manager_1    |
