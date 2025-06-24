#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3269" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3269
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3269] - WLM Full Customer List vs. Delta Watchlist Screening

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Check if WLM Full Customer List vs. Delta Watchlist Screening works correctly for specified user
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "BEAST_TZ_" from template, edit it with "" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted signals increased by "1" than stored for "210" seconds
    And The remembered customer is present in Customers table
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter current date value to text field with id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    #And I click first link on table with id: "WLM_ActiveWLMBatches_EimInt_interactiveListTable"
    And I click on element with XPath: "//a[starts-with(@title, 'Batch name:')]"
    Then The remembered customer exists in the table with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable"


    Examples:
      | user                |
      | test_lpe_risksysmgr |