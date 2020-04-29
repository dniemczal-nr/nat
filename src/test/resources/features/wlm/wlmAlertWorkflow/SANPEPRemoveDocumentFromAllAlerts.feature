#mvn clean verify -Dtags="@TC467177" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowRemoveDocument
Feature: Alert Workflow - Remove Document to an Alert via All Alerts
  As different users
  I want to be able to remove document to Alert from My Work Home Page
  So that all values will be populated in audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467177
  Scenario Outline: Remove Document to an Alert TC-467177
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "<PATH>"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value           |
      | Date From       | 01/10/2009      |
      | Type/Sub-Type   | Sanctions & PEP |
      | Alert Source    | Batch           |
      | Active/Inactive | Active          |
      | Subject         | Customer        |
    And I open first available alert
    And I open "Documents" tab on Alert Details Page
    And I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value     |
      | Name    | newFile   |
      | comment | <COMMENT> |
    And I pass default path to "correct" file on Attach File
    And I finalize attaching file after verification
    Then Success prompt is visible on Any Page
    When I click on delete attachment on Attach File
    Then Success prompt is visible on Any Page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value                          |
      | Action       | <USER_ACTION>                  |
      | Performed By | <USER_VALUE>                   |
      | Reason       | Information no longer relevant |
      | Comment      | Document removed               |
      | Comment      | Remove Document                |
    And I assert that status did not changed on Audit Log Page
    And I log out

    Examples:
      | USER          | USER_VALUE     | USER_ACTION     | PATH                   | COMMENT       |
      | wlmsupervisor | wlm supervisor | Remove Document | Group Work->All Alerts | short comment |