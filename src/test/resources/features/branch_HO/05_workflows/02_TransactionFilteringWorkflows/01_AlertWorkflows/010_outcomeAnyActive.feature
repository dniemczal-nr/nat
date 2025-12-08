#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_010 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_010
Feature: 05 TF Alert HO Workflows - 010 - Outcome on any active TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario: Testing outcome evaluation on any active status alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | New                   |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I remember the TF assigned to and assigned by users
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    Then I assert that Alert status is "New"
    And I assert TF alert is last updated by "admin lastname"
    And I assert TF alert assigned by not changed
    And I assert TF alert assigned to not changed
    And I assert audit log contains the following entries
      | Test        |
      | Outcome     |
      | System User |
      | New         |
      | New         |
      | (01)        |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
    @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario Outline: Testing the Outcome action workflow for users with permissions on various active statuses (permission and initial status test)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | <status>              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    Then I assert that Alert status is "<status>"

    # TODO: Update user to match HO environment
    Examples:
      | user                                    | status                            |
      | 0100871_tf_l1_analyst_maker             | New                               |
      | 0100871_tf_l1_analyst_maker             | Assigned                          |
      | 0100871_tf_l1_analyst_checker           | Pending                           |
      | 0100871_tf_l1_supervisor                | Pending Review L3 (C) (FL 2)      |
      | 0100871_tf_l2_fiuac_ho_maker            | Stop Investigation AMLO From L1   |
      | 0100871_tf_l2_fiuac_ho_checker          | Stop Investigation L3             |
      | 0100871_tf_l1_local_aml_officer_maker   | Pending L3 From L1                |
      | 0100871_tf_l1_local_aml_officer_checker | Release Proposed L2 (M)           |
      | 0100871_tf_l3_aml_function              | Under Investigation L1            |
      | 0100871_tf_l1_analyst_maker             | Linked                            |
      | 0100871_tf_l1_analyst_checker           | QA Review (WLM TF)                |
      | 0100871_tf_l1_supervisor                | QA Review (WLM TF) (M)            |
      | 0100871_tf_l2_fiuac_ho_maker            | QA Review (WLM TF) (AMLO)         |
      | 0100871_tf_l2_fiuac_ho_checker          | QA Review (WLM TF) (L2)           |
      | 0100871_tf_l1_local_aml_officer_maker   | QA Review (WLM TF) (L3)           |
      | 0100871_tf_l1_local_aml_officer_checker | QA Review (WLM TF) (L3 From L1)   |
      | 0100871_tf_l3_aml_function              | To Be Escalated To L2             |
      | 0100871_tf_l1_analyst_maker             | To Be Escalated From L1 To L3     |
      | 0100871_tf_l1_analyst_checker           | To Be Escalated To L2 (S)         |
      | 0100871_tf_l1_supervisor                | Under Investigation L2            |
      | 0100871_tf_l2_fiuac_ho_maker            | Under Investigation L3 From L1    |
      | 0100871_tf_l2_fiuac_ho_checker          | Under Investigation L3 (M) (FL 2) |
      | 0100871_tf_l1_local_aml_officer_maker   | Under Investigation AMLO From L1  |
      | 0100871_tf_l1_local_aml_officer_checker | Under Investigation AMLO L3       |
      | 0100871_tf_l3_aml_function              | False Positive                    |
      | 0100871_tf_l1_analyst_maker             | False Positive L3 From L1         |
      | 0100871_tf_l1_analyst_checker           | False Positive L3 (M) (FL 2)      |
      | 0100871_tf_l1_supervisor                | Possible True Hit                 |
      | 0100871_tf_l2_fiuac_ho_maker            | Possible True Hit L3 From L1      |
      | 0100871_tf_l2_fiuac_ho_checker          | Possible True Hit L3 (M)          |
      | 0100871_tf_l1_local_aml_officer_maker   | Stop Proposed L2 (M)              |
      | 0100871_tf_l1_local_aml_officer_checker | Stop Proposed L2 (C)              |
      | 0100871_tf_l3_aml_function              | To Be Escalated To L3             |
