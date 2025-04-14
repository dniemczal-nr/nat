#mvn clean verify -Dcucumber.filter.tags="@05_RequestTransactionInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@05_RequestTransactionInformation
@QuickRegressionAlerts

Feature: WLM - TS - 005 - Alert - Request Transaction Information action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Request Transaction Information action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I select today date for field: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolidated Status"
    And I click element by class "ALERT_DATETIME sorting ui-state-default"
    And I click element by class "ALERT_DATETIME sorting ui-state-default sorting_asc"
    And I select the first not locked Transaction on Alerted RT Transactions
    And I select the first not locked "<status>" alert on Alerted RT Transactions
    And I select key action "Request Transaction Information" and reason "Not mentioned" on RBI Alert Details Page
    And I enter value: "test@baesystems.com" to text field with Id: "WLM_ComposeAlertEmail_RequestTxnInfo__WLM_EmailToUser_ReqTxnInfo"
    And I enter value: "BEAST" to text field with Id: "WLM_ComposeAlertEmail_RequestTxnInfo__WLM_EmailMessageBody_ReqTxnInfo"
    And I click element by id: "Save"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Pending" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |