#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1569
@wlm_regression
@full_regression
@tz_testing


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
      | Alert ID             | W%       |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status              | Suspected   |
    Then  I see at least: "1" rows in All Alerts section
    Then I will remember First Available Alert Id on All Alerts Page
    Then I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_8"
    Then I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_12"
    Then I get table with name "WLM_AlertsSearchResults_interactiveListTable" and store in TABLE_CONTENT
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    Then I click element by id: "WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_ActiveWLMBatchesFilter_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    Then I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"

    And I click button with label: "Submit"


    Examples:
      | user  |
      |test_lpe_inv         |