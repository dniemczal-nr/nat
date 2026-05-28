#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TransactionFilteringWorkflows_02_WU_AlertWorkflows_02
    # Can be done by TF L1 Analyst Maker
Feature: 05 TF WU Alert HO Workflows - 02 - Assign a new TF WU alert (mass action)

  Background:
    Given I open NetReveal Environment

  Scenario: Checking if user with permissions can assign an Alert (key action)
    When I log in as "0101800_tf_l1_analyst_maker" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WWR%            |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Western Union   |
    And I select and remember multiple available checkbox on All Alerts Page
    And I click on assign alerts button on All Alerts Page
    And I search for "0101800TF L2 FIUAC HO Maker" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Investigation Needed |
    And I fill the comment, reason and hit save on "Investigation Needed" and Comment screen
    And I assert that Workflow completion success message is visible on Alert Details Page