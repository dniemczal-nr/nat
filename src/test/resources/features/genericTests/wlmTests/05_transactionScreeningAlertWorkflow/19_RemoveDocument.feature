#mvn clean verify -Dcucumber.filter.tags="19_RemoveDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTf
@WlmTfAlerts
@19_RemoveDocument
@TESTAUTOAI-626
@NEED_WORK

Feature: WLM - TF - 019 - Alert - Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove Document from TL Alert action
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
    And I navigate to "Attached Files" tab on TF Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page
    When I delete first attached document using trash icon on Alert Details Page
    Then I assert that remembered document is deleted on Alert Details Page

    Examples:
      | user  |
      | admin |
