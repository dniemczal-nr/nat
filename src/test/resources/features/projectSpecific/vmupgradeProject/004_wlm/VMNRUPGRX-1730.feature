#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1730" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1730
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1730] - All Screening Batch-->All Batch Alert , while users click the Matches hyperlink it navigates to 'Matches in selected alert' screen with 'Outcome' button.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified values in All Batches Screen are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Assigned   |
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then  I see at least: "1" rows in All Alerts section
    And I wait here for: "2" seconds
    And I am getting Alert ID from first Alert on All Alerts Page
    And I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_8"
    Then I ensure the checkbox with id "ToolTables_WLM_AlertsSearchResults_interactiveListTable_12" is selected
    And I wait here for: "3" seconds
    And I extract batch name from first row of table "WLM_AlertsSearchResults_interactiveListTable" and store it
    And I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_8"
    Then I ensure the checkbox with id "ToolTables_WLM_AlertsSearchResults_interactiveListTable_12" is selected
    And I click the center of the page
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Employees VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I click on element with XPath: "//a[starts-with(@title, 'Batch name:')]"
    And I enter remembered value into field with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_Alert_ID_filterCell_0"
    And I click link in the field with //td[contains(@class,'NUMBER_OF_MATCHES')]//a[contains(@title,'Matches: ')] in the table with id WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable
    And I click button with label: "WLM_CustomerBatch_Result_ListMatches_EimIntWLM_AlertMatchOutcome10"
    Then I assert that I can see any element with the following texts
      | Outcome and Reason for SAN, OWL and PEP |
    When I select outcome value: "False Match" from dropdown list with id: "VMWLM_SimplyOutcomeAndReasonforPEP__REASON_OUTCOME_ID__0"
    And I enter value: "1" to text field with Id: "VMWLM_SimplyOutcomeAndReasonforPEP__VMWLM_Outcome_Comment__0"
    And I click on checkbox with id: "checkbox_VMWLM_SimplyOutcomeAndReasonforPEP__WLM_AddToExclusionList__0"
    And I click button with label: "Save"
    Then I should see message: "VMWLM001 - You must enter a minimum of 2 characters in the Comment field to proceed"
    #Case 2
    When I select outcome value: "False Match" from dropdown list with id: "VMWLM_SimplyOutcomeAndReasonforPEP__REASON_OUTCOME_ID__0"
    And I enter value: "1" to text field with Id: "VMWLM_SimplyOutcomeAndReasonforPEP__VMWLM_Outcome_Comment__0"
    And I click button with label: "Save"
    Then I should see message: "VMWLM001 - You must enter a minimum of 2 characters in the Comment field to proceed"
    #Case 3:
    And I select outcome value: "False Match" from dropdown list with id: "VMWLM_SimplyOutcomeAndReasonforPEP__REASON_OUTCOME_ID__0"
    And I enter value: "12" to text field with Id: "VMWLM_SimplyOutcomeAndReasonforPEP__VMWLM_Outcome_Comment__0"
    And I click on checkbox with id: "checkbox_VMWLM_SimplyOutcomeAndReasonforPEP__WLM_AddToExclusionList__0"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if mass action for outline works correctly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Assigned   |
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then  I see at least: "1" rows in All Alerts section
    And I wait here for: "2" seconds
    When I am getting Alert ID from first Alert on All Alerts Page
    And I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_8"
    Then I ensure the checkbox with id "ToolTables_WLM_AlertsSearchResults_interactiveListTable_12" is selected
    And I wait here for: "3" seconds
    And I extract batch name from first row of table "WLM_AlertsSearchResults_interactiveListTable" and store it
    And I click element by id: "ToolTables_WLM_AlertsSearchResults_interactiveListTable_8"
    Then I ensure the checkbox with id "ToolTables_WLM_AlertsSearchResults_interactiveListTable_12" is selected
    And I click the center of the page
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Employees VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I click on element with XPath: "//a[starts-with(@title, 'Batch name:')]"
    And I enter remembered value into field with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_Alert_ID_filterCell_0"
    And I click link in the field with //td[contains(@class,'NUMBER_OF_MATCHES')]//a[contains(@title,'Matches: ')] in the table with id WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable
    And I click button with label: "WLM_CustomerBatch_Result_ListMatches_EimIntWLM_AlertMatchOutcome10"
    Then I assert that I can see any element with the following texts
      | Outcome and Reason for SAN, OWL and PEP |
    When I click on checkbox with id: "allboxId_VMWLM_SimplyOutcomeAndReasonforPEP"
    And I click button with label: "Mass Outcome For Selected Matches"
    And I enter value: "test" to text field with Id: "VMWLM_MultipleOutcomeActionSimply__WLM_Outcome_CommentMass"
    And I click on checkbox with id: "checkbox_VMWLM_MultipleOutcomeActionSimply__WLM_AddToExclusionListMass"
    And I click button with label: "Save" in popup section
    Then I assert that Alert status is "Disproved"
    And I logout

    Examples:
      | user  |
      | admin |