#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_28 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_28
  # DEL-07 Chapter: 2.3.3.36
  # Can be done by NM L1 Analyst Maker???
Feature: 05 SP Alert HO Workflows - 28 - Assign to L2 a To Be Escalated to L2 (S) S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the assign to L2 (key action) workflow as a user that has the access to it
    #TODO users!!!
    When I log into NetReveal as "0101800_nm_l1_analyst_maker_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Alert ID        | WS%                       |
      | Active/Inactive | Active                    |
      | Status          | To Be Escalated to L2 (S) |
      | Type/Sub-Type   | Sanctions & PEP           |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign to L2"
    And I search for "0101800_nm_l1_analyst_maker_2" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | To be investigated |
    And I fill the comment, reason and hit save on "To be investigated" and Comment screen
    Then I assert that Alert status is "Under Investigation L2"
    And I assert that Alert is assigned to "0101800_nm_l1_analyst_maker_2"
    And I assert that Alert is assigned by the "0101800_nm_l1_analyst_maker_1"
    And I assert that the last updated by field is filled with "0101800_nm_l1_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "To be investigated" is present on Alert Audit Log page
    And I assert that following action: "Assign to L2" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can assign to L2 a To Be Escalated to L2 (S) Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Alert ID        | WS%                       |
      | Active/Inactive | Active                    |
      | Status          | To Be Escalated to L2 (S) |
      | Type/Sub-Type   | Sanctions & PEP           |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign to L2"
    And I search for "<assignToSearch>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "To be investigated" and Comment screen
    Then I assert that Alert status is "Under Investigation L2"

    Examples:
      | user                          | assignToSearch                |
      | 0101800_nm_l1_local_a_maker_1 | 0101800_nm_l1_local%maker_2   |
      | 0101800_nm_l1_analyst_maker_1 | 0101800_nm_l1_analyst_maker_2 |

  Scenario Outline: Checking if user without relevant permissions cannot assign to L2 a To Be Escalated to L2 (S) Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Alert ID        | WS%                       |
      | Active/Inactive | Active                    |
      | Status          | To Be Escalated to L2 (S) |
      | Type/Sub-Type   | Sanctions & PEP           |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign to L2" action is absent or not clickable

    Examples:
      | user                            |
      | 0101800_nm_l1_analyst_checker_1 |
      | 0101800_nm_l1_local_a_checker_1 |
      | 0101800_nm_l1_supervisor_1      |
      | 0101800_nm_l2_fiuac_ho_1        |
      | 0101800_aml_com_audit_group_1   |
      | 0101800_nm_qa_team_1            |
      | nm_governance_2                 |
