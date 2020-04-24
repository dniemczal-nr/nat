@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowAddDocument
Feature: Alert Workflow - Add Document to an Alert via All Alerts
  As different users
  I want to be able to add document to Alert from My Work -> Home Page
  So that all values will be populated in documents tab and audit log of alert

  Background:
    Given I open NetReveal Environment

  @TC467194
  Scenario Outline: Add Document to an Alert TC-467194
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "<path>"
    And I open first not locked alert on top 10 list of home page
    And I open Attach File Page on Alert Details Page
#    attach new not empty file
    And I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value          |
      | Name    | <documentName> |
      | comment | <comment>      |
    And I pass default path to "correct" file on Attach File
    And I finalize attaching file after verification
    And Success prompt is visible on Any Page
#    try to attach empty file
    And I click on attach new file on Attach File Page
    And I fill and submit all the fields for new file on Attach File Page:
      | field   | value             |
      | Name    | emptyDocumentName |
      | comment | <comment>         |
    And I pass default path to "empty" file on Attach File
    And I finalize attaching file after verification
    And Error prompt is visible at Attach file page
    And I click button with role button and title "Cancel"
    Then I assert "<comment>" with record of last attached file is in Attached Files List
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value              |
      | Action       | <USER_ACTION>      |
      | Performed By | <USER_VALUE>       |
      | Reason       | Information logged |
      | Comment      | Document added     |
    And I assert that status did not changed on Audit Log Page
    And I am on Main Menu
    And I log out

    Examples:
      | USER          | USER_VALUE     | USER_ACTION  | path          | documentName | comment       |
      | wlmsupervisor | wlm supervisor | Add Document | My Work->Home | newFile      | short comment |