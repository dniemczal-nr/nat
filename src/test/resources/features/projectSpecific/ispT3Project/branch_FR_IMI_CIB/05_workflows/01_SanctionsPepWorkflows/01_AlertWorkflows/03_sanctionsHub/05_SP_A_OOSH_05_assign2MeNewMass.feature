#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_05 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_05
Feature: 05 SP Alert OOSH Workflows - 05 - Assign to me a new S&P alert (mass action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the assign to me (key action) workflow as a user that has the access to it
    When I log into NetReveal as "0108684_nm_l1_local_a_maker_1"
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
    And I assert that Alert is assigned to "0108684_nm_l1_local_analyst_maker_1"
    And I assert that Alert is assigned by the "0108684_nm_l1_local_analyst_maker_1"
    And I assert that the last updated by field is filled with "0108684_nm_l1_local_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following reason: "Investigation Needed" is present on Alert Audit Log page
    And I assert that following action: "Assign to me" is present on Alert Audit Log page
