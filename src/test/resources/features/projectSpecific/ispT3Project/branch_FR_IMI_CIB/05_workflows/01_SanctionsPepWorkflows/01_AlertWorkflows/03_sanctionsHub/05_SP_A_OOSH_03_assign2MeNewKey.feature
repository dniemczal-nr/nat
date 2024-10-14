#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_03 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_03
  # DEL-07 Chapter: 2.7.3.3
Feature: 05 SP Alert OOSH Workflows - 03 - Assign to me a new S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the assign to me (key action) workflow as a user that has the access to it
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
    And I select key action type: "Assign to me"
    Then I assert that Alert status is "Assigned"
    And I assert that Alert is assigned to "0108684_nm_l1_analyst_maker_1"
    And I assert that Alert is assigned by the "0108684_nm_l1_analyst_maker_1"
    And I assert that the last updated by field is filled with "0108684_nm_l1_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following reason: "Investigation Needed" is present on Alert Audit Log page
    And I assert that following action: "Assign to me" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can perform 'assign to me' (key action) on an Alert 
    When I log into NetReveal as "<user>"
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
    And I select key action type: "Assign to me"
    Then I assert that Alert status is "Assigned"

    Examples:
      | user                          |
      | 0108684_nm_l1_analyst_maker_1 |

  Scenario Outline: Checking if user without relevant permissions cannot perform 'assign to me' (key action) on an alert 
    When I log into NetReveal as "<user>"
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
    And I assert that "Assign to me" action is absent or not clickable

    Examples:
      | user                            |
      | 0108684_nm_l1_analyst_checker_1  |
      | 0108684_nm_l1_local_a_maker_1    |
      | 0108684_nm_l1_local_a_checker_1  |
      | 0108684_nm_l1_supervisor_1       |
      | 0108684_nm_l1_local_supervisor_1 |
      | 0108684_nm_l2_fiuac_ho_1         |
      | 0108684_nm_l2_aml_officer_1      |
      | 0108684_nm_l3_aml_officer_1      |
      | 0108684_aml_com_audit_group_1    |
      | 0108684_nm_qa_team_1             |
      | nm_aml_compliance_audit_group    |
      | nm_governance_2                  |
