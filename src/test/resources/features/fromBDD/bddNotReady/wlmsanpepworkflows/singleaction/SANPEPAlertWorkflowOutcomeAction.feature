@WLMSANPEPAlertWorkflowSingleAction @WLMSANPEPAlertWorkflowOUTCOME

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=OUTCOME (partial matches); TC-438499,438595,438597,438602,438599
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the OUTCOME Key Action
    And I click on the first Alert ID to go to Alert Details Page
    And the only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    And I take note of the Reason of Match & Watchlist Entry ID in All Matches section for verification
    When I click on the Outcome Button in All Matches section
    And I verify that the Outcome dropdown has the following values:
      | FM-Entity not individual				|
      | FM-Individual not Entity				|
      | FM-Secondary identifiers not a match	|
      | FM-Due to external Source				|
      | FM-Name match algorithm discrepancy		|
      | Other									|
      | TM-Matching PEP							|
      | TM-Matching RCA							|
      | TM-Regulatory List Entry				|
      | TM-Custom List Entry					|
      | TM-AKA of SDN							|
      | TM-Due to external Source				|
      | TM-Secondary identifiers matching		|
    And I select the Outcome "FM-Due to external Source" for the Watchlist Entry ID
    And I type the Outcome Comment for the Watchlist Entry ID
    And I select the Exclusion List for the Watchlist Entry ID
    And I click on the Save Button in the Outcome And Reason Page
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I verify that the Alert Status is "<INITIAL_STATUS>" in the Key Actions section
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
    And I verify in All Matches section that "the selected" Match has Excluded value "Yes"
    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly
    And I verify that the Excluded Match is added into List Data section of the Exclusion List

    Examples:
      | USER            | INITIAL_STATUS        | ENABLED_KEY_ACTIONS                                                                             |
      | wlminvestigator | New                   | Disprove,Match,Refer                                                                            |
      | wlminvestigator | Awaiting Information  | Confirm,Disprove,Match,Info Received                                                            |
      | wlminvestigator | Referred              | Confirm,Disprove,Match,Request Info                                                             |
      | wlminvestigator | Suspected             | Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case                    |
      | wlminvestigator | Reopened              | Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case        |
      | wlmsupervisor   | New                   | Assign,Disprove,Match,Refer                                                                     |
      | wlmsupervisor   | Awaiting Information  | Assign,Confirm,Disprove,Match,Info Received                                                     |
      | wlmsupervisor   | Referred              | Assign,Confirm,Disprove,Match,Request Info                                                      |
      | wlmsupervisor   | Suspected             | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case             |
      | wlmsupervisor   | Reopened              | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=OUTCOME (all matches); TC-438575,438596,438598,438601,438600
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the OUTCOME Key Action
    And I click on the first Alert ID to go to Alert Details Page
    And the only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    And I select an Outcome & Exclusion List for all non Excluded Matches in All Matches Section
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I verify that the Alert Status is "Disproved" in the Key Actions section
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
      | Closed On             |
    And I verify in All Matches section that "All" Matches has Excluded value "Yes"
    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly
    And I verify that the Excluded Match is added into List Data section of the Exclusion List

    Examples:
      | USER            | INITIAL_STATUS        | ENABLED_KEY_ACTIONS                                                                             |
      | wlminvestigator | New                   | Disprove,Match,Refer                                                                            |
      | wlminvestigator | Awaiting Information  | Confirm,Disprove,Match,Info Received                                                            |
      | wlminvestigator | Referred              | Confirm,Disprove,Match,Request Info                                                             |
      | wlminvestigator | Suspected             | Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case                    |
      | wlminvestigator | Reopened              | Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case        |
      | wlmsupervisor   | New                   | Assign,Disprove,Match,Refer                                                                     |
      | wlmsupervisor   | Awaiting Information  | Assign,Confirm,Disprove,Match,Info Received                                                     |
      | wlmsupervisor   | Referred              | Assign,Confirm,Disprove,Match,Request Info                                                      |
      | wlmsupervisor   | Suspected             | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case             |
      | wlmsupervisor   | Reopened              | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |