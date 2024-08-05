#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_07 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_07
  # DEL-07 Chapter: 2.5.3.8 - Only a partial test, to be tested manually
  # Can be done by NM L1 Analyst Maker, Checker, Supervisor, L2 FIUAC HO, L3 AML Officer
Feature: 05 SP Alert IC Workflows - 07 - Outcome on any S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform outcome on match on Assigned Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | <status>        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I remember alert status
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "<outcome>" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status did not change
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test" is present on Alert Audit Log page
    And I assert that following reason: "True Match" is present on Alert Audit Log page
    And I assert that following action: "Outcome and Reason" is present on Alert Audit Log page

    Examples:
      | user                            | lastBy                                | status                            | outcome                        |
      | 0100871_nm_l1_analyst_maker_1   | 0100871_nm_l1_analyst_maker_1         | New                               | (01) Possible True Match (PTM) |
      | 0100871_nm_l1_analyst_maker_1   | 0100871_nm_l1_analyst_maker_1         | Assigned                          | (01) Possible True Match (PTM) |
      | 0100871_nm_l1_analyst_checker_1 | 0100871_nm_l1_analyst_checker_1       | Pending RFI                       | (01) Possible True Match (PTM) |
      | 0100871_nm_l1_supervisor_1      | 0100871_nm_l1_supervisor_1            | Possible True Hit                 | (01) Possible True Match (PTM) |
      | 0100871_nm_l2_fiuac_ho_1        | 0100871_nm_l2_fiuac_ho_1              | False Positive                    | (01) Possible True Match (PTM) |
      | 0100871_nm_l3_aml_officer_1     | 0100871_nm_l3_aml_officer_1           | Pending                           | (07) True Match (TM)           |
      | 0100871_nm_l3_aml_officer_1     | 0100871_nm_l3_aml_officer_1           | Under Investigation L1            | (01) Possible True Match (PTM) |
      | 0100871_nm_l1_analyst_checker_1 | 0100871_nm_l1_analyst_checker_1       | QA Review (WLM SP)                | (01) Possible True Match (PTM) |
      | 0100871_nm_l1_supervisor_1      | 0100871_nm_l1_supervisor_1            | QA Review (WLM SP) (L2)           | (07) True Match (TM)           |
      | 0100871_nm_l2_fiuac_ho_1        | 0100871_nm_l2_fiuac_ho_1              | QA Review (WLM SP) (L3)           | (07) True Match (TM)           |
      | 0100871_nm_l3_aml_officer_1     | 0100871_nm_l3_aml_officer_1           | To Be Escalated To L2             | (07) True Match (TM)           |
      | 0100871_nm_l1_supervisor_1      | 0100871_nm_l1_supervisor_1            | To Be Escalated To L2 (S)         | (07) True Match (TM)           |
      | 0100871_nm_l1_analyst_maker_1   | 0100871_nm_l1_analyst_maker_1         | Under Investigation L2            | (07) True Match (TM)           |
      | 0100871_nm_l1_analyst_checker_1 | 0100871_nm_l1_analyst_checker_1       | Block Proposed L2                 | (07) True Match (TM)           |
      | 0100871_nm_l1_supervisor_1      | 0100871_nm_l1_supervisor_1            | Block Investigation L3            | (07) True Match (TM)           |
      | 0100871_nm_l2_fiuac_ho_1        | 0100871_nm_l2_fiuac_ho_1              | To Be Escalated To L3             | (07) True Match (TM)           |
      | 0100871_nm_l3_aml_officer_1     | 0100871_nm_l3_aml_officer_1           | Under Investigation L3            | (07) True Match (TM)           |
      | 0100871_nm_l1_local_a_checker_1 | 0100871_nm_l1_local_analyst_checker_1 | To Be Escalated From L1 To L3     | (07) True Match (TM)           |
      | 0100871_nm_l1_local_a_maker_1   | 0100871_nm_l1_local_analyst_maker_1   | To Be Escalated From L1 To L3 (S) | (07) True Match (TM)           |
