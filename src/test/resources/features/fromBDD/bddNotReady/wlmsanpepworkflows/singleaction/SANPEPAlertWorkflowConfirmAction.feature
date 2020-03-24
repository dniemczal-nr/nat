@WLMSANPEPAlertWorkflowSingleAction @WLMSANPEPAlertWorkflowConfirm

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status


  Scenario Outline: WLM SAN & PEP Alert Workflow Action=CONFIRM; TC-438304,438316,438317,438318
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the CONFIRM Key Action
    And I click on the first Alert ID to go to Alert Details Page
    And the only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    When I click on the CONFIRM Key Action Button
    And I verify that the Reason dropdown in Action Comment Section has the following values:
      | Other                 |
    And I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List     |
      | On PEP List           |
      | On RCA List           |
      | On Other Watch List   |
    And I typed into the Comment Text Area
    And I click on the Save Button in the Action Comment Section
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I verify that the Alert Status is "Confirmed" in the Key Actions section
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
    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly

    Examples:
      | USER            | INITIAL_STATUS        | ENABLED_KEY_ACTIONS                                                                             |
      | wlminvestigator | Awaiting Information  | Confirm,Disprove,Match,Info Received                                                            |
      | wlminvestigator | Referred              | Confirm,Disprove,Match,Request Info                                                             |
      | wlminvestigator | Suspected             | Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case                    |
      | wlminvestigator | Reopened              | Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case        |
      | wlmsupervisor   | Awaiting Information  | Assign,Confirm,Disprove,Match,Info Received                                                     |
      | wlmsupervisor   | Referred              | Assign,Confirm,Disprove,Match,Request Info                                                      |
      | wlmsupervisor   | Suspected             | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case             |
      | wlmsupervisor   | Reopened              | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |