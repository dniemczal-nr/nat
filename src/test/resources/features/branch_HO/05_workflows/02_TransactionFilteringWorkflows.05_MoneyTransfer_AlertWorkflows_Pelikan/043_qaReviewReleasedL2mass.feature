#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_043 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_043
Feature: 05 TF Alert HO Workflows - 043 - QA Review (mass) on Released L2 TF Money Transfer alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_05
  Scenario: Testing the QA Review (mass action) workflow as a user that has the access to it
    When I log in as "0101800_tf_qa_team" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                  |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                   |
      | Active/Inactive   | Inactive               |
      | Status            | Released L2            |
      | Organization Unit | Intesa Sanpaolo        |
    And I select and remember multiple available checkbox on All Alerts Page
    And I click on Open for QA (TF) mass action
    And I verify the reasons available
      | All |
    And I fill the comment, reason and hit save on "All" and Comment screen
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I assert that Alert status is "QA Review (WLM TF) (L2)"
    And I assert TF alert is last updated by "0101800TF QA Team"
    And I assert audit log contains the following entries
      | Test comment            |
      | QA Review (Mass action) |
      | 0101800TF QA Team       |
      | Released L2             |
      | QA Review (WLM TF) (L2) |
      | All                     |
    And I click on menu button
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I search for the second remembered alert on All alerts screen and open it
    Then I assert that Alert status is "QA Review (WLM TF) (L2)"
    And I assert TF alert is last updated by "0101800TF QA Team"
    And I assert audit log contains the following entries
      | Test comment            |
      | QA Review (Mass action) |
      | 0101800TF QA Team       |
      | Released L2             |
      | QA Review (WLM TF) (L2) |
      | All                     |
