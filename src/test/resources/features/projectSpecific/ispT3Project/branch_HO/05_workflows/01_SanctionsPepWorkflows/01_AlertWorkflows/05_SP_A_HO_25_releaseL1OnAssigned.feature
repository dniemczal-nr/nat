#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_S1anctionsPepWorkflows_01_AlertWorkflows_25 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_25
  # DEL-07 Chapter: 2.3.3.33
  # Can be done by NM L1 Analyst Maker
Feature: 05 SP Alert HO Workflows - 25 - Release L1 on an Assigned S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Release L1 on an Assigned alert (key action) workflow as a user that has the access to it
    When I log into NetReveal as "0101800_nm_l1_analyst_maker_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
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
    And I select key action type: "Release L1"
    And I verify the reasons available
      | Recipient Not identified            |
      | Client Not Identified               |
      | Origin of Funds Not Identified      |
      | Destination of Funds Not Identified |
      | No Economic Justification           |
      | Schema Not Identified               |
      | Recipient Identified                |
      | Client Identified                   |
      | Origin of Funds Identified          |
      | Destination of Funds Identified     |
      | Economic Justification              |
      | Schema Identified                   |
      | Other                               |
    And I fill the comment, reason and hit save on "Other" and Comment screen
    Then I assert that Alert status is "Released L1 (M)"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0101800_nm_l1_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Other" is present on Alert Audit Log page
    And I assert that following action: "Release L1" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can perform Release L1 on an Assigned Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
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
    And I select key action type: "Release L1"
    And I assert that following reason: "Other" is present on Alert Audit Log page
    Then I assert that Alert status is "Released L1 (M)"

    Examples:
      | user                          |
      | 0101800_nm_l1_analyst_maker_1 |

  Scenario Outline: Checking if user without relevant permissions cannot perform Release L1 on an Assigned Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Release L1" action is absent or not clickable

    Examples:
      | user                            |
      | 0101800_nm_l1_analyst_checker_1 |
      | 0101800_nm_l1_supervisor_1      |
      | 0101800_nm_l2_fiuac_ho_1        |
      | 0101800_aml_com_audit_group_1   |
      | 0101800_nm_qa_team_1            |
      | nm_governance_2                 |
