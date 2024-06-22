#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_26 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_26
  #  DEL-07 Chapter: 2.5.3.27
  # Can be done by NM L1 Analyst Maker, NM L1 Analyst Checker, NM L1 Supervisor, NM L2 FIUAC HO, NM L3 Aml Officer
  # Only new
Feature: 05 SP Alert IC Workflows - 26 - Info received on Pending RFI S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform Info received on an Alert (key action)
    When I log into NetReveal as "<user>"
    And I read the alert ID from the file "<filename>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I select key action type: "Info Received"
    And I click on stay on this alert checkbox
    And I fill the comment, reason and hit save on "Information Received" and Comment screen
    Then I assert that Alert status is "<status>"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Information Received" is present on Alert Audit Log page
    And I assert that following action: "Info Received" is present on Alert Audit Log page

    Examples:
      | user                                     | lastBy                                   | filename             | status                            |
      | 0306900871_nm_l1_analyst_maker_1         | 0306900871_nm_l1_analyst_maker_1         | makerNew             | New                               |
      | 0306900871_nm_l1_local_analyst_maker_1   | 0306900871_nm_l1_local_analyst_maker_1   | makerLocalNew        | New                               |
      | 0306900871_nm_l1_analyst_checker_1       | 0306900871_nm_l1_analyst_checker_1       | checkerAssigned      | Assigned                          |
      | 0306900871_nm_l1_local_analyst_checker_1 | 0306900871_nm_l1_local_analyst_checker_1 | checkerLocalAssigned | Assigned                          |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | superFalPos          | False Positive                    |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | fiuacPosTruHit       | Possible True Hit                 |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | amlLinked            | Linked                            |
      | 0306900871_nm_l1_analyst_maker_1         | 0306900871_nm_l1_analyst_maker_1         | makerPending         | Pending                           |
      | 0306900871_nm_l1_analyst_checker_1       | 0306900871_nm_l1_analyst_checker_1       | checkerUInvL1        | Under Investigation L1            |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | superQaL1            | QA Review (WLM SP)                |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | superQaL2            | QA Review (WLM SP) (L2)           |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | superQaL3            | QA Review (WLM SP) (L3)           |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | fiuactoBeEscL2       | To Be Escalated To L2             |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | amltoBeEscL2S        | To Be Escalated To L2 (S)         |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | superUInvL2          | Under Investigation L2            |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | fiuacBlPropL2        | Block Proposed L2                 |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | amltoBlInvL3         | Block Investigation L3            |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | amltoBeEscL3         | To Be Escalated To L3             |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | superUInvL3          | Under Investigation L3            |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | fiuacescFrL1L3       | To Be Escalated From L1 To L3     |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | amltoescFrL1L3S      | To Be Escalated From L1 To L3 (S) |

  Scenario Outline: Checking if user without enough permissions cannot receive information on an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Pending RFI     |
      | Type/Sub-Type   | Sanctions & PEP |
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I assert that "Info Received" action is absent or not clickable

    Examples:
      | user                    |
      | 0306900871_nm_qa_team_1 |
