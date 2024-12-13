#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_05 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_05
#  DEL-07 Chapter: 3.4.3.5
# Can be done by TF L1 Analyst Maker

Feature: 05 TF Alert IC Workflows - 05 - Assign to me a new TF alert (mass action)

    Background:
        Given I open NetReveal Environment

  Scenario: Checking if user with permissions can 'assign to me' a new Alert (mass action)
    When I log in as "0108684_tf_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Alert status is "Assigned"

