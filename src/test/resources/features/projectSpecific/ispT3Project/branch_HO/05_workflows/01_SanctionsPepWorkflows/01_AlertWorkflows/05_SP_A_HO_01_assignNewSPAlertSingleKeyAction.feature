#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_01
  # DEL-07 Chapter: 2.3.3.2
  # Can be done by NM L1 Analyst Maker
Feature: 05 SP Alert HO Workflows - 01 - Assign a new S&P alert (mass action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign an Alert (key action)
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
    And I select and remember multiple available checkbox on All Alerts Page
    And I click on assign alerts button on All Alerts Page
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I assert that Alert status is "Assigned"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"
    And I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "<action>" is present on Alert Audit Log page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the second remembered alert on All alerts screen and open it
    Then I assert that Alert status is "Assigned"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"
    And I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "<action>" is present on Alert Audit Log page

    Examples:
      | user                          | assignedBy                    | assignToUser                  | reason               | action |
      | 0100871_nm_l1_analyst_maker_1 | 0100871_nm_l1_analyst_maker_1 | 0100871_nm_l1_analyst_maker_2 | Investigation Needed | Assign |
