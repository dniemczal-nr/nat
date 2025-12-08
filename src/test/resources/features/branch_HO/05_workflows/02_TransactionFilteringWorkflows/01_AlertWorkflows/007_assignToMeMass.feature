#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_005 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_007
Feature: 05 TF Alert HO Workflows - 007 - Assign to me a new TF alert (mass action)

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_01_AlertWorkflows_full_01
  Scenario: Checking if user with permissions can 'assign to me' a new Alert (mass action)
    # TODO: Update user to match HO environment
    When I log in as "0100871_tf_l1_analyst_maker" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Alert ID          | WS%                   |
      | Active/Inactive   | Active                |
      | Status            | New                   |
      | Organization Unit | Intesa Sanpaolo       |
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Alert status is "Assigned"
    # TODO: Update user to match HO environment
    And I assert TF alert is last updated by "0100871TF L1 Analyst Maker"
    # TODO: Update user to match HO environment
    And I assert TF alert is assigned to "0100871TF L1 Analyst Maker"
    # TODO: Update user to match HO environment
    And I assert TF alert is assigned by "0100871TF L1 Analyst Maker"
    And I assert audit log contains the following entries
      |                            |
      | Assign to me               |
    # TODO: Update user to match HO environment
      | 0100871TF L1 Analyst Maker |
      | New                        |
      | Assigned                   |
      | Investigation Needed       |
