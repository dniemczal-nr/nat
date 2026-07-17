#mvn clean test "-Dapplication.environment=vm_qa2110" "-Dcucumber.filter.tags=@VMNRUPGRX-1730" "-Dbrowser=chrome" "-DcustomBrowserImpl=com.util.ChromeOptionsImpl" "-Dmaximise=true" "-Dwebdriver.chrome.driver=C:\Users\VinaySM\IdeaProjects\beast\chromedriver-win64\chromedriver-win64\chromedriver.exe"

@VMNRUPGRX-1730
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1730] - All Screening Batch-->All Batch Alert , while users click the Matches hyperlink it navigates to 'Matches in selected alert' screen with 'Outcome' button.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified values in All Batches Screen are displayed
    # Step 1: Login
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Pre-step: Find a Suspected alert via All Alerts (guarantees Outcome button)
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Suspected  |
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then I see at least: "1" rows in All Alerts section
    And I wait for end of the processing
    # Remember alert ID and extract its batch name
    When I will remember First Available Alert Id on All Alerts Page
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_8"
    And I wait for end of the processing
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_13"
    And I wait for end of the processing
    And I extract batch name from first row of table "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" and store it
    # Step 2: Navigate to All Screening Batches — search by extracted batch name
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Employees VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM RT" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Ended" from dropdown list with name: "BATCH_STATE"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I wait for end of the processing
    # Open the batch containing our Suspected alert
    And I click on element with XPath: "//a[starts-with(@title, 'Batch name:')]"
    And I wait for end of the processing
    Then I assert table with name "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable" has at least one row
    # Step 3: Filter by remembered Suspected alert ID → click Matches
    And I enter remembered value into field with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_Alert_ID_filterCell_0"
    And I wait for end of the processing
    And I click link in the field with //td[contains(@class,'NUMBER_OF_MATCHES')]//a[contains(@title,'Matches: ')] in the table with id WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable
    And I wait for end of the processing
    # Step 4: Verify Outcome button is present and click it
    And I scroll to element with XPath: "//a[contains(@title,'Outcome')]"
    Then I assert that link "//a[contains(@title,'Outcome')]" is present
    And I assert that button with label "Mass Outcome For Selected Matches" is not present on Common NetReveal screen
    When I click on element with XPath: "//a[contains(@title,'Outcome')]"
    Then I assert that I can see any element with the following texts
      | Outcome and Reason for SAN, OWL and PEP |
    And I assert that I can see any element with the following ids
      | VMWLM_SimplyOutcomeAndReasonforPEP__REASON_OUTCOME_ID__0               |
      | VMWLM_SimplyOutcomeAndReasonforPEP__VMWLM_Outcome_Comment__0           |
      | checkbox_VMWLM_SimplyOutcomeAndReasonforPEP__WLM_AddToExclusionList__0 |
    # Step 5 - Case 1: Comment='1'; Exclusion=NO → Error
    When I select outcome value: "False Match" from dropdown list with id: "VMWLM_SimplyOutcomeAndReasonforPEP__REASON_OUTCOME_ID__0"
    And I enter value: "1" to text field with Id: "VMWLM_SimplyOutcomeAndReasonforPEP__VMWLM_Outcome_Comment__0"
    And I click button with label: "Save"
    Then I should see message: "VMWLM001 - You must enter a minimum of 2 characters in the Comment field to proceed"
    # Step 5 - Case 2: Comment='1'; Exclusion=YES → Error
    When I select outcome value: "False Match" from dropdown list with id: "VMWLM_SimplyOutcomeAndReasonforPEP__REASON_OUTCOME_ID__0"
    And I enter value: "1" to text field with Id: "VMWLM_SimplyOutcomeAndReasonforPEP__VMWLM_Outcome_Comment__0"
    And I click on checkbox with id: "checkbox_VMWLM_SimplyOutcomeAndReasonforPEP__WLM_AddToExclusionList__0"
    And I click button with label: "Save"
    Then I should see message: "VMWLM001 - You must enter a minimum of 2 characters in the Comment field to proceed"
    # Step 5 - Case 3: Comment='12'; Exclusion=NO → Success → alert auto-Disproved
    When I select outcome value: "False Match" from dropdown list with id: "VMWLM_SimplyOutcomeAndReasonforPEP__REASON_OUTCOME_ID__0"
    And I enter value: "12" to text field with Id: "VMWLM_SimplyOutcomeAndReasonforPEP__VMWLM_Outcome_Comment__0"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    # Step 9: Verify Disproved status in bottom All Batch Alerts table on same page
    And I wait for end of the processing
    Then I assert that I can see any element with the following texts
      | Disproved |
    And I logout

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if mass action for outline works correctly and alert becomes Disproved
    # Step 1: Login fresh
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Pre-step: Find another Suspected alert via All Alerts
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Suspected  |
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then I see at least: "1" rows in All Alerts section
    And I wait for end of the processing
    # Remember alert ID and extract its batch name
    When I will remember First Available Alert Id on All Alerts Page
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_8"
    And I wait for end of the processing
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_13"
    And I wait for end of the processing
    And I extract batch name from first row of table "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" and store it
    # Step 2: Navigate to All Screening Batches — search by extracted batch name
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Employees VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM RT" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Ended" from dropdown list with name: "BATCH_STATE"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I wait for end of the processing
    # Open the batch containing our Suspected alert
    And I click on element with XPath: "//a[starts-with(@title, 'Batch name:')]"
    And I wait for end of the processing
    Then I assert table with name "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable" has at least one row
    # Step 3: Filter by remembered Suspected alert ID → click Matches
    And I enter remembered value into field with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_Alert_ID_filterCell_0"
    And I wait for end of the processing
    And I click link in the field with //td[contains(@class,'NUMBER_OF_MATCHES')]//a[contains(@title,'Matches: ')] in the table with id WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable
    And I wait for end of the processing
    # Step 4: Click Outcome button
    And I scroll to element with XPath: "//a[contains(@title,'Outcome')]"
    And I click on element with XPath: "//a[contains(@title,'Outcome')]"
    Then I assert that I can see any element with the following texts
      | Outcome and Reason for SAN, OWL and PEP |
    # Step 6: Select ALL matches → click Mass Outcome button
    When I click on checkbox with id: "allboxId_VMWLM_SimplyOutcomeAndReasonforPEP"
    And I click button with label: "Mass Outcome For Selected Matches"
    # Step 7: Fill popup → Save
    And I enter value: "test" to text field with Id: "VMWLM_MultipleOutcomeActionSimply__WLM_Outcome_CommentMass"
    And I click on checkbox with id: "checkbox_VMWLM_MultipleOutcomeActionSimply__WLM_AddToExclusionListMass"
    And I click button with label: "Save" in popup section
    # Verify success message
    Then I should see message: "CFG-20009 - Workflow action completed."
    # Step 9: Verify Disproved status in bottom All Batch Alerts table on same page
    # Step 8 not needed — Mass Outcome ALL matches = all done in one shot → Disproved immediately
    And I wait for end of the processing
    Then I assert that I can see any element with the following texts
      | Disproved |
    And I logout

    Examples:
      | user  |
      | admin |