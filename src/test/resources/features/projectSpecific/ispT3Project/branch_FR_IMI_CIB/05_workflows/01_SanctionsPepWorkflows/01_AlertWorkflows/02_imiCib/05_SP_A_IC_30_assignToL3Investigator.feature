#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_30 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_30
  #  DEL-07 Chapter: 2.5.3.31
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Alert IC Workflows - 30 - Assign to L3 investigator a Block Proposed L2 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign an Alert to L3 Investigator (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value             |
      | Alert ID        | WS%               |
      | Active/Inactive | Active            |
      | Status          | Block Proposed L2 |
      | Type/Sub-Type   | Sanctions & PEP   |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign to L3 investigator"
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "Confirmed as relevant" and Comment screen
    Then I assert that Alert status is "Block Investigation L3"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Confirmed as relevant" is present on Alert Audit Log page
    And I assert that following action: "Assign to L3 investigator" is present on Alert Audit Log page

    Examples:
      | user                     | assignedBy               | assignToUser             |
      | 0100871_nm_l2_fiuac_ho_1 | 0100871_nm_l2_fiuac_ho_1 | 0100871_nm_l2_fiuac_ho_2 |

  Scenario Outline: Checking if user without enough permissions cannot assign to L3 investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value             |
      | Alert ID        | WS%               |
      | Active/Inactive | Active            |
      | Status          | Block Proposed L2 |
      | Type/Sub-Type   | Sanctions & PEP   |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign to L3 investigator" action is absent or not clickable

    Examples:
      | user                            |
      | 0100871_nm_l1_local_a_maker_1   |
      | 0100871_nm_l1_analyst_maker_1   |
      | 0100871_nm_l1_analyst_checker_1 |
      | 0100871_nm_l1_local_a_checker_1 |
      | 0100871_nm_l1_supervisor_1      |
      | 0100871_nm_l3_aml_officer_1     |
      | nm_governance_2                 |
      | 0100871_aml_com_audit_group_1   |
      | 0100871_nm_qa_team_1            |
