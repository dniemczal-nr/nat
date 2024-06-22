#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_52 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_52
  #  DEL-07 Chapter: 2.5.3.13
  # Can be done by NM QA Team
Feature: 05 SP Alert IC Workflows - 52 - Close a QA review S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Close an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value              |
      | Alert ID        | WS%                |
      | Active/Inactive | Active             |
      | Status          | QA Review (WLM SP) |
      | Type/Sub-Type   | Sanctions & PEP    |
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Close"
    And I click on stay on this alert checkbox
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Released L1"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I save the alert ID in the file "qaReview.txt"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "<action>" is present on Alert Audit Log page

    Examples:
      | user                    | lastBy                  | reason                  |
      | 0306900871_nm_qa_team_2 | 0306900871_nm_qa_team_2 | Match Confirmed Release |

  Scenario Outline: Checking if user without enough permissions cannot close an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value              |
      | Alert ID        | WS%                |
      | Active/Inactive | Active             |
      | Status          | QA Review (WLM SP) |
      | Type/Sub-Type   | Sanctions & PEP    |
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I assert that "Close" action is absent or not clickable

    Examples:
      | user                                     |
      | 0306900871_nm_l1_analyst_maker_1         |
      | 0306900871_nm_l1_local_analyst_maker_1   |
      | 0306900871_nm_l1_analyst_checker_1       |
      | 0306900871_nm_l1_local_analyst_checker_1 |
      | 0306900871_nm_l1_supervisor_1            |
      | 0306900871_nm_l2_fiuac_ho_1              |
      | 0306900871_nm_l3_aml_officer_1           |
      #TODO | nm Governance21      |
      | 0306900871_aml_compliance_audit_group_1  |
