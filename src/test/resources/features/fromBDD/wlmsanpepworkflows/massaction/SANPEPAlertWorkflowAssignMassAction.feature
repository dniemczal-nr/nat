@WLMSANPEPAlertWorkflowMassAction @WLMSANPEPAlertWorkflowAssign

Feature: WLM SAN & PEP Alert Workflow Assign Mass Action
  As a WLM User
  I want to be able to perform the Mass workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Alert Workflow Mass Action=ASSIGN; TC-441182
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field         | value                  |
      | Date From     | 01/10/2009             |
      | Type/Sub-Type | Sanctions & PEP        |
      | Data Source   | Subject                |
      | Alert Source  | Batch                  |
      | Status        | <INITIAL_STATUS>       |
      | Subject       | Customer               |
    And I search for a SAN & PEP alert with Subject: "Customer" and Status: "<INITIAL_STATUS>" to perform the ASSIGN Key Action

    And I open first available alert

    And I save value of "<any>" field on Alert details screen
    And I key


    And I go to the Alert Details Page and take note of the Sanctions & PEP Alert Management Fields

    When I open menu item: "Group Work->All Alerts"
    And I checked "1" checkbox of the first record listed in Search results on All Alerts Page

    And I save Alert ID from alert details page

	And I checked the checkbox of the first record listed in Search Alerts > Matching Alerts result
	And I click on Search Alerts > Matching Alerts > Key Actions > "Sanctions & PEP"
#not sure how this works
	And I verify that Action dropdown in WLM - Sanction & PEP Actions has these mass actions: "<MASS_ACTIONS>"
    And I verify that Action dropdown in WLM has actions: "<MASS_ACTIONS>"

    When I select action type: "assign"
	When I select on ASSIGN action in WLM - Sanction & PEP Actions

    #need to see this one
    And I select Reason "<any>" on Select Reason and Comment page
    And I enter a comment "<any>" and submit on Action Comment section

    And I verify and select the Reason dropdown in WLM - Sanction & PEP Actions has the following value:
      | Alert ready for treatment   |
      | Other                       |
      | Reassign in absence         |
	And I typed into the Comment Text Area in WLM - Sanction & PEP Actions
	And I click on the Save Button in the WLM - Sanction & PEP Actions

    #reson end

    And I search and select user "<USER>" on Assign Alert workflow

	And I search for an EIM User "<USER>"
    And I click on the Save Button in the Action Comment Section

    #success prompt
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    Then Success prompt is visible on Any Page
    And I search for alert with ID "saved" on All Alerts page

    And I search for the updated alert and click on the Alert ID to go to Alert Details page
    And I verify that the Alert Status is "<INITIAL_STATUS>" in the Key Actions section
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |

    #need to validate the fields
    And I assert that elements are displayed on list table on Alert Audit Log page:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |

    And the Subject Alert Audit Log Table shows an entry of the Key Action with all fields populated correctly
    And I provide and submit a search criteria on Alert Audit Log page:
	
    Examples:
      | USER           | INITIAL_STATUS        | MASS_ACTIONS                                                                                    |
      | wlmsupervisor  | New                   | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |
