@NetRevealAxaUs
@Wlm
@WlmSingleAction
@WlmAlertWorkflow
@WlmAlertWorkflowLinkToNewCase

Feature: WLM SAN & PEP Alert Workflow Link to New Case Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467179
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=LINK TO NEW CASE; TC-467179,x
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value                  |
      | Date From       | 01/10/2009             |
      | Type/Sub-Type   | Sanctions & PEP        |
      | Alert Source    | Batch                  |
      | Active/Inactive | Active                 |
      | Status          | <INITIAL_STATUS>       |
      | Subject         | Customer               |
    And I open first available alert
    Then The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    And I save alert identifier value for opened alert on WLM Alert Details page
    When I select key action "<USER_ACTION>" on Alert Details Page
    And I verify that the PEP Type dropdown has the following values on Select Reason and Comment page:
      | Domestic                |
      | Foreign                 |
      | International           |
      | Unknown                 |
    Then I select "Domestic" PEP Type from dropdown on Select Reason and Comment page
    When I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List       |
      | On PEP List             |
      | On RCA List             |
      | On Other Watch List     |
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Doubt Present           |
      | Regrouping of Alerts    |
    Then I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    When I provide data and execute Create New Case workflow:
      | field             | value             |
      | Name              | AutoTest          |
      | Description       | AutoTest          |
      | Type/Sub-Type     | Sanctions & PEP   |
      | Organization Unit | Europe            |
    And I provide data and execute Create New Case workflow next Page:
      | field             | value             |
      | Due Date          | 10/10/2021        |
    Then Success prompt is visible on Any Page
    And I log out
    Given I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert with ID "saved" on All Alerts page
    And I open first available alert
    And I verify the following fields in Main KYC/CDD Risk Factors Section:
      | field                 | value |
      | PEP                   | Yes   |
      | RCA                   | Yes   |
      | On Other Watch List   | Yes   |
      | Sanctioned            | Yes   |
    And I assert that status of the alert is "<NEW_STATUS>" on WLM Alert Details page
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field                | value           |
      | Action               | <USER_ACTION>   |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value                       |
      | Action        | <USER_ACTION>               |
      | Performed By  | <USER_VALUE>                |
#      | From Status   | <INITIAL_STATUS>            |
      | To Status     | <NEW_STATUS>                |
      | Reason        | Doubt Present               |
    And I log out

    Examples:
      | USER              | USER_VALUE       | INITIAL_STATUS | NEW_STATUS | USER_ACTION      | ENABLED_KEY_ACTIONS                                                                              |
      | admin             | System User      | Suspected      | Linked     | Link to New Case | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case              |
      | admin             | System User      | Reopen         | Linked     | Link to New Case | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case  |