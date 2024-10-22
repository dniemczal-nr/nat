#mvn clean verify -Dcucumber.filter.tags="@03_RequestPass" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTf
@WlmTfAlerts
@03_RequestPass
@QuickRegressionAlerts

Feature: WLM - TF - 003 - Alert - Request Pass key action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Request Pass action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Trade Finance Alerted Transactions"
    And I enter value: "<status>" to trade finance status text field
    And I enter value: "AVAL" to trade finance organization unit text field
    And I click element by id: "WLMRB_TFBOLookupTransactionsWorklist_1__WLMRB_ReferenceNumber_E_TEXT_2"
    And I click element by id: "WLMRB_TFBOLookupTransactionsWorklist_1__WLMRB_Work_AlertDateBetween_E_DATE_1__FROM"
    And I enter value: "01/06/2024" to text field with Id: "WLMRB_TFBOLookupTransactionsWorklist_1__WLMRB_Work_AlertDateBetween_E_DATE_1__FROM"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolid. Status"
    And I click link with title: "Linked Alerts: ∇"
    And I wait for end of the processing
    And I enter value: "<status>" to text field with Id: "WLMRB_TFBOLookupAssociatedAlerts_1_interactiveListTable_WLMRB_StatusName_E_TEXT_1_filterCell_0"
    And I select the first not locked alert on Trade Finance All Alerts Page
    And I select key action "Request Pass" and reason "Not mentioned" on RBI Alert Details Page
    And I enter value: "RbiSystem User" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I click element by id: "Search"
    And I click element by text: "RbiSystem User"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Approve Pass" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |