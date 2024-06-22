#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_28 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_28
  #  DEL-07 Chapter: 2.5.3.29
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Alert IC Workflows - 28 - Propose block on a Under Investigation L2 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Propose block on an Alert (key action)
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
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Propose Block L2"
    And I click on stay on this alert checkbox
    And I fill the comment, reason, flag "<flag>" and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Block Proposed L2"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "Propose Block L2" is present on Alert Audit Log page

    Examples:
      | user                        | lastBy                      | reason                | flag               |
      | 0306900871_nm_l2_fiuac_ho_1 | 0306900871_nm_l2_fiuac_ho_1 | Confirmed as Relevant | RCA                |
      | 0306900871_nm_l2_fiuac_ho_1 | 0306900871_nm_l2_fiuac_ho_1 | Confirmed as Relevant | SANCTIONED         |
      | 0306900871_nm_l2_fiuac_ho_1 | 0306900871_nm_l2_fiuac_ho_1 | Confirmed as Relevant | ON OTHER WATCHLIST |
      | 0306900871_nm_l2_fiuac_ho_1 | 0306900871_nm_l2_fiuac_ho_1 | Confirmed as Relevant | PEP                |

  Scenario Outline: Checking if user without enough permissions cannot propose block on alert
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
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I assert that "Propose Block L2" action is absent or not clickable

    Examples:
      | user                                     |
      | 0306900871_nm_l1_analyst_maker_1         |
      | 0306900871_nm_l1_local_analyst_maker_1   |
      | 0306900871_nm_l1_analyst_checker_1       |
      | 0306900871_nm_l1_local_analyst_checker_1 |
      | 0306900871_nm_l1_supervisor_1            |
      | 0306900871_nm_l3_aml_officer_1           |
      #TODO | nm Governance21      |
      | 0306900871_aml_compliance_audit_group_1  |
      | 0306900871_nm_qa_team_1                  |
