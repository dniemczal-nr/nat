#mvn clean verify -Dtags="@WlmCaseWorkflow" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealAxaUs
#@Wlm
#@WlmSingleAction
#@WlmCaseWorkflow
#@WlmCaseWorkflowReopenActionFromCaseQA

@TC467135
Feature: WLM SAN & PEP Case Workflow Reopen Action From Case QA
  As a WLM Supervisor , WLM Investigator, WLM Case QA
  I want to be able to reopen case that is on status Case Qa

  Background:
    Given I open NetReveal Environment

  Scenario: WLM SAN & PEP Case Workflow Action=Reopen, assert reason dropdown;
    Given I log into NetReveal as "wlminvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field       | value            |
      | Assigned To | wlm investigator |
      | Status      | Case Qa          |
    And I select first case link on All Cases page
    And I select key action "Re-Open" on WLM Case Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Additional Information Received From Other Source |
      | Additional Information Received From Business     |
      | Additional Alert                                  |
      | Other                                             |
    And I log out

  Scenario Outline: WLM SAN & PEP Case Workflow Action=Reopen;
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field       | value        |
      | Assigned To | <USER_VALUE> |
      | Status      | Case QA      |
    And I select first case link on All Cases page
    And I select key action "Re-Open" on WLM Case Details Page
    When I select Reason "Additional Alert" and default Comment on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then Success prompt is visible on Any Page
    And I assert that status of the case is "Under Investigation" on WLM Case Details page
    And I assert that assignee of the case is "<USER_VALUE>" on WLM Case Details page
    When I click Audit button on WLM Case Details Page
    And I provide and submit a search criteria on WLM Case Audit Log page:
      | field  | value |
      | Action | Re-Open |
    Then Subject Case Audit Log Table shows values as follows in Audit Log:
      | field        | value               |
      | Action       | Re-Open             |
      | Comment      | AutoTest            |
      | Performed By | <USER_VALUE>        |
      | From Status  | Case QA             |
      | To Status    | Under Investigation |
      | Reason       | Additional Alert    |
    And I log out

    Examples:
      | USER            | USER_VALUE       |
      | wlmsupervisor   | wlm supervisor   |
      | wlminvestigator | wlm investigator |

    #todo: negative assertion wlm service center users
