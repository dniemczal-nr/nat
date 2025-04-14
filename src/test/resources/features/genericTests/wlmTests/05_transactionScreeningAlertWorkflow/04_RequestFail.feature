#mvn clean verify -Dcucumber.filter.tags="@04_RequestFail" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@04_RequestFail
@QuickRegressionAlerts

Feature: WLM - TS - 004 - Alert - Request Fail action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Request Fail action (key action)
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
    And I select key action "Request Fail" and reason "Not mentioned" on RBI Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Approve Fail" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |