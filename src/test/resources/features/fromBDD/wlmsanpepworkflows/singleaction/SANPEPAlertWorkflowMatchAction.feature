@NetRevealAxaUs
@WLMSANPEPAlertWorkflowSingleAction
@WLMSANPEPAlertWorkflowMatch

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=MATCH; TC-438297,438298,438299,438300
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
    #      | Subject         | Customer               |
    #need to test
    And I open first available alert
    And The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    When I select key action "<USER_ACTION>" on Alert Details Page
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "Suspected" on WLM Alert Details page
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
      | field         | value                     |
      | Action        | <USER_ACTION>             |
      | Performed By  | <USER_VALUE>              |
      | From Status   | <INITIAL_STATUS>          |
      | To Status     | Suspected                 |
      | Reason        | Suspected Match           |
    And I am logging out

    Examples:
      | USER            | USER_VALUE            | INITIAL_STATUS        | USER_ACTION | ENABLED_KEY_ACTIONS                                                                             |
#      | wlminvestigator | wlm investigator      | New                   | Match       | Disprove,Match,Refer                                                                            |
#      | wlminvestigator | wlm investigator      | Awaiting Information  | Match       | Confirm,Disprove,Match,Info Received                                                            |
#      | wlminvestigator | wlm investigator      | Referred              | Match       | Confirm,Disprove,Match,Request Info                                                             |
#      | wlminvestigator | wlm investigator      | Reopened              | Match       | Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case        |
      | wlmsupervisor   | wlm supervisor        | New                   | Match       | Assign,Disprove,Match,Refer                                                                     |
#      | wlmsupervisor   | wlm supervisor        | Awaiting Information  | Match       | Assign,Confirm,Disprove,Match,Info Received                                                     |
#      | wlmsupervisor   | wlm supervisor        | Referred              | Match       | Assign,Confirm,Disprove,Match,Request Info                                                      |
#      | wlmsupervisor   | wlm supervisor        | Reopened              | Match       | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |