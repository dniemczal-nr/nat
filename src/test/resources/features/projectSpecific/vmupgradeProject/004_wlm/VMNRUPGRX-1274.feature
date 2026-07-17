#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1274" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1274
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1274] - IETWLMSP Workflow Changes - Reopen Hibernated Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing a search criteria in WLM view on All Alerts:
      | field                | value             |
      | Alert ID             | W%                |
      | Created Between/From | 01/01/2015        |
      | Active/Inactive      | Inactive          |
      | Status               | WLM IET Disproved |
    And I enter value: "W%" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_BatchName_1"
    And I click button with label: "Search"
    Then I see at least: "1" rows in All Alerts section
    And I will remember First Available Alert Id on All Alerts Page
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_8"
    And I click element by id: "ToolTables_VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_13"
    # Note: Batch name extraction step removed due to custom table structure - using Alert ID filtering instead
    # And I extract batch name from first row of table "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" and store it
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "VMWLM__uSPReOpen(WLMIETDisproved)"
    Then I assert that I can see any element with the following texts
      | Action                                  |
      | Reason                                  |
      | Comment                                 |
      | The rows to remove from exclusion lists |
    And I wait for end of the processing
    And I click radio button with label: "None"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Cancel']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and contains(@class, 'disabledButton') and .//span[normalize-space()='< Previous']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Save']]"
    When I click button with label: "Cancel"
    Then I assert that I can see any element with the following texts
      | WLM Sanctions and PEP Alert |
    And I assert that Alert status is "WLM IET Disproved"
    When I click element by id: "VMWLM_BatchAlertDetails_Section_EimInt_v47tab"
    Then I see text: "" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_assignedToName_v47"
    And I see text: "" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_assignedBy_Name_v47"
    And I see text: "<user>" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_Alert_LastUpdatedBy_v47"
    When I click element by id: "VMWLM__uSPReOpen(WLMIETDisproved)"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndComment_for_ReOpen__WLM_Comment"
    And I click button with label: "Save"
    And I click element by id: "VMWLM_BatchAlertDetails_Section_EimInt_v47tab"
    Then I see text: "" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_assignedToName_v47"
    And I see text: "" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_assignedBy_Name_v47"
    And I see text: "<user>" in : "VMWLM_BatchAlertDetails_Section_EimInt_v47__WLM_Alert_LastUpdatedBy_v47"
    When I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    Then I assert that I can see any element with the following texts
      | Audit Log |
      | Reopen    |
    When I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    # Note: Batch name filtering removed - will search by alert ID in batch instead
    # And I enter extracted data to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Employees VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I click on element with XPath: "//a[starts-with(@title, 'Batch name: ')]"
    And I enter remembered value into field with id "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable_WLM_Alert_ID_filterCell_0"
    Then I assert table with name "WLM_CustomerBatch_MatchResult_ListAlert_EimInt_interactiveListTable" has at least one row
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I assert that I am on the "Watch List Manager" screen on All Alerts Page
    And I enter remembered value into field with id "VMWLM_AlertsSearch__VMWLM_AlertsSearch_AlertID_1"
    And I enter value: "01/01/2015" to text field with Id: "VMWLM_AlertsSearch__VMWLM_AlertsSearch_CreatedBetween_1__FROM"
    And I click button with label: "Search"
    And I enter remembered value into field with id "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_VMWLM_EIM_AlertId_2_3_filterCell_0"
    Then I assert table with name "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable" has at least one row
    When I click on select checkbox in row: "1" in table id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable"
    And I assign alert to "VM LPE Supervisor Test" using Mass Action Assign on All Alerts Page
    And I logout
    And I wait here for: "3" seconds
    And I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I click on element with XPath: "//*[@id='outerSectionVMWLM_MyAlertsSearch']//span[contains(@class,'minMaxButton')]"
    And I enter value: "01/01/2015" to text field with Id: "VMWLM_MyAlertsSearch__VMWLM_AlertsSearch_LastUpdatedBetween__FROM"
    And I enter value: "01/01/2015" to text field with Id: "VMWLM_MyAlertsSearch__VMWLM_AlertsSearch_CreatedBetween__FROM"
    And I enter remembered value into field with id "VMWLM_MyAlertsSearch__VMWLM_AlertsSearch_AlertID"
    And I click button with label: "Search"
    Then I assert table with name "WLM_MyAlertsSearchResults_interactiveListTable" has at least one row
    And I logout

    Examples:
      | user         | user2         |
      | test_lpe_inv | test_lpe_supr |

