#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3268" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3268
@wlm_regression
@full_regression
@wlm_regression_set_02

Feature: [VMNRUPGRX-3268] - VM WLM Adhoc Full to Full batch processing

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Check if WLM Full Customer List vs. Delta Watchlist Screening works correctly for specified user
    When I execute the following query and assert data exists in the database
      | SELECT * FROM CUSTOMERS FETCH FIRST 200 ROWS ONLY |
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click link with title: "List Name: VM Ad Hoc Lists"
    Then I assert table with name "sys_wlm_section_ListData_StdList_listTable" has at least one row
    When I put file "VMUK_FlagFile_F2F.txt" from "Templates" local test files into "Batch Server Acquisition" remote server folder
    And I wait here for: "240" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter current date value to text field with id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I wait here for: "600" seconds
    And I click button with label: "Submit"
    Then I assert that I can see any element with text "Ended" at XPath "//*[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']//tr[1]/td[contains(concat(' ', normalize-space(@class), ' '), ' BATCH_STATE ') and normalize-space()='Ended']"

    Examples:
      | user                |
      | test_lpe_risksysmgr |