#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3268" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3268
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3268] - VM WLM Adhoc Full to Full batch processing

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Check if WLM Full Customer List vs. Delta Watchlist Screening works correctly for specified user
    When I execute the following query and assert at least 5 rows exist in the database
      | SELECT * FROM CUSTOMERS FETCH FIRST 5 ROWS ONLY |
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click first link that contains text "VM Ad Hoc Lists"
    Then I assert table with name "sys_wlm_section_ListData_StdList_listTable" has at least 5 rows
    When I put file "VMUK_FlagFile_F2F.txt" from "Templates" local test files into "Batch Server Acquisition" remote server folder
    And I assert that file "VMUK_FlagFile_F2F.txt" disappeared in "Batch Server Acquisition" remote server directory waiting up to 3000 seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter current date value to text field with id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I sort Screening Batches by newest batch
    And I wait until newest Screening Batches row status is "Ended"
    Then I assert that I can see any element with text "Ended" at XPath "//*[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']//tr[1]/td[contains(concat(' ', normalize-space(@class), ' '), ' BATCH_STATE ') and normalize-space()='Ended']"
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |