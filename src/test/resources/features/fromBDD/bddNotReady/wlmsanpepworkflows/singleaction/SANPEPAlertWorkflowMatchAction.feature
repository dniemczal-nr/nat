@WLMSANPEPAlertWorkflowSingleAction @WLMSANPEPAlertWorkflowMatch

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=MATCH; TC-438297,438298,438299,438300
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the MATCH Key Action
    And I click on the first Alert ID to go to Alert Details Page
    And the only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    When I click on the MATCH Key Action Button
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I verify that the Alert Status is "Suspected" in the Key Actions section
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly

    Examples:
      | USER            | INITIAL_STATUS        | ENABLED_KEY_ACTIONS                                                                             |
      | wlminvestigator | New                   | Disprove,Match,Refer                                                                            |
      | wlminvestigator | Awaiting Information  | Confirm,Disprove,Match,Info Received                                                            |
      | wlminvestigator | Referred              | Confirm,Disprove,Match,Request Info                                                             |
      | wlminvestigator | Reopened              | Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case        |
      | wlmsupervisor   | New                   | Assign,Disprove,Match,Refer                                                                     |
      | wlmsupervisor   | Awaiting Information  | Assign,Confirm,Disprove,Match,Info Received                                                     |
      | wlmsupervisor   | Referred              | Assign,Confirm,Disprove,Match,Request Info                                                      |
      | wlmsupervisor   | Reopened              | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |