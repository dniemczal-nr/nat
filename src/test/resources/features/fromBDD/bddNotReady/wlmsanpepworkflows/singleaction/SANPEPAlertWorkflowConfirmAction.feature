@NetRevealAxaUs
@WLMSANPEPAlertWorkflowSingleAction
@WLMSANPEPAlertWorkflowConfirm

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=CONFIRM; TC-438304,438316,438317,438318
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
#todo: validate in app
    And I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List     |
      | On PEP List           |
      | On RCA List           |
      | On Other Watch List   |

    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "<USER_ACTION>" on WLM Alert Details page
#todo: validate in app
    And I verify the following fields in Main KYC/CDD Risk Factors Section:
      | Field                 | Value |
      | PEP                   | Yes   |
      | RCA                   | Yes   |
      | On Other Watch List   | Yes   |
      | Sanctioned            | Yes   |

    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
      | Closed On             |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value                     |
      | Action        | <USER_ACTION>             |
      | Performed By  | <USER_VALUE>              |
      | From Status   | <INITIAL_STATUS>          |
      | To Status     | <INITIAL_STATUS>          |
      | Reason        | Alert ready for treatment |
    And I am logging out

    Examples:
      | USER            | USER_VALUE       | INITIAL_STATUS        | USER_ACTION | ENABLED_KEY_ACTIONS                                                                             |
      | wlminvestigator | wlm investigator | Awaiting Information  | Confirm     | Confirm,Disprove,Match,Info Received                                                            |
      | wlminvestigator | wlm investigator | Referred              | Confirm     | Confirm,Disprove,Match,Request Info                                                             |
      | wlminvestigator | wlm investigator | Suspected             | Confirm     | Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case                    |
      | wlminvestigator | wlm investigator | Reopened              | Confirm     | Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case        |
      | wlmsupervisor   | wlm supervisor   | Awaiting Information  | Confirm     | Assign,Confirm,Disprove,Match,Info Received                                                     |
      | wlmsupervisor   | wlm supervisor   | Referred              | Confirm     | Assign,Confirm,Disprove,Match,Request Info                                                      |
      | wlmsupervisor   | wlm supervisor   | Suspected             | Confirm     | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case             |
      | wlmsupervisor   | wlm supervisor   | Reopened              | Confirm     | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |