#mvn clean verify -Dcucumber.filter.tags="20_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmTf
@WlmTfAlerts
@20_Assign
@TESTAUTOAI-627
@NEED_WORK

Feature: WLM - TF - 020 - Alert - Assign

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Assign Alert to user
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
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I make sure that Alert Details information are visible on SL Alert Details Page
    Then I assert that Alert is assigned to user "RbiSystem User" on SL Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |
