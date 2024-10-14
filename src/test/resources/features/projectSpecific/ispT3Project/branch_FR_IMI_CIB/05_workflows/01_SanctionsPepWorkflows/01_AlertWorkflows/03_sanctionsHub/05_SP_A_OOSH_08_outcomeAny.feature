#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_08
Feature: 05 SP Alert OOSH Workflows - 08 - Outcome on any active S&P alert

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Outcome action workflow as NM L1 Analyst Maker Local
    When I log into NetReveal as "0108684_nm_l1_analyst_maker_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01) Possible True Match (PTM)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "New"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0108684_nm_l1_local_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following action: "Outcome" is present on Alert Audit Log page

  Scenario Outline: Testing the Outcome action workflow for users with permissions on various active statuses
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
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01) Possible True Match (PTM)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "<status>"
    And I go to audit log on WLM alert
    And I assert that following action: "Outcome" is present on Alert Audit Log page

    Examples:
      | user                             | status                  |
      | 0108684_nm_l1_local_a_maker_1    | New                     |
      | 0108684_nm_l1_local_a_maker_1    | Assigned                |
      | 0108684_nm_l1_local_a_maker_1    | Pending RFI             |
      | 0108684_nm_l1_local_a_checker_1  | Possible True Hit       |
      | 0108684_nm_l1_local_a_checker_1  | False Positive          |
      | 0108684_nm_l1_local_a_checker_1  | Pending                 |
      | 0108684_nm_l1_local_supervisor_1 | Under Investigation L1  |
      | 0108684_nm_l1_local_supervisor_1 | Linked                  |
      | 0108684_nm_l1_local_supervisor_1 | QA Review (WLM SP)      |
      | 0108684_nm_l2_aml_officer_1      | QA Review (WLM SP) (M)  |
      | 0108684_nm_l2_aml_officer_1      | QA Review (WLM SP) (L2) |
      | 0108684_nm_l2_aml_officer_1      | To Be Escalated To L2   |
      | 0108684_nm_l2_aml_officer_1      | Under Investigation L2  |