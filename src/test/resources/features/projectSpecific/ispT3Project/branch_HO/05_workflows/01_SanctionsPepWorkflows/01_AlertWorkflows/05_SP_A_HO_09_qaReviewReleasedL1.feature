#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_09 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_09
  #  DEL-07 Chapter: 2.3.3.12
  # Can be done by NM QA Team
Feature: 05 SP Alert HO Workflows - 09 - QA Review a Released L1 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can QA Review an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Inactive        |
      | Status          | Released L1     |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "QA Review"
    And I click on stay on this alert checkbox
    And I fill the comment, reason and hit save on "All" and Comment screen
    Then I assert that Alert status is "QA Review (WLM SP)"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "All" is present on Alert Audit Log page
    And I assert that following action: "QA Review" is present on Alert Audit Log page

    Examples:
      | user                 | lastBy               |
      | 0100871_nm_qa_team_1 | 0100871_nm_qa_team_1 |

  Scenario Outline: Checking if user without enough permissions cannot perform QA review
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Inactive        |
      | Status          | Released L1     |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I assert that "QA Review" action is absent or not clickable

    Examples:
      | user                                 |
      | 0100871_nm_l1_analyst_maker_1        |
      | 0100871_nm_l1_analyst_checker_1      |
      | 0100871_nm_l1_supervisor_1           |
      | 0100871_nm_l2_fiuac_ho_1             |
      | nm_governance_2                      |
      | 0100871_aml_compliance_audit_group_1 |
