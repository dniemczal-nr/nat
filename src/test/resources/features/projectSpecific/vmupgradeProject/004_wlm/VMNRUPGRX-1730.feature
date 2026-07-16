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
      | Status               | New        |
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then  I see at least: "1" rows in All Alerts section
    And I wait for end of the processing
    When I click on checkbox with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_checkAll"
    And I hove over element with title: "Key Actions"
    And I click element by id: "VMWLMRT_WLM_AlertsSearchResults_1WLM_MassActionWorkflowBatch_1VMWLM_MassActionWorkflows_120"
    And I select value: "Assign" from dropdown list with name: "ACTION_CODE"
    And I select value: "Assigned" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "VMWLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "VMWLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Assigned        |
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then  I see at least: "1" rows in All Alerts section
    And I wait for end of the processing
    When I will remember First Available Alert Id on All Alerts Page
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_8"
     And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_13"
     And I wait for end of the processing
     And I extract batch name from first row of table "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" and store it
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
    And I wait for end of the processing
    Then I assert table with name "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable" has at least one row
    And I enter remembered value into field with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_Alert_ID_filterCell_0"
    And I click link in the field with //td[contains(@class,'NUMBER_OF_MATCHES')]//a[contains(@title,'Matches: ')] in the table with id WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable
    And I click on element with XPath: "//div[contains(@id,'MatchResult')]//a[contains(@title,'Outcome')]"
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
     #Case 4:
     When I click on element with XPath: "//div[contains(@id,'MatchResult')]//a[contains(@title,'Outcome')]"
     Then I assert that I can see any element with the following texts
       | Outcome and Reason for SAN, OWL and PEP |
     When I select outcome value: "False Match" from dropdown list with id: "VMWLM_SimplyOutcomeAndReasonforPEP__REASON_OUTCOME_ID__0"
     And I enter value: "12" to text field with Id: "VMWLM_SimplyOutcomeAndReasonforPEP__VMWLM_Outcome_Comment__0"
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
    When I will remember First Available Alert Id on All Alerts Page
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_8"
     And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_13"
     And I wait for end of the processing
     And I extract batch name from first row of table "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" and store it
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
    And I wait for end of the processing
    Then I assert table with name "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable" has at least one row
    And I enter remembered value into field with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_Alert_ID_filterCell_0"
    And I click link in the field with //td[contains(@class,'NUMBER_OF_MATCHES')]//a[contains(@title,'Matches: ')] in the table with id WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable
    And I click on element with XPath: "//div[contains(@id,'MatchResult')]//a[contains(@title,'Outcome')]"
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