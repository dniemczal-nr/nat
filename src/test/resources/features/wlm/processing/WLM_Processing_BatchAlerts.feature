@ignore
#@wlm
@P2
@BatchWLMAlerts
Feature: [WLM][P2][DNBPLATMIG-34][DNBPLATMIG-123] Processing - Batch alerts

  Background:
    Given I open environment

  @DNBPLATMIG-34
  @DNBPLATMIG-123
  Scenario:  Load transactions from file and screen them
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Processing->Batch Processing" to call screen
    And I select value: "DS_DK" from dropdown list with name: "DATA_SOURCE_NAME"
    And I select value: "Generic Separated Values Transformer" from dropdown list with name: "TRANSFORMER"
    And I select value: "Tab" from dropdown list with name: "FIELD_SEPARATOR"
    And I select file: "DS_trx_001.txt" clicking on button with name: "FILE_PATH"
    And I click button with label: "Process!"
    And I wait here for: "15" seconds
    And I select menu option: "Group Work->All Screening Batches" to call screen
    And I select value: "DS_DK" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "WLM_DS_trx_001.txt%" to text field: "BATCH_NAME"
    And I click button with label: "Submit"
    And I wait here for: "5" seconds
    And I wait here for: "5" seconds
    And I see at least: "1" rows in section name: "Direct Batches"
