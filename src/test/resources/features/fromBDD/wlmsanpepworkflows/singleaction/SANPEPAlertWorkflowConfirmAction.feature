@NetRevealAxaUs
@WLMSANPEPAlertWorkflowSingleAction
@WLMSANPEPAlertWorkflowConfirm

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467189
  @TC467182
  @TC467190
  @TC467191
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=CONFIRM; TC-467189,467182,467190,467191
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
    And The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    When I select key action "<USER_ACTION>" on Alert Details Page
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Other                 |
    And I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List     |
      | On PEP List           |
      | On RCA List           |
      | On Other Watch List   |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    When I assert that status of the alert is "Confirmed" on WLM Alert Details page
    And I verify the following fields in Main KYC/CDD Risk Factors Section:
      | field                 | value |
      | PEP                   | Yes   |
      | RCA                   | Yes   |
      | On Other Watch List   | Yes   |
      | Sanctioned            | Yes   |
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
      | field         | value                     |
      | Action        | <USER_ACTION>             |
      | Performed By  | <USER_VALUE>              |
#      | From Status   | <INITIAL_STATUS>          |
      | To Status     | <NEW_STATUS>              |
      | Reason        | Other                     |
    And I log out

    Examples:
      | USER            | USER_VALUE       | INITIAL_STATUS        | USER_ACTION | NEW_STATUS         | ENABLED_KEY_ACTIONS                                                                             |
      | admin           | System User      | Awaiting Information  | Confirm     | Confirmed          | Assign,Confirm,Disprove,Match,Info Received                                                     |
      | admin           | System User      | Referred              | Confirm     | Confirmed          | Assign,Confirm,Disprove,Match,Request Info                                                      |
      | admin           | System User      | Suspected             | Confirm     | Confirmed          | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case             |
      | admin           | System User      | Reopened              | Confirm     | Confirmed          | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |