#mvn clean verify -Dtags="@TC467168" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@Wlm
@WlmMassAction
@WlmAlertWorkflow
@WlmAlertWorkflowLinkToNewCase
@WLMSANPEPAlertWorkflow

Feature: WLM SAN & PEP Alert Workflow Link to New Case Mass Action from Reopen and Suspected
  As a WLM User
  I want to be able to perform the Mass workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467168
  Scenario Outline: WLM SAN & PEP Alert Workflow Mass Action=LINK TO NEW CASE; TC-467168

    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | Sanctions & PEP  |
      | Alert Source    | Batch            |
      | Active/Inactive | Active           |
      | Status          | <INITIAL_STATUS> |
      | Subject         | Customer         |
    And I open Watch list Manager View on all Alerts Page
    And I checked "2" checkbox of the first record listed in Search results on All Alerts Page
    Then I open "Sanctions & PEP" Mass Action window on All Alert Page
    And I verify that Action dropdown in has mass actions: "<MASS_ACTIONS>" on All Alert Page
    And I provide all fields for Mass Action on All Alerts page:
      | field   | value                              |
      | Action  | <USER_ACTION>                      |
      | Reason  | Doubt Present                      |
      | Comment | Custom comment for automated tests |
    And I assert that Reason dropdown has at least following options on Select Reason and Comment page:
      | Doubt Present        |
      | Regrouping of Alerts |
    And I click button with role button and title "Save"
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Doubt Present        |
      | Regrouping of Alerts |
    And I verify that the PEP Type dropdown has the following values on Select Reason and Comment page:
      | Domestic      |
      | Foreign       |
      | International |
      | Unknown       |
    And I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List   |
      | On PEP List         |
      | On RCA List         |
      | On Other Watch List |
    Then I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    When I provide data and execute Create New Case workflow:
      | field             | value           |
      | Name              | AutoTest        |
      | Description       | AutoTest        |
      | Type/Sub-Type     | Sanctions & PEP |
      | Organization Unit | Europe          |
    And I provide data and execute Create New Case workflow next Page:
      | field    | value      |
      | Due Date | 10/10/2021 |
    Then Success prompt is visible on Any Page
		#first alert verification
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container
    Then I open first available alert
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    And I assert that status of the alert is "<NEW_STATUS>" on WLM Alert Details page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value         |
      | Action       | <USER_ACTION> |
      | Performed By | <USER_VALUE>  |
#      | From Status  | <INITIAL_STATUS> |
      | To Status    | <NEW_STATUS>  |
      | Reason       | Doubt Present |
    And I log out
    #second alert verification
    Given I open NetReveal Environment
    And I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container
    Then I open first available alert
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To     |
      | Assigned By     |
      | Last Updated By |
    And I assert that status of the alert is "<NEW_STATUS>" on WLM Alert Details page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field  | value         |
      | Action | <USER_ACTION> |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field        | value         |
      | Action       | <USER_ACTION> |
      | Performed By | <USER_VALUE>  |
#      | From Status  | <INITIAL_STATUS> |
      | To Status    | <NEW_STATUS>  |
      | Reason       | Doubt Present |
    And I log out

    Examples:
      | USER          | USER_VALUE     | INITIAL_STATUS | NEW_STATUS | USER_ACTION      | MASS_ACTIONS                                                                            |
      | wlmsupervisor | wlm supervisor | Reopened       | Linked     | Link to New Case | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer |
      | wlmsupervisor | wlm supervisor | Suspected      | Linked     | Link to New Case | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer |