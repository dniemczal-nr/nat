#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_25 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_25
  #  DEL-07 Chapter: 2.5.3.26
  # Can be done by NM L1 Analyst Maker, NM L1 Analyst Checker, NM L1 Supervisor, NM L2 FIUAC HO, NM L3 Aml Officer
Feature: 05 SP Alert IC Workflows - 25 - Request info on an S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Request information on an Alert (key action)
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
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Request info"
    And I click on stay on this alert checkbox
    And I fill the comment, reason and hit save on "Further Information Required" and Comment screen
    Then I assert that Alert status is "Pending RFI"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I save the alert ID in the file "<filename>"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Further Information Required" is present on Alert Audit Log page
    And I assert that following action: "Request info" is present on Alert Audit Log page

    Examples:
      | user                                  | lastBy                                | filename             | status                            |
      | 0100871_nm_l1_analyst_maker_1         | 0100871_nm_l1_analyst_maker_1         | makerNew             | New                               |
      | 0100871_nm_l1_local_analyst_maker_1   | 0100871_nm_l1_local_analyst_maker_1   | makerLocalNew        | New                               |
      | 0100871_nm_l1_analyst_checker_1       | 0100871_nm_l1_analyst_checker_1       | checkerAssigned      | Assigned                          |
      | 0100871_nm_l1_local_analyst_checker_1 | 0100871_nm_l1_local_analyst_checker_1 | checkerLocalAssigned | Assigned                          |
      | 0100871_nm_l1_supervisor_1            | 0100871_nm_l1_supervisor_1            | superFalPos          | False Positive                    |
      | 0100871_nm_l2_fiuac_ho_1              | 0100871_nm_l2_fiuac_ho_1              | fiuacPosTruHit       | Possible True Hit                 |
      | 0100871_nm_l3_aml_officer_1           | 0100871_nm_l3_aml_officer_1           | amlLinked            | Linked                            |
      | 0100871_nm_l1_analyst_maker_1         | 0100871_nm_l1_analyst_maker_1         | makerPending         | Pending                           |
      | 0100871_nm_l1_analyst_checker_1       | 0100871_nm_l1_analyst_checker_1       | checkerUInvL1        | Under Investigation L1            |
      | 0100871_nm_l1_supervisor_1            | 0100871_nm_l1_supervisor_1            | superQaL1            | QA Review (WLM SP)                |
      | 0100871_nm_l1_supervisor_1            | 0100871_nm_l1_supervisor_1            | superQaL2            | QA Review (WLM SP) (L2)           |
      | 0100871_nm_l1_supervisor_1            | 0100871_nm_l1_supervisor_1            | superQaL3            | QA Review (WLM SP) (L3)           |
      | 0100871_nm_l2_fiuac_ho_1              | 0100871_nm_l2_fiuac_ho_1              | fiuactoBeEscL2       | To Be Escalated To L2             |
      | 0100871_nm_l3_aml_officer_1           | 0100871_nm_l3_aml_officer_1           | amltoBeEscL2S        | To Be Escalated To L2 (S)         |
      | 0100871_nm_l1_supervisor_1            | 0100871_nm_l1_supervisor_1            | superUInvL2          | Under Investigation L2            |
      | 0100871_nm_l2_fiuac_ho_1              | 0100871_nm_l2_fiuac_ho_1              | fiuacBlPropL2        | Block Proposed L2                 |
      | 0100871_nm_l3_aml_officer_1           | 0100871_nm_l3_aml_officer_1           | amltoBlInvL3         | Block Investigation L3            |
      | 0100871_nm_l3_aml_officer_1           | 0100871_nm_l3_aml_officer_1           | amltoBeEscL3         | To Be Escalated To L3             |
      | 0100871_nm_l1_supervisor_1            | 0100871_nm_l1_supervisor_1            | superUInvL3          | Under Investigation L3            |
      | 0100871_nm_l2_fiuac_ho_1              | 0100871_nm_l2_fiuac_ho_1              | fiuacescFrL1L3       | To Be Escalated From L1 To L3     |
      | 0100871_nm_l3_aml_officer_1           | 0100871_nm_l3_aml_officer_1           | amltoescFrL1L3S      | To Be Escalated From L1 To L3 (S) |

  Scenario Outline: Checking if user without enough permissions cannot request info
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
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I assert that "Request info" action is absent or not clickable

    Examples:
      | user                 |
      | 0100871_nm_qa_team_1 |

  Scenario Outline: Checking that the user cannot perform the request information workflow on inactive status
    When I log into NetReveal as "0100871_nm_l2_fiuac_ho_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | <status>        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I assert that "Request info" action is absent or not clickable

    Examples:
      | status               |
      | Released L1          |
      | Released L2          |
      | Released L3          |
      | Released L1 (S)      |
      | Linked - Released L2 |
      | Linked - Blocked L2  |
