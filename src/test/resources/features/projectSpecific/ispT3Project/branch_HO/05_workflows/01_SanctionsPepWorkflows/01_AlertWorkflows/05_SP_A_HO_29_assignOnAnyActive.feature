#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_29 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_29
  # DEL-07 Chapter: 2.3.3.37
  # Can be done by NM L1 Analyst Maker
Feature: 05 SP Alert HO Workflows - 29 - Assign any active S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the assign any active alert(key action) workflow as a user that has the access to it
    When I log into NetReveal as "0101800_nm_l1_analyst_maker_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value             |
      | Alert ID        | WS%               |
      | Active/Inactive | Active            |
      | Status          | Possible True Hit |
      | Type/Sub-Type   | Sanctions & PEP   |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search for "0101800_nm_l1_analyst_maker_2" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Investigation Needed |
    And I fill the comment, reason and hit save on "Investigation Needed" and Comment screen
    Then I assert that Alert status is "Possible True Hit"
    And I assert that Alert is assigned to "0101800_nm_l1_analyst_maker_2"
    And I assert that Alert is assigned by the "0101800_nm_l1_analyst_maker_1"
    And I assert that the last updated by field is filled with "0101800_nm_l1_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Investigation Needed" is present on Alert Audit Log page
    And I assert that following action: "Assign" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can assign an Alert of expected status (key action)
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
    And I select key action type: "Assign"
    And I search for "<assignToSearch>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "Investigation Needed" and Comment screen
    Then I assert that Alert status is "<status>"

    Examples:
      | user                          | assignToSearch                | status         |
      | 0101800_nm_l1_local_a_maker_1 | 0101800_nm_l1_local%maker_2   | False Positive |
      | 0101800_nm_l1_analyst_maker_1 | 0101800_nm_l1_analyst_maker_2 | False Positive |

  Scenario Outline: Checking if user without relevant permissions cannot assign an Alert in expected status (key action)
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
    And I assert that "Assign" action is absent or not clickable

    Examples:
      | user                            | status         |
      | 0101800_nm_l1_analyst_checker_1 | False Positive |
      | 0101800_nm_l1_local_a_checker_1 | False Positive |
      | 0101800_nm_l1_supervisor_1      | False Positive |
      | 0101800_nm_l2_fiuac_ho_1        | False Positive |
      | 0101800_aml_com_audit_group_1   | False Positive |
      | 0101800_nm_qa_team_1            | False Positive |
      | nm_governance_2                 | False Positive |
