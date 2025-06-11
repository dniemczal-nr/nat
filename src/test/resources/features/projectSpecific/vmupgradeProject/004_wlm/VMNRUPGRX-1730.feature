#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1730" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1730
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1730] - All Screening Batches >> Batch Report hyperlink - Not able to access through Investigator/Sr investigator role

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Assigned   |
    Then  I see at least: "1" rows in All Alerts section
    When I get the Alert ID from the first Alert on the All Alerts Page
    And I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_8"
    And I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_12"
    And I extract batch name from first row of table "WLM_AlertsSearchResults_interactiveListTable" and store it
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Employees VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I click on element with XPath: "//*[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']/tbody/tr/td[2]/a"
    And I enter remembered value into field with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_Alert_ID_filterCell_0"
    And I click on element with XPath: "//table[@id='WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable']//tbody//a[contains(@title, 'Matches: ')]"
    And I click button with label: "WLM_CustomerBatch_Result_ListMatches_EimIntWLM_AlertMatchOutcome10"

    Examples:
      | user  |
      | admin |