#mvn clean verify -Dcucumber.filter.tags="@25_AlertedRtTransactionDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@RBIV9UPGDR-1212
@26_DebtorCtryAndIbanIso2
@QuickRegressionAlerts
@Regression

Feature: WLM - TS - 026 - Alert - debtor_ctry_iso2 and debtor_iban_iso2 detection check

  Background:
    Given I open NetReveal Environment
  Scenario Outline: Check if debtor_ctry_iso2 and debtor_iban_iso2 is properly populated
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send xml RT messages via JMS API from file "./testFiles/realTimeMessages/JMS/RBIV9UPGDR-1212.xml" and return "BAE.TRXSUSPECTACKQUEUE" with "HIT"
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I select today date for field: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I enter value: "Hit" to text field with title: "Consolidated Status"
    And I select the first not locked Transaction on Alerted RT Transactions
    And I select the first not locked "Hit" alert on Alerted RT Transactions
    And I see text: "debtor_ctry_iso2" in: "cell_WLM_ParsedFields_Key"
    And I see text: "debtor_iban_iso2" in: "cell_WLM_ParsedFields_Key"

    Examples:
      | users     |
      | rbi-admin |