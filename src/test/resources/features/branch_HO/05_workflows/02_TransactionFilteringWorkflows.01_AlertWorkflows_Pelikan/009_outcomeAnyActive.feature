#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_Pelikan_009 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_Pelikan
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_Pelikan_009
Feature: 05 TF Alert HO Workflows - 009 - Outcome on any active TF alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_Pelikan_full_01
  Scenario: Testing outcome evaluation on any active status alert as admin (permissionless)
    When I log into NetReveal as "admin"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | New                   |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I remember the TF assigned to and assigned by users
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    Then I assert that Alert status is "New"
    And I assert TF alert is last updated by "System User"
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

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_Pelikan_full_01
  Scenario Outline: Testing the Outcome action workflow for users with permissions on various active statuses (permission and initial status test)
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | <status>              |
      | Organization Unit | Intesa Sanpaolo       |
    And I select the non armament first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    Then I assert that Alert status is "<status>"

    Examples:
      | user                           | status                            |
      | 0101800_tf_l1_analyst_maker    | New                               |
      | 0101800_tf_l1_analyst_checker  | Assigned                          |
      | 0101800_tf_l1_supervisor       | Pending RFI                       |
   #   | 0101800_tf_l2_fiuac_ho_maker   | Pending Review L3 (C) (FL 2)      |
     # | 0101800_tf_l2_fiuac_ho_checker | Stop Investigation AMLO From L1   |
     # | 0101800_tf_l1_analyst_maker    | Stop Investigation L3             |
     # | 0101800_tf_l1_analyst_checker  | Pending L3 From L1                |
      | 0101800_tf_l1_supervisor       | Release Proposed L2 (M)           |
     # | 0101800_tf_l2_fiuac_ho_maker   | Under Investigation L1            |
      | 0101800_tf_l2_fiuac_ho_checker | Linked                            |
      | 0101800_tf_l1_analyst_maker    | QA Review (WLM TF)                |
      | 0101800_tf_l1_analyst_checker  | QA Review (WLM TF) (M)            |
    #  | 0101800_tf_l1_supervisor       | QA Review (WLM TF) (AMLO)         |
      | 0101800_tf_l2_fiuac_ho_maker   | QA Review (WLM TF) (L2)           |
   #   | 0101800_tf_l2_fiuac_ho_checker | QA Review (WLM TF) (L3)           |
     # | 0101800_tf_l1_analyst_maker    | QA Review (WLM TF) (L3 From L1)   |
      | 0101800_tf_qa_team             | To Be Escalated To L2             |
   #   | 0101800_tf_l1_supervisor       | To Be Escalated From L1 To L3     |
    #   | 0101800_tf_l2_fiuac_ho_maker   | To Be Escalated To L2 (S)         |
      | 0101800_tf_l2_fiuac_ho_checker | Under Investigation L2            |
     # | 0101800_tf_l1_supervisor       | Under Investigation L3 From L1    |
    #  | 0101800_tf_l2_fiuac_ho_maker   | Under Investigation L3 (M) (FL 2) |
    #  | 0101800_tf_l2_fiuac_ho_checker | Under Investigation AMLO From L1  |
   #   | 0101800_tf_l1_analyst_maker    | Under Investigation AMLO L3       |
    #  | 0101800_tf_l1_analyst_checker  | False Positive                    |
     # | 0101800_tf_l1_supervisor       | False Positive L3 From L1         |
     # | 0101800_tf_l2_fiuac_ho_maker   | False Positive L3 (M) (FL 2)      |
      #| 0101800_tf_l2_fiuac_ho_checker | Possible True Hit                 |
    #  | 0101800_tf_l1_analyst_maker    | Possible True Hit L3 From L1      |
    #  | 0101800_tf_l1_analyst_checker  | Possible True Hit L3 (M)          |
      | 0101800_tf_l1_supervisor       | Block Proposed L2 (M)             |
      | 0101800_tf_qa_team             | Block Investigation L2            |
      # | 0101800_tf_l2_fiuac_ho_maker   | Stop Proposed L2 (C)              |
   #    | 0101800_tf_l2_fiuac_ho_checker | To Be Escalated To L3             |
