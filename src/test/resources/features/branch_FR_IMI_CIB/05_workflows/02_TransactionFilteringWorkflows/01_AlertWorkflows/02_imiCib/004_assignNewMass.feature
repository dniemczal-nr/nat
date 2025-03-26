#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_004 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_004
Feature: 05 TF Alert IC Workflows - 004 - Assign a new TF alert (mass action)

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full_01
  Scenario: Checking if user with permissions can assign an Alert (key action)
    When I log in as "admin" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I select and remember multiple available checkbox on All Alerts Page
    And I click on assign alerts button on All Alerts Page
    And I search for "0108684_tf_l1_analyst_maker_2" user and select it in group on the Search EIM User Page
    And I verify the reasons available
      | Investigation Needed |
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    Then I assert that Alert status is "Assigned"
    And I assert TF alert is last updated by "System User"
    And I assert TF alert is assigned to "0108684_tf_l1_analyst_maker_2"
    And I assert TF alert is assigned by "System User"
    And I assert audit log contains the following entries
      | Test comment         |
      | Assign               |
      | System User          |
      | New                  |
      | Assigned             |
      | Investigation Needed | 
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the second remembered alert on All alerts screen and open it
    And I assert that Alert status is "Assigned"
    And I assert TF alert is last updated by "0108684_tf_l1_analyst_maker_1"
    And I assert TF alert is assigned to "0108684_tf_l1_analyst_maker_2"
    And I assert TF alert is assigned by "0108684_tf_l1_analyst_maker_1"
    And I assert audit log contains the following entries
      | Test comment         |
      | Assign               |
      | System User          |
      | New                  |
      | Assigned             |
      | Investigation Needed | 
#        | comment       | action                | performedBy | fromStatus      | toStatus                 | reason |

