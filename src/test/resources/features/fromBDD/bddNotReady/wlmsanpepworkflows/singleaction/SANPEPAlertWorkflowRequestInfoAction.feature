@WLMSANPEPAlertWorkflowSingleAction @WLMSANPEPAlertWorkflowRequestInfo

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=REQUEST INFO; TC-438301
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the REQUEST_INFO Key Action
    And I click on the first Alert ID to go to Alert Details Page
    And the only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    When I click on the REQUEST_INFO Key Action Button
    And I verify that the Reason dropdown in Action Comment Section has the following values:
      | Information Required  |
    And I click on the Save Button in the Action Comment Section
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I verify that the Alert Status is "Awaiting Information" in the Key Actions section
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly

    Examples:
      | USER              | INITIAL_STATUS         | ENABLED_KEY_ACTIONS                                                                  |
      | wlminvestigator   | Referred               | Confirm,Disprove,Match,Request Info                                                  |
      | wlmsupervisor     | Referred               | Assign,Confirm,Disprove,Match,Request Info                                           |