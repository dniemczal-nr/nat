#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_S1anctionsPepWorkflows_01_AlertWorkflows_14 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_14
  # DEL-07 Chapter: 2.3.3.19
  # Can be done by NM L1 Analyst Maker???
Feature: 05 SP Alert HO Workflows - 14 - Link to New Case on an Under Investigation L2 S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Link to New Case on an Under Investigation L2 alert (key action) workflow as a user that has the access to it
    #TODO - users!
    When I log into NetReveal as "0101800_nm_l1_analyst_maker_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Link to New Case"
    And I verify the reasons available
      | Doubt Present          |
      | Alert Must be Reported |
    And I fill the comment, reason and hit save on "Doubt Present" and Comment screen
    # Create case
    And I create a new WLM case with following data and save
      | field             | value              |
      | Name              | NewCaseName        |
      | Description       | NewCaseDescription |
      | Type/Sub-Type     | Sanctions & PEP    |
      | Organization Unit | Shared             |
    Then I assert that Workflow completion success message is visible on Confirmation page
    #Navigate back to alert
    And I am going back to current Alert
    Then I assert that Alert status is "Linked"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0101800_nm_l1_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Doubt Present" is present on Alert Audit Log page
    And I assert that following action: "Link to New Case" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can Link to New Case on an Under Investigation L2 Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Link to New Case"
    And I fill the comment, reason and hit save on "Doubt Present" and Comment screen
    And I create a new WLM case with following data and save
      | field             | value              |
      | Name              | NewCaseName        |
      | Description       | NewCaseDescription |
      | Type/Sub-Type     | Sanctions & PEP    |
      | Organization Unit | Shared             |
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I am going back to current Alert
    Then I assert that Alert status is "Linked"

    Examples:
      | user                          |
      | 0101800_nm_l1_local_a_maker_1 |
      | 0101800_nm_l1_analyst_maker_1 |

  Scenario Outline: Checking if user without relevant permissions cannot perform Link to New Case on an Under Investigation L2 Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Link to New Case" action is absent or not clickable

    Examples:
      | user                            |
      | 0101800_nm_l1_analyst_checker_1 |
      | 0101800_nm_l1_local_a_checker_1 |
      | 0101800_nm_l1_supervisor_1      |
      | 0101800_nm_l2_fiuac_ho_1        |
      | 0101800_aml_com_audit_group_1   |
      | 0101800_nm_qa_team_1            |
      | nm_governance_2                 |
