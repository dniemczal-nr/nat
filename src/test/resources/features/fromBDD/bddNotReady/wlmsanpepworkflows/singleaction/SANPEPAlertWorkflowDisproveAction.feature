@NetRevealAxaUs
@WLMSANPEPAlertWorkflowSingleAction
@WLMSANPEPAlertWorkflowDisprove

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=DISPROVE; TC-435520,438287,438290,438291,438292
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
    And I open first available alert
    And The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    #todo: validate in app
    And I take note of the Reason of Match & Watchlist Entry ID in All Matches section for verification
    When I select key action "<USER_ACTION>" on Alert Details Page
    #todo: validate in app
    And I verify that the Reason dropdown in Action Comment Section has the following values:
      | Match Disproved and Excluded  |
    And I take note of the Exclusion List for verification

    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section

    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "<USER_ACTION>" on WLM Alert Details page
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
      | Closed On             |
    #todo: validate in app
    And I verify in All Matches section that "All" Matches has Excluded value "Yes"
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value                     |
      | Action        | <USER_ACTION>             |
      | Performed By  | <USER_VALUE>              |
      | From Status   | <INITIAL_STATUS>          |
      | To Status     | <INITIAL_STATUS>          |
      | Reason        | Alert ready for treatment |
    #todo: validate in app
    And I verify that the Excluded Match is added into List Data section of the Exclusion List



    And I am logging out

    Examples:
      | USER            | USER_VALUE       | INITIAL_STATUS        | USER_ACTION | ENABLED_KEY_ACTIONS                                                                             |
      | wlminvestigator | wlm investigator | New                   | Disprove    | Disprove,Match,Refer                                                                            |
      | wlminvestigator | wlm investigator | Awaiting Information  | Disprove    | Confirm,Disprove,Match,Info Received                                                            |
      | wlminvestigator | wlm investigator | Referred              | Disprove    | Confirm,Disprove,Match,Request Info                                                             |
      | wlminvestigator | wlm investigator | Suspected             | Disprove    | Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case                    |
      | wlminvestigator | wlm investigator | Reopened              | Disprove    | Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case        |
      | wlmsupervisor   | wlm supervisor   | New                   | Disprove    | Assign,Disprove,Match,Refer                                                                     |
      | wlmsupervisor   | wlm supervisor   | Awaiting Information  | Disprove    | Assign,Confirm,Disprove,Match,Info Received                                                     |
      | wlmsupervisor   | wlm supervisor   | Referred              | Disprove    | Assign,Confirm,Disprove,Match,Request Info                                                      |
      | wlmsupervisor   | wlm supervisor   | Suspected             | Disprove    | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case             |
      | wlmsupervisor   | wlm supervisor   | Reopened              | Disprove    | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |