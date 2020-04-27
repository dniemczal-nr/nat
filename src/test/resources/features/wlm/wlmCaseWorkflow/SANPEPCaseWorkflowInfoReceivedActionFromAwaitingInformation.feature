#mvn clean verify -Dtags="@WlmCaseWorkflowInfoReceivedActionFromAwaitingInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmCaseWorkflow
@WlmCaseWorkflowInfoReceivedActionFromAwaitingInformation

@TC467132
Feature: WLM SAN & PEP Case Workflow Info Received Action From Awaiting Information
  As a WLM Supervisor or WLM Investigator
  I want to be able to act Info Received case that is on status Awaiting Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Info Received,;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field       | value                |
      | Assigned To | <USER_VALUE>         |
      | Status      | Awaiting Information |
    And I select first case link on All Cases page
    And I select key action "Info Received" on WLM Case Details Page
    When I select Reason "Information Received" and default Comment on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then Success prompt is visible on Any Page
    And I assert that status of the case is "Under Investigation" on WLM Case Details page
    And I assert that assignee of the case is "<USER_VALUE>" on WLM Case Details page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value         |
      | Action | Info Received |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field        | value                |
      | Action       | Info Received        |
      | Comment      | AutoTest             |
      | Performed By | <USER_VALUE>         |
      | From Status  | Awaiting Information |
      | To Status    | Under Investigation  |
      | Reason       | Information Received |
    And I log out

    Examples:
      | USER            | USER_VALUE       |
      | wlmsupervisor   | wlm supervisor   |
      | wlminvestigator | wlm investigator |
