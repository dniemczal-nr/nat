#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_16 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_OOSH_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_OOSH_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_17
Feature: Assign to L1 supervisor on a Pending S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Assign to L1 supervisor on a Pending alert (key action) workflow as a user that has the access to it
    When I log into NetReveal as "0108684_nm_l1_local_supervisor_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Pending         |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign to L1 supervisor"
    And I search for "0108684_nm_l1_local_supervisor_2" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | To be reviewed by supervisor |
    And I fill the comment, reason and hit save on "To be reviewed by supervisor" and Comment screen
    Then I assert that Alert status is "Under Investigation L1"
    And I assert that Alert is assigned to "0108684_nm_l1_local_supervisor_2"
    And I assert that Alert is assigned by the "0108684_nm_l1_local_supervisor_1"
    And I assert that the last updated by field is filled with "0108684_nm_l1_local_supervisor_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "To be reviewed by supervisor" is present on Alert Audit Log page
    And I assert that following action: "Assign to L1 supervisor" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can perform Assign to L1 supervisor on a Pending Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Pending         |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign to L1 supervisor"
    And I search for "<assignToSearch>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "To be reviewed by supervisor" and Comment screen
    Then I assert that Alert status is "Under Investigation L1"

    Examples:
      | user                             | assignToSearch                   |
      | 0108684_nm_l1_local_supervisor_1 | 0108684_nm_l1_local_supervisor_2 |

  Scenario Outline: Checking if user without relevant permissions cannot perform Assign to L1 supervisor on a Pending Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Pending         |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign to L1 supervisor" action is absent or not clickable

    Examples:
      | user                            |
      | 0108684_nm_l1_analyst_maker_1   |
      | 0108684_nm_l1_analyst_checker_1 |
      | 0108684_nm_l1_local_a_maker_1   |
      | 0108684_nm_l1_local_a_checker_1 |
      | 0108684_nm_l1_supervisor_1      |
      | 0108684_nm_l2_fiuac_ho_1        |
      | 0108684_nm_l2_aml_officer_1     |
      | 0108684_nm_l3_aml_officer_1     |
      | 0108684_aml_com_audit_group_1   |
      | 0108684_nm_qa_team_1            |
      | nm_aml_compliance_audit_group   |
      | nm_governance_2                 |
    