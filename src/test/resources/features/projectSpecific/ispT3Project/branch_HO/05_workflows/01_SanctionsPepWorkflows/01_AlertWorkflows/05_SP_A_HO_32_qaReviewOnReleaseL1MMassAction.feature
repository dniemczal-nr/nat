#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_S1anctionsPepWorkflows_01_AlertWorkflows_32 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_32
  # DEL-07 Chapter: 2.3.3.40
  # Can be done by NM L1 Analyst Maker???
Feature: 05 SP Alert HO Workflows - 32 - QA Review on a Released L1 (M) S&P alert (mass action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the QA Review (mass action) workflow as a user that has the access to it
    #TODO - users!
    When I log into NetReveal as "0101800_nm_l1_analyst_maker_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Inactive        |
      | Status          | Released L1 (M) |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select and remember multiple available checkbox on All Alerts Page
    And I click on Open for QA (S&P) mass action
    And I select key action type: "QA Review"
    And I verify the reasons available
      | All |
    And I fill the comment, reason and hit save on "All" and Comment screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I assert that Alert status is "QA Review (WLM SP) (M)"
    And I assert that the last updated by field is filled with "0101800_nm_l1_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "All" is present on Alert Audit Log page
    And I assert that following action: "QA Review" is present on Alert Audit Log page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I search for the second remembered alert on All alerts screen and open it
    Then I assert that Alert status is "QA Review (WLM SP) (M)"
    And I assert that the last updated by field is filled with "0101800_nm_l1_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "All" is present on Alert Audit Log page
    And I assert that following action: "QA Review" is present on Alert Audit Log page