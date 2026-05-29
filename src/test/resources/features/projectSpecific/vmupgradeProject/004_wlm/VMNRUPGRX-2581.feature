#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-2581" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -DappHostName=10.222.85.14 -DappPort=9080

@VMNRUPGRX-2581
@wlm_regression
@full_regression
@wlm_regression_set_02

Feature: [VMNRUPGRX-2581] - Detection - AML Analytics FF - Full AML Analytics against Full WC Sanctions

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Detection - AML Analytics FF - Full AML Analytics against Full WC Sanctions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    Then I check if "AML Analytics FF" data source is available in "Data Sources" section and click it
    And I check if "Full AML Analytics Subject against Full WC Sanctions" data source is available in "Detection Check" section and click it
    And I Verify if configuration matches the documentation:
      | field                  | value                                                                                                                                                                                         |
      | Data Source Conditions | Check all entries in the AML Analytics FF data source where                                                                                                                                   |
      | Data Source Conditions | the data source field organization is equal to the value VMAMLA                                                                                                                               |
      | List Checks            | Generate an alert when                                                                                                                                                                        |
      | List Checks            | there is an entry in the WC SANCTIONS GROUP list where                                                                                                                                        |
      | List Checks            | the index EXTENDED_WC_Sanctions_Name_Full has a(n) Population Based Match >= 95% [xDiff=2] and has Search Level< Typical and has Match Level< Typical with the data source field subject_name |
      | Exceptions             | Do not generate an alert when                                                                                                                                                                 |
      | Exceptions             | there is an entry in the Subject Worldcheck Exclusion list list where                                                                                                                         |
      | Exceptions             | and the index organization is equal to the data source field organization                                                                                                                     |
      | Exceptions             | the index fp_wlm_timestamp_str is equal to the data source field fp_wlm_timestamp_str                                                                                                         |
      | Exceptions             | and the index subject_id is equal to the data source field subject_id                                                                                                                         |
      | Exceptions             | and the index listentry_id is equal to a match of the WC SANCTIONS GROUP list check for the index Id                                                                                          |
      | Exceptions             | and the index listentry_sfp_upload_timestamp is equal to a match of the WC SANCTIONS GROUP list check for the index listentry_sfp_upload_timestamp                                            |
    And I assert that selected value in "Check Reason:" dropdown is "SAN"
    When I am on Main Menu
    And I open menu item: "Administration->Scheduler->Job Schedules"
    And I click element by text: "Ad hoc AML Analytics FF processing"
    Then I Verify job details:
      | field  | name            | value                                                              |
      | input  | NAME            | Ad hoc AML Analytics FF processing                                 |
      | input  | DESCRIPTION     | On demand AML Analytics FF screening for system benchmark purposes |
      | select | JOB_TO_EXECUTE  | BatchWatchJob                                                      |
      | input  | SERVER_NAME     | Standalone                                                         |
      | input  | CRON_EXPRESSION | 0/5 * * * * ?                                                      |
      | input  | JOB_TIMEOUT     | 5                                                                  |
      | select | CHILD_JOB_ID    | -1                                                                 |
    When I put file "VMNRUPGRX-2581.txt" from "Templates" local test files into "AML Analytics FF@gsv" remote server folder
    And I put file "VMNRUPGRX-2581.txt.flag" from "Templates" local test files into "AML Analytics FF@gsv" remote server folder
    And I wait here for: "60" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I click on element with XPath: "//a[@title='Report: Batch Report']"
    Then I assert that I can see any element with text "Reports on WLM batches Sanctions & PEP"
    And I verify Subject Name: "Abdel Karim CHOLLOY" on Screening Batches Page
    And I verify number of alerts: "1" on Screening Batches Page
    And I verify Detection Check: "Full AML Analytics Subject against Full WC Sanctions" on Screening Batches Page
    When I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I click button with label: "Submit"
    And I click on element with XPath: "//a[contains(@title,'Batch name:')]"
    Then I assert that Batch Alert details have following data:
      | field             | value                                                |
      | Subject Name      | Abdel Karim CHOLLOY                                  |
      | Subject ID        | 337                                                  |
      | Organization Unit | Virgin Money AMLA                                    |
      | Watchlist         | WC SANCTIONS GROUP                                   |
      | Check Name        | Full AML Analytics Subject against Full WC Sanctions |


    Examples:
      | user  |
      | admin |