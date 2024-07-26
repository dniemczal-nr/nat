#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_03
  #  DEL-07 Chapter: 2.5.3.3
  # Can be done by NM L1 Analyst Maker

Feature: 05 SP Alert IC Workflows - 03 - Assign to me a new S&P alert mass action functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'assign to me' a new Alert (mass action)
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
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Alert status is "Assigned"
    And I assert that Alert is assigned to "<assignedBy>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "<action>" is present on Alert Audit Log page

    Examples:
      | user                          | assignedBy                          | reason               | action       |
      | 0100871_nm_l1_analyst_maker_1 | 0100871_nm_l1_analyst_maker_1       | Investigation Needed | Assign to me |
      | 0100871_nm_l1_local_a_maker_1 | 0100871_nm_l1_local_analyst_maker_1 | Investigation Needed | Assign to me |
