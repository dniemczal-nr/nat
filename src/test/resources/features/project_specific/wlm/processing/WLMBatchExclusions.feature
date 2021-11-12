@all
@common
@P2
@WLMBatch_Exclusions
Feature: [WLM_BATCH][P2] WLM Batch - Exclusions

  Background:
    Given I open environment

  @DNBPLATMIG-1208
  @DNBPLATMIG-1258
  @DNBPLATMIG-1652
  @DNBPLATMIG-2245
  @DNBPLATMIG-2575
  Scenario: WLM Batch - Exclusions
    When I log into application by login: "wlm_batch_exclusions" and password: "Password1"
    And I go to Customer with id: "83010500000"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I see tab with part label: "Sanction Matches"
    And I see tab with part label: "PEP Matches"
    And I see tab with part label: "Matches"
    And I click on tab with part of label: "Sanction Matches"
    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1" in row: "1" in section name: "Sanction Matches (2)"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I see warning containing message: "The New Alert is not assigned to any user. Please, Assign the alert before Excluding."
    And I click WLM Key Action button with label: "Assign To Me"
    When I run test for following jira stories: "DNBPLATMIG-1253"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I enter value: "Match Exclude test 1" to text field: "COMMENT"
    And I click button with label: "Exclude"
#  Automatically prefilled information when excluding Sanction and PEP matches
    And I see following values in table in section with following name
      | VALUE                | FIELD NAME                       | ROW NUMBER | SECTION NAME     |
      | Yes                  | cell_DNB_WLM_Excluded_RealTime_1 | 1          | Sanction Matches |
      | Match Exclude test 1 | COMMENT                          | 1          | Sanction Matches |
    And I see following values in table in section with following name
      | VALUE                | FIELD NAME                       | ROW NUMBER | SECTION NAME     |
      | Yes                  | cell_DNB_WLM_Excluded_RealTime_1 | 2          | Sanction Matches |
      | Match Exclude test 1 | COMMENT                          | 2          | Sanction Matches |
    When I run test for following jira stories: "DNBPLATMIG-2719,DNBPLATMIG-2432"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "Confirmed Sanctioned" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click button with label: "List Name: Confirmed Sanctioned list"
    And I select value: "COMMENT" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "Match Exclude test 1" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "Match Exclude test 1" in row: "1" in column with text: "COMMENT" in section name: "List Data"
    And I go to Customer with id: "83010500000"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I enter value: "Match Exclude test 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I click button with label: "List Name: Confirmed Sanctioned list"
    And I select value: "COMMENT" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "Match Exclude test 2" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "Match Exclude test 2" in row: "1" in column with text: "COMMENT" in section name: "List Data"
    And I enter value: "Match Exclude test 1" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "Match Exclude test 1" in row: "1" in column with text: "COMMENT" in section name: "List Data"
    And I see expired date in field: "EXPIRY_DATE"
    And I go to Customer with id: "83010500000"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I clear step specific jiras
    And I click on tab with part of label: "PEP Matches"
    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1_1" in row: "1" in section name: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    When I run test for following jira stories: "DNBPLATMIG-2244"
    And I see value: "International PEP" in dropdown list with name: "CATEGORY"
    And I see value: "Not categorized" in dropdown list with name: "CATEGORY"
    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
    And I clear step specific jiras
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I see following values in table in section with following name
      | VALUE     | FIELD NAME                         | ROW NUMBER | SECTION NAME     |
      | Yes       | cell_DNB_WLM_Excluded_RealTime_1_1 | 1          | Sanction Matches |
      | Exclude 2 | COMMENT                            | 1          | Sanction Matches |
    And I see following values in table in section with following name
      | VALUE     | FIELD NAME                         | ROW NUMBER | SECTION NAME     |
      | Yes       | cell_DNB_WLM_Excluded_RealTime_1_! | 2          | Sanction Matches |
      | Exclude 2 | COMMENT                            | 2          | Sanction Matches |
    And I click WLM Key Action button with label: "Match"
    Then I see warning containing message: "Could not execute workflow action. Please evaluate all of the relations before matching the alert."
    When I run test for following jira stories: "DNBPLATMIG-2609"
    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
    #    And I click popup with hint: "PEP Risk", in row: "1" in field "cell_DNB_WLM_PEPRiskRelEv_RelatedPEPRisk" in section name: "PEP Risk Relationship Evaluation"
    #    When I run test for following jira stories: "DNBPLATMIG-2244,DNBPLATMIG-2562,DNBPLATMIG-1383"
    #    And I select value: "HIGH _RISK" from dropdown list with name: "PEP_TYPE" in popup section
    #    And I select value: "LOW RISK" from dropdown list with name: "PEP_TYPE" in popup section
    #    And I select value: "NO RISK" from dropdown list with name: "PEP_TYPE" in popup section
    #    And I select value: "UNKNOWN" from dropdown list with name: "PEP_TYPE" in popup section
    And I select value: "HIGH_RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I select value: "LOW RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I select value: "NON_PEP" from dropdown list with name: "ROLE_PEP_TYPE"
    And I select value: "UNKNOWN" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click on tab with part of label: "PEP Matches"
    And I click button with label: "Clear Exclusion"
    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
    And I do not see any element with id: "DNB_WLM_PEPRiskRelationshipEvaluation_2__ROLE_PEP_TYPE__0"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I enter value: "test" to text field: "COMMENT"
    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
    And I select value: "UNKNOWN" from dropdown list with name: "ROLE_PEP_TYPE"
    And I select value: "LOW RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I select value: "NON_PEP" from dropdown list with name: "ROLE_PEP_TYPE"
    And I select value: "HIGH_RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-2912,DNBPLATMIG-2475"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I enter value: "test" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click on tab with part of label: "Self PEP Matches"
    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
    And I enter value: "test self PEP" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click button with label: "Exclude anyway"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "Confirmed Self Declared PEP list" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click button with label: "List Name: Confirmed Self Declared PEP list"
    And I select value: "COMMENT" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "test self PEP" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "test self PEP" in row: "1" in column with text: "COMMENT" in section name: "List Data"
    And I see value: "International PEP" in row: "1" in column with text: "PEP_CATEGORY" in section name: "List Data"
    And I see value: "NICHOLAS GOCHE TASUNUNGURWA" in row: "1" in column with text: "PEP_NAME" in section name: "List Data"
    And I go to Customer with id: "83010500000"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
    And I clear step specific jiras
    And I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I see alert status: "Confirmed"
    And I logout from application

  @DNBPLATMIG-2010
  @DNBPLATMIG-1202
  @DNBPLATMIG-2268
  Scenario: Change Pep risk for Contact person Related customer Screen test
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    When I enter value: "CHARLES TAYLOR" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I click WLM Key Action button with label: "Assign To Me"
    When I run test for following jira stories: "DNBPLATMIG-2247"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I clear step specific jiras
    And I do not see icon button with hint: "PEP Risk"
    And I click on tab with part of label: "Sanction Matches"
    And I select value: "Confirmed Sanctioned List" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I do not see icon button with hint: "PEP Risk"
    And I run test for following jira stories: "DNBPLATMIG-2606"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP List" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I clear step specific jiras
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I click icon button with hint: "PEP Risk"
    And I select value: "HIGH RISK" from dropdown list with name: "PEP_TYPE" in popup section
    And I click button with label: "Update" in popup section
    When I run test for following jira stories: "DNBPLATMIG-2998"
    And I click on tab with label: "Alert Management"
    And I do not see any value in field: "CLOSED_ON" in section name: "Alert Management"
    And I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I see alert status: "Confirmed"
    And I select value: "DATE_TIME" from "SELECT_CURRENT_DATE" where "1=1"
    And I see value: "[DATE_TIME]" in field: "CLOSED_ON"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I do not see any value in field: "CLOSED_ON" in section name: "Alert Management"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page
