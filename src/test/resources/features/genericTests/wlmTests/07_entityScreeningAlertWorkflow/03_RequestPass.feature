#mvn clean verify -Dcucumber.filter.tags="@03_RequestPass" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmEs
@WlmEsAlerts
@03_RequestPass
#@QuickRegressionAlerts

Feature: WLM - ES - 003 - Alert - Request Pass key action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Request Pass action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted Entities"
    And I click element by id: "WLMRB_CustomerFilter__WLMRB_Work_AlertDateBetween_DATE__FROM"
    And I select today date for field: "WLMRB_CustomerFilter__WLMRB_Work_AlertDateBetween_DATE__FROM"
    And I enter value: "AVAL" to alerted entities organization unit text field
    And I enter value: "1" to text field with Id: "WLMRB_SelectedCustomer_interactiveListTable_WLMRB_TransactionWorklistNumberOfAlerts_E_filterCell_0"
    And I enter value: "1" to text field with Id: "WLMRB_SelectedCustomer_interactiveListTable_WLMRB_TransactionWorklistNumberOfAlerts_E_filterCell_1"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolid. Status"
    And I wait for end of the processing
    And I click link with title: "Linked Alerts: ∇"
    And I wait for end of the processing
    And I select the first not locked alert on Alerted Entities All Alerts Page
    And I select key action "Request Pass" and reason "Suspected Match" on RBI Alert Details Page
    And I enter value: "RbiSystem User" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I click element by id: "Search"
    And I click element by text: "RbiSystem User"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Approve Pass" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |