#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_58 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_58
  #  DEL-07 Chapter: 2.5.3.62
  # Can be done by NM QA Team
Feature: 05 SP Alert IC Workflows - 58 - Reopen a QA review L2 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can reopen an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                   |
      | Alert ID        | WS%                     |
      | Active/Inactive | Active                  |
      | Status          | QA Review (WLM SP) (L2) |
      | Type/Sub-Type   | Sanctions & PEP         |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Reopen"
    And I fill the comment, reason and hit save on "Suspected Match" and Comment screen
    Then I assert that Alert status is "To Be Escalated To L2 (S)"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the alert is assigned to a "<lastBy>" if it was unassigned
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the alert is assigned by a "<lastBy>" if it was unassigned
    And I assert that the last updated by field is filled with "<lastBy>"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Suspected Match" is present on Alert Audit Log page
    And I assert that following action: "Reopen" is present on Alert Audit Log page

    Examples:
      | user                 | lastBy               |
      | 0100871_nm_qa_team_1 | 0100871_nm_qa_team_1 |

  Scenario Outline: Checking if user without enough permissions cannot reopen an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                   |
      | Alert ID        | WS%                     |
      | Active/Inactive | Active                  |
      | Status          | QA Review (WLM SP) (L2) |
      | Type/Sub-Type   | Sanctions & PEP         |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Reopen" action is absent or not clickable

    Examples:
      | user                            |
      | 0100871_nm_l1_analyst_maker_1   |
      | 0100871_nm_l1_local_a_maker_1   |
      | 0100871_nm_l1_analyst_checker_1 |
      | 0100871_nm_l1_local_a_checker_1 |
      | 0100871_nm_l1_supervisor_1      |
      | 0100871_nm_l2_fiuac_ho_1        |
      | 0100871_nm_l3_aml_officer_1     |
      | nm_governance_2                 |
      | 0100871_aml_com_audit_group_1   |
