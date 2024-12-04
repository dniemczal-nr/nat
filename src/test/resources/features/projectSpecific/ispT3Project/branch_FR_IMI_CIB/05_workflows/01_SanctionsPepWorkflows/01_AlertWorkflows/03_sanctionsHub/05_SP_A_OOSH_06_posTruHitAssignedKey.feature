#mvn clean verify -Dcucumber.filter.tags=@OOSH_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_06 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_06
Feature: 05 SP Alert OOSH Workflows - 06 - Possible true hit on an Assigned S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Possible true hit (key action) workflow as NM L1 Analyst Maker user
    When I log in as "0108684_nm_l1_local_a_maker_1" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01) Possible True Match (PTM)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    And I select key action type: "Possible true hit"
    And I verify the reasons available
      | Suspected Match |
    And I fill the comment, reason and hit save on "Suspected Match" and Comment screen
    Then I assert that Alert status is "Possible True Hit"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0108684_nm_l1_local_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Suspected Match" is present on Alert Audit Log page
    And I assert that following action: "Possible true hit" is present on Alert Audit Log page

  Scenario Outline: Checking if NM L1 Analyst Maker user can perform Possible true hit on an Assigned Alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01) Possible True Match (PTM)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    And I select key action type: "Possible true hit"
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "Possible True Hit"

    Examples:
      | user                          |
      | 0108684_nm_l1_local_a_maker_1 |

  Scenario Outline: Checking if user without relevant permissions cannot perform Possible true hit on an Assigned Alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Possible true hit" action is absent or not clickable

    Examples:
      | user                             |
      | 0108684_nm_l1_local_a_checker_1  |
      | 0108684_nm_l1_local_supervisor_1 |
      | 0108684_nm_l2_fiuac_ho_1         |
      | 0108684_nm_l2_aml_officer_1      |
      | 0108684_aml_com_audit_group_1    |
      | 0108684_nm_qa_team_1             |
      | nm_aml_compliance_audit_group    |
      | nm_governance_2                  |
