#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_02
  #  DEL-07 Chapter: 2.5.3.3
  # Can be done by NM L1 Analyst Maker

Feature: 05 SP Alert IC Workflows - 02 - Assign to me a new S&P alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'Assign to me' an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Sanctions & PEP |
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "<action>"
    Then I assert that Alert status is "Assigned"
    And I assert that Alert is assigned to "<assignedBy>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"
    And I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "<action>" is present on Alert Audit Log page

    Examples:
      | user                                   | assignedBy                             | action       | reason               |
      | 0306900871_nm_l1_analyst_maker_1       | 0306900871_nm_l1_analyst_maker_1       | Assign to me | Investigation Needed |
      | 0306900871_nm_l1_local_analyst_maker_1 | 0306900871_nm_l1_local_analyst_maker_1 | Assign to me | Investigation Needed |

  Scenario Outline: Checking if user without enough permissions cannot perform alert assignment
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Sanctions & PEP |
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign to me" action is absent or not clickable

    Examples:
      | user                                     |
      | 0306900871_nm_l1_analyst_checker_1       |
      | 0306900871_nm_l1_local_analyst_checker_1 |
      | 0306900871_nm_l1_supervisor_1            |
      | 0306900871_nm_l2_fiuac_ho_1              |
      | 0306900871_nm_l3_aml_officer_1           |
      #TODO #TODO | nm Governance21      |
      | 0306900871_aml_compliance_audit_group_1  |
      | 0306900871_nm_qa_team_1                  |
