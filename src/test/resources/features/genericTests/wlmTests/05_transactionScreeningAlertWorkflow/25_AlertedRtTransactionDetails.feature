#mvn clean verify -Dcucumber.filter.tags="@25_AlertedRtTransactionDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@IDC-46449
@25_AlertedRtTransactionDetails
@QuickRegressionAlerts
@Regression

Feature: WLM - TS - 025 - Alert - Alerted Rt Transaction Details

  Background:
    Given I open NetReveal Environment
  Scenario Outline: Check Alert Details on Alerted RT Transaction Screen
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I select today date for field: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I see value: "RBI_FR_DIR_I" in text field: " REFERENCE"
    And I see value: "pacs.008" in text field: " MESSAGE_TYPE"
    And I see value: "I" in text field: " MESSAGE_DIRECTION"
    And I see value: "CZNBKRSE" in text field: " AT_TXN_52_BIC"
    And I see value: "CZNBKRSE" in text field: " AT_TXN_57_BIC"

    Examples:
      | users     |
      | rbi-admin |