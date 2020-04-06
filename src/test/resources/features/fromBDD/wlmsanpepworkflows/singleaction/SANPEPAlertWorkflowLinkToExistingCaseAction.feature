@NetRevealAxaUs
@WLMSANPEPAlertWorkflowSingleAction
@WLMSANPEPAlertWorkflowLinkToExistingCase
@NowTesting
Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=LINK TO EXISTING CASE; TC-438603,438629
    Given I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value                  |
      | Date From       | 01/10/2009             |
      | Type/Sub-Type   | Sanctions & PEP        |
      | Alert Source    | Batch                  |
      | Active/Inactive | Active                 |
      | Status          | <INITIAL_STATUS>       |
      | Subject         | Customer               |
    Then I open first available alert
    And The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    And I save alert identifier value for opened alert on WLM Alert Details page
    When I select key action "<USER_ACTION>" on Alert Details Page
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Doubt Present           |
      | Regrouping of Alerts    |
    And I verify that the PEP Type dropdown has the following values on Select Reason and Comment page:
      | Domestic                |
      | Foreign                 |
      | International           |
      | Unknown                 |
    And I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List       |
      | On PEP List             |
      | On RCA List             |
      | On Other Watch List     |
    Then I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    When I provide and submit a search criteria on Search Case page:
      | field           | value                  |
      | Case Name       | A%                     |
    And I select first case link on All Alerts page
    Then Success prompt is visible on Any Page
    When I assert that status of the alert is "<NEW_STATUS>" on WLM Alert Details page
    Then I verify the following fields in Main KYC/CDD Risk Factors Section:
      | field                 | value |
      | PEP                   | Yes   |
      | RCA                   | Yes   |
      | On Other Watch List   | Yes   |
      | Sanctioned            | Yes   |
    When I open Alert Management tab on the Alert details screen
    Then I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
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
    And I am logging out

    Examples:
      | USER              | USER_VALUE  | INITIAL_STATUS  | NEW_STATUS | USER_ACTION           | ENABLED_KEY_ACTIONS                                                                              |
      | admin             | System User | Suspected       | Linked     | Link to Existing Case | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case              |
#      | wlmsupervisor     | Suspected              | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case              |
#      | wlmsupervisor     | Reopened               | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case  |