#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_10
  #  DEL-07 Chapter: 2.5.3.48
  #TODO check for other users, check for inactive statuses (negative)
  # Can be done by NM L1 Analyst Maker, NM L1 Analyst Checker, NM L1 Supervisor, NM L2 FIUAC HO, NM L3 AML Officer
Feature: 05 SP Alert IC Workflows - 10 - Edit any active S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can edit an Active Alert (key action)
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
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I update due date with a date "30" days from now
    And I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "<status>"
    And I check due date with for a date "30" days from now
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Other" is present on Alert Audit Log page
    And I assert that following action: "Edit" is present on Alert Audit Log page

    Examples:
      | user                                     | lastBy                                   | status                            |
      | 0306900871_nm_l1_analyst_maker_1         | 0306900871_nm_l1_analyst_maker_1         | Assigned                          |
      | 0306900871_nm_l1_analyst_checker_1       | 0306900871_nm_l1_analyst_checker_1       | Pending RFI                       |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | Possible True Hit                 |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | False Positive                    |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | Pending                           |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | Under Investigation L1            |
      | 0306900871_nm_l1_analyst_maker_1         | 0306900871_nm_l1_analyst_maker_1         | Linked                            |
      | 0306900871_nm_l1_analyst_checker_1       | 0306900871_nm_l1_analyst_checker_1       | QA Review (WLM SP)                |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | QA Review (WLM SP) (L2)           |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | QA Review (WLM SP) (L3)           |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | To Be Escalated To L2             |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | To Be Escalated To L2 (S)         |
      | 0306900871_nm_l1_analyst_maker_1         | 0306900871_nm_l1_analyst_maker_1         | Under Investigation L2            |
      | 0306900871_nm_l1_analyst_checker_1       | 0306900871_nm_l1_analyst_checker_1       | Block Proposed L2                 |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | Block Investigation L3            |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | To Be Escalated To L3             |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | Under Investigation L3            |
      | 0306900871_nm_l1_local_analyst_maker_1   | 0306900871_nm_l1_local_analyst_maker_1   | To Be Escalated From L1 To L3     |
      | 0306900871_nm_l1_local_analyst_checker_1 | 0306900871_nm_l1_local_analyst_checker_1 | To Be Escalated From L1 To L3 (S) |
