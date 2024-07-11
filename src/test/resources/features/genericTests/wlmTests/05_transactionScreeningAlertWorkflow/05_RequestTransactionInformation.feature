#mvn clean verify -Dcucumber.filter.tags="@05_RequestTransactionInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@05_RequestTransactionInformation

Feature: WLM - TS - 005 - Alert - Request Transaction Information action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Request Transaction Information action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I enter value: "01/06/2024" to text field with Id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolidated Status"
    And I select the first not locked Transaction on Alerted RT Transactions
    And I enter value: "<status>" to text field with Id: "WLMRB_TransactionWorklist_SelectedTransactions_interactiveListTable_WLM_SelectedTransactions_Response_filterCell_0"
    And I select the first not locked alert on Alerted RT Transactions
    And I select key action "Request Transaction Information" and reason "Not mentioned" on RBI Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Pending" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |