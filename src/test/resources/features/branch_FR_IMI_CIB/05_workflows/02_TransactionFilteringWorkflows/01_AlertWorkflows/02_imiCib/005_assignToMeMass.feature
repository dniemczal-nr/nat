#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_005 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_005
Feature: 05 TF Alert IC Workflows - 005 - Assign to me a new TF alert (mass action)

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  Scenario: Checking if user with permissions can 'assign to me' a new Alert (mass action)
    When I log in as "0108684_tf_l1_analyst_maker_1" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Alert status is "Assigned"
    And I assert TF alert is last updated by "0108684_tf_l1_analyst_maker_1"
    And I assert TF alert is assigned to "0108684_tf_l1_analyst_maker_1"
    And I assert TF alert is assigned by "0108684_tf_l1_analyst_maker_1"
    And I assert audit log contains the following entries
      |                      |
      | Assign to me         |
      | System User          |
      | New                  |
      | Assigned             |
      | Investigation Needed |
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |

