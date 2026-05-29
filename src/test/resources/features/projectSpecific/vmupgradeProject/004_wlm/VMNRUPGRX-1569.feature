#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1569
@wlm_regression
@full_regression
@wlm_regression_set_01


Feature: [VMNRUPGRX-1569] - Duplicate value is available for 'Suspected ' in Status field LOV in the All Batch alerts screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified values are displayed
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
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then  I see at least: "1" rows in All Alerts section
    When I will remember First Available Alert Id on All Alerts Page
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_8"
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_13"
    And I extract data from table "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" for row "2006" and column class "BATCH_NAME" and store it
    And I extract data from table "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" for row "2006" and store it
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I click on element with XPath: "//a[starts-with(@title, 'Batch name:')]"
    And I click on element with XPath: "//button[@aria-label='Filter Options']"
    Then I see only following values in dropdown field "ui-id-2" without duplicates:
      | VALUE                                         |
      | Assigned                                      |
      | Closed                                        |
      | Disproved                                     |
      | New                                           |
      | Referred                                      |
      | Reopened                                      |
      | Ringfenced                                    |
      | Suspected                                     |
      | True - Inside AMS Policy                      |
      | True - Inside AMS Policy (Basic Account Only) |
      | True - Inside PEP Policy                      |
      | True - OWL                                    |
      | True - Outside AMS Policy                     |
      | True - Outside PEP Policy                     |
      | True - Sanction                               |
      | WLM IET Disproved                             |
    When I select value: "S_VMWLM_WL_008" from dropdown list with id: "ui-id-2"
    Then I check if value from element "//td[contains(@class, 'ALERT_IDENTIFIER')]/a[starts-with(@title, 'Alert ID:')]" exists in extracted row

    Examples:
      | user         |
      | test_lpe_inv |