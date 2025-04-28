#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_011 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_011
Feature: 05 TF Alert IC Workflows - 011 - QA review a released L1 TF alert (mass action)

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  Scenario: Testing the QA Review (mass action) workflow as a user that has the access to it
    When I log in as "0100871_tf_qa_team" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Alert ID        | WS%                   |
      | Active/Inactive | Inactive              |
      | Status          | Released L1           |
      | Type/Sub-Type   | Transaction Filtering |
    And I select and remember multiple available checkbox on All Alerts Page
    And I click on Open for QA (TF) mass action
    And I verify the reasons available
      | All |
    And I fill the comment, reason and hit save on "All" and Comment screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I assert that Alert status is "QA Review (WLM TF)"
    And I assert TF alert is last updated by "0100871TF QA Team"
    And I assert audit log contains the following entries
      | Test comment       |
      | QA Review          |
      | 0100871TF QA Team  |
      | Released L1        |
      | QA Review (WLM TF) |
      | All                |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I search for the second remembered alert on All alerts screen and open it
    Then I assert that Alert status is "QA Review (WLM TF)"
    And I assert TF alert is last updated by "0100871TF QA Team"
    And I assert audit log contains the following entries
      | Test comment         |
      | Assign               |
      | 0100871TF QA Team    |
      | New                  |
      | Assigned             |
      | Investigation Needed |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
