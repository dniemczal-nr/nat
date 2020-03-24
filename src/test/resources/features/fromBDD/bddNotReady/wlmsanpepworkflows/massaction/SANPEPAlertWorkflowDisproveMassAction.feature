@WLMSANPEPAlertWorkflowMassAction @WLMSANPEPAlertWorkflowDisprove

Feature: WLM SAN & PEP Alert Workflow Disprove Mass Action
  As a WLM User
  I want to be able to perform the Mass workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Scenario Outline: WLM SAN & PEP Alert Workflow Mass Action=DISPROVE; TC-441069,441070,441071,441072,441073
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the DISPROVE Key Action
    And I go to the Alert Details Page and take note of the Sanctions & PEP Alert Management Fields
    And I take note of the Reason of Match & Watchlist Entry ID in All Matches section for verification
    And I click on the back icon to go back to Group Work > All Alerts page
    And I checked the checkbox of the first record listed in Search Alerts > Matching Alerts result
	And I click on Search Alerts > Matching Alerts > Key Actions > "Sanctions & PEP"
	And I verify that Action dropdown in WLM - Sanction & PEP Actions has these mass actions: "<MASS_ACTIONS>"
	When I select on DISPROVE action in WLM - Sanction & PEP Actions
	And I verify and select the Reason dropdown in WLM - Sanction & PEP Actions has the following value:
	  | Match Disproved and Excluded	|
	And I typed into the Comment Text Area in WLM - Sanction & PEP Actions
	And I click on the Save Button in the WLM - Sanction & PEP Actions
	And I select the Exclusion List and click on the Save Button in Select Exception List page
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I search for the updated alert and click on the Alert ID to go to Alert Details page
    And I verify that the Alert Status is "Disproved" in the Key Actions section
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
    And I verify in All Matches section that "All" Matches has Excluded value "Yes"
    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly
    And I verify that the Excluded Match is added into List Data section of the Exclusion List
	
    Examples:
      | USER             | INITIAL_STATUS        | MASS_ACTIONS                                                                                    |
      | wlminvestigator  | New                   | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |
      | wlminvestigator  | Awaiting Information  | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer		   |
      | wlminvestigator  | Referred              | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |
      | wlminvestigator  | Reopened              | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer		   |
      | wlminvestigator  | Suspected             | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |
      | wlmsupervisor    | New                   | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |
      | wlmsupervisor    | Awaiting Information  | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer		   |
      | wlmsupervisor    | Referred              | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |
      | wlmsupervisor    | Reopened              | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer		   |
      | wlmsupervisor    | Suspected             | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |