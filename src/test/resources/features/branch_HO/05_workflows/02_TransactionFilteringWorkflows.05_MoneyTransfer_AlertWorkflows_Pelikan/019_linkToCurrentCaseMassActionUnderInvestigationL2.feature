#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_019 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan
@ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_019
Feature: 05 TF Alert HO Workflows - 019 - Link to Current Case Mass Action on Under Investigation L2 TF Alert

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_smoke
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full
  @ISPT3_branch_HO_05_workflows_02_TFWorkflows_05_MoneyTransfer_AlertWorkflows_Pelikan_full_02
  Scenario Outline: Checking if user with permissions can link to current case an Alert (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | NewCaseName           |
      | Description       | NewCaseDescription    |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Organization Unit | Intesa Sanpaolo       |
    Then I see successfully created Case on case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                  |
      | Type/Sub-Type     | Money Transfer and IOR |
      | Alert ID          | WMB%                |
      | Active/Inactive   | Active                 |
      | Status            | Under Investigation L2 |
      | Organization Unit | Intesa Sanpaolo        |
    And I select and remember multiple available checkbox on All Alerts Page
    And I select Link to Current Case mass action icon on All Alerts Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I assert that Alert status is "Linked"
    And I assert TF alert is last updated by "<lastBy>"
    And I assert audit log contains the following entries
      | Test comment                 |
      | Link to Current Case         |
      | 0101800TF L2 FIUAC HO Maker  |
      | Under Investigation L2       |
      | Linked                       |
      | <reason>                     |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I search for the second remembered alert on All alerts screen and open it
    Then I assert that Alert status is "Linked"
    And I assert TF alert is last updated by "<lastBy>"
    And I assert audit log contains the following entries
      | Test comment                 |
      | Link to Current Case         |
      | 0101800TF L2 FIUAC HO Maker  |
      | Under Investigation L2       |
      | Linked                       |
      | <reason>                     |

    Examples:
      | user                         | lastBy                       | reason               |
      | 0101800_tf_l2_fiuac_ho_maker | 0101800TF L2 FIUAC HO Maker  | Doubt Present        |
      | 0101800_tf_l2_fiuac_ho_maker | 0101800TF L2 FIUAC HO Maker  | Regrouping of Alerts |
