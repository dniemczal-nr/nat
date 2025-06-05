#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1569
@wlm_regression
@full_regression



Feature: [VMNRUPGRX-1569] - Duplicate value is available for 'Suspected ' in Status field LOV in the All Batch alerts screen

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
      | Status               | Suspected  |
    Then  I see at least: "1" rows in All Alerts section
    Then I will remember First Available Alert Id on All Alerts Page
    Then I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_8"
    Then I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_12"
    Then I extract data from table "WLM_AlertsSearchResults_interactiveListTable" for row "2006" and column class "BATCH_NAME" and store it
    Then I extract data from table "WLM_AlertsSearchResults_interactiveListTable" for row "2006" and store it
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    Then I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    Then I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    Then I click button with label: "Submit"
    Then I click on element with XPath: "//*[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']/tbody/tr[1]/td[2]/a"
    Then I click on element with XPath: "//*[@id='WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_status_EimInt_filterCell']/span/button"
    Then I see only following values in dropdown field "ui-id-2" without duplicates:
      | VALUE                     |
      | Assigned                  |
      | Closed                    |
      | Disproved                 |
      | New                       |
      | Referred                  |
      | Reopened                  |
      | Ringfenced                |
      | Suspected                 |
      | True - Inside PEP Policy  |
      | True - OWL                |
      | True - Outside PEP Policy |
      | True - Sanction           |
      | WLM IET Disproved         |
    Then I select value: "S_VMWLM_WL_008" from dropdown list with id: "ui-id-2"
    Then I check if value from element "//*[@id='2006']/td[3]/a" exists in extracted row

    Examples:
      | user         |
      | test_lpe_inv |