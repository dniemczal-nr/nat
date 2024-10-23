#mvn clean verify -Dcucumber.filter.tags="@02_Fail" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@02_Fail
@QuickRegressionAlerts

Feature: WLM - TS - 002 - Alert - Fail key action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Fail action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I select today date for field: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolidated Status"
    And I select the first not locked Transaction on Alerted RT Transactions
    And I select the first not locked "<status>" alert on Alerted RT Transactions
    And I select key action "Fail" and reason "Not mentioned" on RBI Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Failed" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |
      | rbi-admin | Hit    |
      | rbi-admin | Hit    |
      | rbi-admin | Hit    |
      | rbi-admin | Hit    |
      | rbi-admin | Hit    |
      | rbi-admin | Hit    |
      | rbi-admin | Hit    |
      | rbi-admin | Hit    |