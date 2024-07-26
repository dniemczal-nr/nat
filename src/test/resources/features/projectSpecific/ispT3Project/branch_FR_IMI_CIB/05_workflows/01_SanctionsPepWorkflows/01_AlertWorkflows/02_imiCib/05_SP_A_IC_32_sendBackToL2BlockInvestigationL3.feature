#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_32 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_32
  #  DEL-07 Chapter: 2.5.3.33
  # Can be done by NM L3 AML Officer
Feature: 05 SP Alert IC Workflows - 32 - Send back to L2 a Blocked Investigation L3 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send back to L2 an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Block Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Send back to L2"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Under Investigation L2"
    And I assert that Alert is assigned by the "<lastBy>"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "Send back to L2" is present on Alert Audit Log page

    Examples:
      | user                        | lastBy                      | reason                                            |
      | 0100871_nm_l3_aml_officer_1 | 0100871_nm_l3_aml_officer_1 | Additional Information Received From Other Source |
      | 0100871_nm_l3_aml_officer_1 | 0100871_nm_l3_aml_officer_1 | Additional Information Received From Business     |
      | 0100871_nm_l3_aml_officer_1 | 0100871_nm_l3_aml_officer_1 | Additional Alert                                  |
      | 0100871_nm_l3_aml_officer_1 | 0100871_nm_l3_aml_officer_1 | Other                                             |

  Scenario Outline: Checking if user without enough permissions cannot send back to l2
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Block Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Send back to L2" action is absent or not clickable

    Examples:
      | user                            |
      | 0100871_nm_l1_analyst_maker_1   |
      | 0100871_nm_l1_local_a_maker_1   |
      | 0100871_nm_l1_analyst_checker_1 |
      | 0100871_nm_l1_local_a_checker_1 |
      | 0100871_nm_l1_supervisor_1      |
      | 0100871_nm_l2_fiuac_ho_1        |
      | nm_governance_2                 |
      | 0100871_aml_com_audit_group_1   |
      | 0100871_nm_qa_team_1            |
