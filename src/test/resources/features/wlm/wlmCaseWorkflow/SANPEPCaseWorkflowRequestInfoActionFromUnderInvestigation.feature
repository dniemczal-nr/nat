#mvn clean verify -Dtags="@WlmCaseWorkflowRequestInfoActionFromUnderInvestigation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmCaseWorkflow
@WlmCaseWorkflowRequestInfoActionFromUnderInvestigation

@TC467132
Feature: WLM SAN & PEP Case Workflow Request Info Action From Under Investigation
  As a WLM Supervisor or WLM Investigator
  I want to be able to act Request Info case that is on status under investigation

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Request Info,;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field       | value               |
      | Assigned To | <USER_VALUE>        |
      | Status      | Under Investigation |
    And I select first case link on All Cases page
    And I select key action "Request Info" on WLM Case Details Page
    When I select Reason "Further Information Required" and default Comment on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then Success prompt is visible on Any Page
    And I assert that status of the case is "Awaiting Information" on WLM Case Details page
    And I assert that assignee of the case is "<USER_VALUE>" on WLM Case Details page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value        |
      | Action | Request Info |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field        | value                        |
      | Action       | Request Info                 |
      | Comment      | AutoTest                     |
      | Performed By | <USER_VALUE>                 |
      | From Status  | Under Investigation          |
      | To Status    | Awaiting Information         |
      | Reason       | Further Information Required |
    And I log out

    Examples:
      | USER            | USER_VALUE       |
      | wlmsupervisor   | wlm supervisor   |
      | wlminvestigator | wlm investigator |
