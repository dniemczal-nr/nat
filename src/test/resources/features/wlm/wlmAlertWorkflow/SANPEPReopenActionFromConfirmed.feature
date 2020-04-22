@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowRefer

  Feature: WLM SAN & PEP Alert Workflow Reopen Action from Confirmed
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

    Background:
      Given I open NetReveal Environment

  @TC467182
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=REOPEN; TC-467182 from <INITIAL_STATUS>
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value                  |
      | Date From       | 01/10/2009             |
      | Type/Sub-Type   | Sanctions & PEP        |
      | Alert Source    | Batch                  |
      | Active/Inactive | Inactive               |
      | Status          | <INITIAL_STATUS>       |
      | Subject         | Customer               |
    And I open first available alert
    Then The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTION>"
    When I select key action "<ENABLED_KEY_ACTION>" on Alert Details Page
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Additional Investigation Required |
      | Other                             |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "<NEW_STATUS>" on WLM Alert Details page
    When I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
      | Closed on             |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field                | value           |
      | Action               | <USER_ACTION>   |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value                              |
      | Action        | <USER_ACTION>                      |
      | Performed By  | <USER_VALUE>                       |
#      | From Status   | <INITIAL_STATUS>                   |
      | To Status     | <NEW_STATUS>                       |
      | Reason        | Additional Investigation Required  |
    And I log out

    Examples:
      | USER              | USER_VALUE   | INITIAL_STATUS        | USER_ACTION | ENABLED_KEY_ACTION  | NEW_STATUS |
      | admin             | System User  | Confirmed             | Reopen      | Reopen              | Reopened   |
      | admin             | System User  | Disproved             | Reopen      | Reopen              | Reopened   |

  Scenario Outline: Negative Testing - WLM SAN & PEP Alert Workflow Action=REOPEN by other than supervisor users
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value                  |
      | Date From       | 01/10/2009             |
      | Type/Sub-Type   | Sanctions & PEP        |
      | Alert Source    | Batch                  |
      | Active/Inactive | Inactive               |
      | Status          | <INITIAL_STATUS>       |
#      | Subject         | Customer               |
    And I open first available alert
    Then The Key Action Buttons not present on the Alert Details page: "Reopen"

    Examples:
      | USER                      | INITIAL_STATUS |
      | wlminvestigator           | Confirmed      |