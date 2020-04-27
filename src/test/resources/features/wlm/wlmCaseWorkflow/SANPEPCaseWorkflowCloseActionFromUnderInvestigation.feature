#mvn clean verify -Dtags="@WlmCaseWorkflow" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmCaseWorkflow
@WlmCaseWorkflowCloseActionFromUnderInvestigation

@TC467131
Feature: WLM SAN & PEP Case Workflow Close Action From Under Investigation
  As a WLM Supervisor or WLM Investigator
  I want to be able to close case that is on status under investigation

  Background:
    Given I open NetReveal Environment

  Scenario: WLM SAN & PEP Case Workflow Action=Close, assert reason dropdown;
    Given I log into NetReveal as "wlminvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field       | value               |
      | Assigned To | wlm investigator    |
      | Status      | Under Investigation |
    And I select first case link on All Cases page
    And I select key action "Close" on WLM Case Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Client Identified                   |
      | Client Not Identified               |
      | Destination Of Funds Identified     |
      | Destination of funds not identified |
      | Economic Justification              |
      | No economic justification           |
      | Origin of Funds Identified          |
      | Origin of funds not identified      |
      | Other                               |
      | Recipient Identified                |
      | Recipient not Identified            |
      | Schema Identified                   |
      | Schema Not Identified               |
    And I log out

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Close,;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field       | value               |
      | Assigned To | <USER_VALUE>        |
      | Status      | Under Investigation |
    And I select first case link on All Cases page
    And I select key action "Close" on WLM Case Details Page
    When I select Reason "Other" and default Comment on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then Success prompt is visible on Any Page
    And I assert that status of the case is "Closed" on WLM Case Details page
    And I assert that assignee of the case is "<USER_VALUE>" on WLM Case Details page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value |
      | Action | Close |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field        | value               |
      | Action       | Close               |
      | Comment      | AutoTest            |
      | Performed By | <USER_VALUE>        |
      | From Status  | Under Investigation |
      | To Status    | Closed              |
      | Reason       | Other               |
    And I log out

    Examples:
      | USER            | USER_VALUE       |
      | wlmsupervisor   | wlm supervisor   |
      | wlminvestigator | wlm investigator |
