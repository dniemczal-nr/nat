@WLMSANPEPAlertWorkflowMassAction @WLMSANPEPAlertWorkflowLinkToExistingCase

Feature: WLM SAN & PEP Alert Workflow LinkToExistingCase Mass Action
  As a WLM User
  I want to be able to perform the Mass workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Scenario Outline: WLM SAN & PEP Alert Workflow Mass Action=LINK TO EXISTING CASE; TC-441083,441085
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
	And I create a case with type "Sanctions & PEP"
	And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the LINK_TO_EXISTING_CASE Key Action
	And I go to the Alert Details Page and take note of the Sanctions & PEP Alert Management Fields
	And I click on the back icon to go back to Group Work > All Alerts page
	And I checked the checkbox of the first record listed in Search Alerts > Matching Alerts result
	And I click on Search Alerts > Matching Alerts > Key Actions > "Sanctions & PEP"
	And I verify that Action dropdown in WLM - Sanction & PEP Actions has these mass actions: "<MASS_ACTIONS>"
	When I select on LINK_TO_EXISTING_CASE action in WLM - Sanction & PEP Actions
	And I verify and select the Reason dropdown in WLM - Sanction & PEP Actions has the following value:
		| Doubt Present							|
		| Regrouping of Alerts					|
	And I typed into the Comment Text Area in WLM - Sanction & PEP Actions
	And I click on the Save Button in the WLM - Sanction & PEP Actions
	And I search for an existing case and click on the Case ID Link
	And I verify that the Reason dropdown in Action Comment Section has the following values:
		| Doubt Present							|
		| Regrouping of Alerts					|
	And I verify that the PEP Type dropdown in Action Comment Section has the following values:
		| Domestic      |
		| Foreign       |
		| International |
		| Unknown       |
	And I select the following Sanctions & PEP flags in the Action Comment Section:
	  	| On Sanctions List       |
      	| On PEP List             |
      	| On RCA List             |
      	| On Other Watch List     |
	And I click on the Save Button in the Action Comment Section
	Then a Success Message is shown: "CFG-20009 - Workflow action completed."
	And I search for the updated alert and click on the Alert ID to go to Alert Details page
	And I verify that the Alert Status is "Linked" in the Key Actions section
    And I verify the following fields in Main KYC/CDD Risk Factors Section:
	  	| Field						| Value	|
	  	| PEP						| Yes	|
	  	| RCA						| Yes	|
	  	| On Other Watch List		| Yes	|
	  	| Sanctioned				| Yes	|
	And I verify the following fields in Sanctions & PEP Alert Management Tab:
	  	| Assigned To           |
	  	| Assigned By           |
	  	| Last Updated By       |
    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly
	
    Examples:
      | USER            	| INITIAL_STATUS        | MASS_ACTIONS                                                                            		  |
      | wlminvestigator 	| Reopened              | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer		  |
      | wlminvestigator 	| Suspected             | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |
      | wlmsupervisor 		| Reopened              | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer		  |
      | wlmsupervisor 		| Suspected             | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |