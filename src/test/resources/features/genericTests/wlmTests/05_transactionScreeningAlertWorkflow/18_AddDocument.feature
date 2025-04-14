#mvn clean verify -Dcucumber.filter.tags="18_AddDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTS
@WlmTSAlerts
@18_AddDocument
@TESTAUTOAI-625
@QuickRegressionAlerts

Feature: WLM - TS - 018 - Alert - Add Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add Document to TL Alert action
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
    And I navigate to "Attached Files" tab on TF Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |
