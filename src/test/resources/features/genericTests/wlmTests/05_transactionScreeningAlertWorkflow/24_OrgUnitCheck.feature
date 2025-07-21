#mvn clean verify -Dcucumber.filter.tags="@24_OrgUnitCheck" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@IDC-48009
@24_OrgUnitCheck
@QuickRegressionAlerts
@Regression

Feature: WLM - TS - 23 - Alert - Create alert and check OrgUnit

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if created alert match OrgUnit
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Processing->Batch Processing"
    And I select values: "WLM Processing Group" from multi-choice list with name: "PROCESSING_GROUP_ID"
    And I select values: "GenericTransaction" from multi-choice list with name: "DATA_SOURCE_NAME"
    And I select values: "SWIFT MX Transformer" from multi-choice list with name: "TRANSFORMER"
    And I click on checkbox with id: "checkbox_sectionBatchProcessing_input__field_BatchProcessing_EnrichmentRequired"
    And I send ssh command: "ls /var/jenkins_home/workspace/BEAST-SingleTest-OnDemand/CLIENT_SERVER_NAME/beast/testFiles/Batch"
    And I attach batch file "RBIV9UPGDR-1186.xml" on Batch Processing Page
    And I click element by id: "Next"
    And I click element by id: "Process!"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I select today date for field: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I enter value: "RBI" to text field with title: "Organization Unit"
    And I select the first not locked Transaction on Alerted RT Transactions

    Examples:
      | users     |
      | admin     |