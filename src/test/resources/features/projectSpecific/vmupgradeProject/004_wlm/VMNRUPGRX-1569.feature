#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1569" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@wlm_set1
@VMNRUPGRX-1569
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1569] - Duplicate value is available for 'Suspected ' in Status field LOV in the All Batch alerts screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified values are displayed
    # Step 1 - Login
    When I log into NetReveal as "<user>"
    And I am on Main Menu

    # Step 2 - Search for Alert in Suspected status
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Suspected  |
      | Batch Name           | W%         |
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then I see at least: "1" rows in All Alerts section

    # Step 3 - Get Batch Name from results
    When I will remember First Available Alert Id on All Alerts Page
    And I add the "Batch Name" column to the result section on all alerts if not visible
    And I extract data from table "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" for row XPath ".//tbody/tr[1]" and column class "BATCH_NAME" and store it

    # Step 4 - Navigate to All Screening Batches and find the batch
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Employees VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM RT" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    Then I assert that I can see any button with the following XPath "//a[contains(@title,'Batch name:')]"
    And I click on element with XPath: "//a[contains(@title,'Batch name:')]"

    # Step 5 - Check Status dropdown has no duplicates (Core Bug Check)
    Then I assert that I can see any button with the following XPath "//button[@aria-label='Filter Options']"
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

    # Step 6 - Filter by Suspected and verify alert appears
    When I click on element with XPath: "//ul[@id='ui-id-2']//a[normalize-space()='Suspected']"
    Then I verify alert is present in "Suspected" status on Screening Batches Page
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
