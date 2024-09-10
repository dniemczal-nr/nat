#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_S1anctionsPepWorkflows_01_AlertWorkflows_17 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_17
  # DEL-07 Chapter: 2.3.3.25
  # Can be done by NM L1 Analyst Maker???
Feature: 05 SP Alert HO Workflows - 25 - Unlink on an Linked S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Unlink on a Linked alert (key action) workflow as a user that has the access to it
    When I log into NetReveal as "0101800_nm_l2_fiuac_ho_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Linked          |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01) Possible True Match (PTM)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    And I select key action type: "Unlink"
    And I verify the reasons available
      | Irrelevant Re-groupment     |
      | Creation of a Specific Case |
    And I fill the comment, reason and hit save on "Irrelevant Re-groupment" and Comment screen
    Then I assert that Alert status is "Under Investigation L2"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0101800_nm_l2_fiuac_ho_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Irrelevant Re-groupment" is present on Alert Audit Log page
    And I assert that following action: "Unlink" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can perform Unlink on a Linked Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Linked          |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01) Possible True Match (PTM)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    And I select key action type: "Unlink"
    And I assert that following reason: "Irrelevant Re-groupment" is present on Alert Audit Log page
    Then I assert that Alert status is "Under Investigation L2"

    Examples:
      | user                     |
      | 0101800_nm_l2_fiuac_ho_1 |

  Scenario Outline: Checking if user without relevant permissions cannot perform Unlink on a Linked Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Linked          |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Unlink" action is absent or not clickable

    Examples:
      | user                            |
      | 0101800_nm_l1_analyst_checker_1 |
      | 0101800_nm_l1_analyst_maker_1   |
      | 0101800_nm_l1_supervisor_1      |
      | 0101800_aml_com_audit_group_1   |
      | 0101800_nm_qa_team_1            |
      | nm_governance_2                 |
