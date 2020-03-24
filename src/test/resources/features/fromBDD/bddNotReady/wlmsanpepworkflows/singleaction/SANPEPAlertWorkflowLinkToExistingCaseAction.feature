@WLMSANPEPAlertWorkflowSingleAction @WLMSANPEPAlertWorkflowLinkToExistingCase

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=LINK TO EXISTING CASE; TC-438603,438629
    Given I login to the Netreveal Application as User "<USER>"
    And I create a case with type "Sanctions & PEP"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the LINK_TO_EXISTING_CASE Key Action
    And I click on the first Alert ID to go to Alert Details Page
    And the only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    When I click on the LINK_TO_EXISTING_CASE Key Action Button
    And I verify that the Reason dropdown in Action Comment Section has the following values:
      | Doubt Present           |
      | Regrouping of Alerts    |
    And I verify that the PEP Type dropdown in Action Comment Section has the following values:
      | Domestic                |
      | Foreign                 |
      | International           |
      | Unknown                 |
    And I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List       |
      | On PEP List             |
      | On RCA List             |
      | On Other Watch List     |
    And I typed into the Comment Text Area
    And I click on the Save Button in the Action Comment Section
    And I search for an existing case and click on the Case ID Link
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I verify that the Alert Status is "Linked" in the Key Actions section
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
    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly

    Examples:
      | USER              | INITIAL_STATUS         | ENABLED_KEY_ACTIONS                                                                              |
      | wlminvestigator   | Suspected              | Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case                     |
      | wlminvestigator   | Reopened               | Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case         |
      | wlmsupervisor     | Suspected              | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case              |
      | wlmsupervisor     | Reopened               | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case  |