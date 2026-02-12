#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1432" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1432
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1432] - Able to perform mass action on WLM Alerts of different active status from My Alerts (WLM) and All Alerts(WLM) screen.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if mass action on WLM Alerts of different active status from My Alerts (WLM) and All Alerts(WLM) screen is working as expected
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Inactive   |
      | Status               | Disproved  |
    #Step4
    And I select the checkbox for 2 rows with status "Disproved" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Ringfence" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Ringfence Alert" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    Then I should see message: "WRN5096 - Cannot perform the action. Selected Alerts should be in valid status."
    #Step5
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Referred   |
    And I select the checkbox for 2 rows with status "Referred" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Ringfence" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Ringfence Alert" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    Then I should see message: "WRN5096 - Cannot perform the action. Selected Alerts should be in valid status."
    #step6
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | New        |
    And I select the checkbox for 2 rows with status "New" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Ringfence" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Ringfence Alert" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #step7
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | New        |
    And I select the checkbox for 2 rows with status "New" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Refer" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Refer to senior colleague" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    Then I should see message: "WRN5096 - Cannot perform the action. Selected Alerts should be in valid status."
    #step8
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Inactive   |
      | Status               | Disproved  |
    And I select the checkbox for 2 rows with status "Disproved" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Refer" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Refer to senior colleague" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    Then I should see message: "WRN5096 - Cannot perform the action. Selected Alerts should be in valid status."
    #step9
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Assigned   |
    And I select the checkbox for 2 rows with status "Assigned" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Refer" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Refer to senior colleague" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #step10
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Referred   |
    And I select the checkbox for 2 rows with status "Referred" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    Then I should see message: "WRN5579 - You have selected Alerts with incorrect Status to Exclude."
    #step11
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Referred   |
    And I select the checkbox for 2 rows with status "Referred" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    Then I should see message: "WRN5579 - You have selected Alerts with incorrect Status to Exclude."
    #step12
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Assigned   |
    And I select the checkbox for 2 rows with status "Assigned" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__REASON_CODE"
    And I select value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM_MassActionWorkflowBatch_Popup__EIM_Comment"
    And I click button with label: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10" in popup section name: "WLM - Sanction & PEP Actions"
    And I select value: "Subject Worldcheck Exclusion list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click element by id: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |