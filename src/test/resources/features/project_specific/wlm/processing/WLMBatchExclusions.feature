@all
@common
@P2
@WLMBatch_Exclusions
Feature: [WLM_BATCH][P2] WLM Batch - Exclusions

  Background:
    Given I open environment

#  Needs a customer visible for wlm_batch_exclusions user, having in Open WLM Alerts an alert with Sanction and Pep mach
#  @DNBPLATMIG-1208
#  @DNBPLATMIG-1258
#  @DNBPLATMIG-1652
#  @DNBPLATMIG-2245
#  @DNBPLATMIG-2575
#  @DNBPLATMIG-3021
#  Scenario: [AC S1] WLM Batch - Exclusions
#    When I log into application by login: "wlm_batch_exclusions" and password: "Password1"
#    And I go to Customer with id: "02096044844_TEST_23"
#    And I click on tab with label: "Alerts"
#    And I click on tab with label: "Open WLM Alerts"
#    And I enter value: "New" to filter field: "Status"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
#    And I see tab with part label: "Sanction Matches"
#    And I see tab with part label: "PEP Matches"
#    And I see tab with part label: "Matches"
#    And I click on tab with part of label: "Sanction Matches"
#    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1" in row: "1" in section name: "Sanction Matches (2)"
#    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
#    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
#    And I click button with label: "Exclude"
#    And I see warning containing message: "The New Alert is not assigned to any user. Please, Assign the alert before Excluding."
#    And I click WLM Key Action button with label: "Assign To Me"
#    When I run test for following jira stories: "DNBPLATMIG-1253"
#    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
#    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
#    And I enter value: "Match Exclude test 1" to text field: "COMMENT"
#    And I click button with label: "Exclude"
##  Automatically prefilled information when excluding Sanction and PEP matches
#    And I see following values in table in section with following name
#      | VALUE                | FIELD NAME                                  | ROW NUMBER | SECTION NAME     |
#      | Yes                  | cell_DNB_WLM_Excluded_RealTime_1            | 1          | Sanction Matches |
#      | Match Exclude test 1 | cell_DNB_WLM_ExcludeList_comment_RealTime_1 | 1          | Sanction Matches |
#    And I see following values in table in section with following name
#      | VALUE                | FIELD NAME                                  | ROW NUMBER | SECTION NAME     |
#      | Yes                  | cell_DNB_WLM_Excluded_RealTime_1            | 2          | Sanction Matches |
#      | Match Exclude test 1 | cell_DNB_WLM_ExcludeList_comment_RealTime_1 | 2          | Sanction Matches |
#    When I run test for following jira stories: "DNBPLATMIG-2719,DNBPLATMIG-2432"
#    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
#    And I enter value: "Confirmed Sanctioned" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
#    And I click button with label: "List Name: Confirmed Sanctioned list"
#    And I select value: "COMMENT" from dropdown list with name: "COLUMN_NAME"
#    And I enter value: "Match Exclude test 1" to text field: "COLUMN_VALUE"
#    And I click button with label: "OK"
#    And I see value: "Match Exclude test 1" in row: "1" in column with text: "COMMENT" in section name: "List Data"
#    And I go to Customer with id: "83010500000"
#    And I click on tab with label: "Alerts"
#    And I click on tab with label: "Open WLM Alerts"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
#    And I enter value: "Match Exclude test 2" to text field: "COMMENT"
#    And I click button with label: "Exclude"
#    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
#    And I click button with label: "List Name: Confirmed Sanctioned list"
#    And I select value: "COMMENT" from dropdown list with name: "COLUMN_NAME"
#    And I enter value: "Match Exclude test 2" to text field: "COLUMN_VALUE"
#    And I click button with label: "OK"
#    And I see value: "Match Exclude test 2" in row: "1" in column with text: "COMMENT" in section name: "List Data"
#    And I enter value: "Match Exclude test 1" to text field: "COLUMN_VALUE"
#    And I click button with label: "OK"
#    And I see value: "Match Exclude test 1" in row: "1" in column with text: "COMMENT" in section name: "List Data"
#    And I see expired date in field: "EXPIRY_DATE"
#    And I go to Customer with id: "83010500000"
#    And I click on tab with label: "Alerts"
#    And I click on tab with label: "Open WLM Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
#    And I clear step specific jiras
#    And I click on tab with part of label: "PEP Matches"
#    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1_1" in row: "1" in section name: "PEP Matches"
#    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
#    When I run test for following jira stories: "DNBPLATMIG-2244"
#    And I see value: "International PEP" in dropdown list with name: "CATEGORY"
#    And I see value: "Not categorized" in dropdown list with name: "CATEGORY"
#    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
#    And I clear step specific jiras
#    And I enter value: "Exclude 2" to text field: "COMMENT"
#    And I click button with label: "Exclude"
#    And I see following values in table in section with following name
#      | VALUE     | FIELD NAME                                  | ROW NUMBER | SECTION NAME     |
#      | Yes       | cell_DNB_WLM_Excluded_RealTime_1_1          | 1          | Sanction Matches |
#      | Exclude 2 | cell_DNB_WLM_ExcludeList_comment_RealTime_1 | 1          | Sanction Matches |
#    And I see following values in table in section with following name
#      | VALUE     | FIELD NAME                                  | ROW NUMBER | SECTION NAME     |
#      | Yes       | cell_DNB_WLM_Excluded_RealTime_1_!          | 2          | Sanction Matches |
#      | Exclude 2 | cell_DNB_WLM_ExcludeList_comment_RealTime_1 | 2          | Sanction Matches |
#    And I click WLM Key Action button with label: "Match"
#    Then I see warning containing message: "Could not execute workflow action. Please evaluate all of the relations before matching the alert."
#    When I run test for following jira stories: "DNBPLATMIG-2609"
#    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
#    And I select value: "HIGH_RISK" from dropdown list with name: "ROLE_PEP_TYPE"
#    And I select value: "LOW RISK" from dropdown list with name: "ROLE_PEP_TYPE"
#    And I select value: "NON_PEP" from dropdown list with name: "ROLE_PEP_TYPE"
#    And I select value: "UNKNOWN" from dropdown list with name: "ROLE_PEP_TYPE"
#    And I click on tab with part of label: "PEP Matches"
#    And I click button with label: "Clear Exclusion"
#    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
#    And I do not see any element with id: "DNB_WLM_PEPRiskRelationshipEvaluation_2__ROLE_PEP_TYPE__0"
#    And I click on tab with part of label: "PEP Matches"
#    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
#    And I enter value: "test" to text field: "COMMENT"
#    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
#    And I select value: "UNKNOWN" from dropdown list with name: "ROLE_PEP_TYPE"
#    And I select value: "LOW RISK" from dropdown list with name: "ROLE_PEP_TYPE"
#    And I select value: "NON_PEP" from dropdown list with name: "ROLE_PEP_TYPE"
#    And I select value: "HIGH_RISK" from dropdown list with name: "ROLE_PEP_TYPE"
#    And I clear step specific jiras
#    When I run test for following jira stories: "DNBPLATMIG-2912,DNBPLATMIG-2475"
#    And I click on tab with part of label: "PEP Matches"
#    And I select value: "Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
#    And I enter value: "test" to text field: "COMMENT"
#    And I click button with label: "Exclude"
#    And I click on tab with part of label: "Self PEP Matches"
#    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
#    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
#    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
#    And I enter value: "test self PEP" to text field: "COMMENT"
#    And I click button with label: "Exclude"
#    And I click button with label: "Exclude anyway"
#    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
#    And I enter value: "Confirmed Self Declared PEP list" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
#    And I click button with label: "List Name: Confirmed Self Declared PEP list"
#    And I select value: "COMMENT" from dropdown list with name: "COLUMN_NAME"
#    And I enter value: "test self PEP" to text field: "COLUMN_VALUE"
#    And I click button with label: "OK"
#    And I see value: "test self PEP" in row: "1" in column with text: "COMMENT" in section name: "List Data"
#    And I see value: "International PEP" in row: "1" in column with text: "PEP_CATEGORY" in section name: "List Data"
#    And I see value: "NICHOLAS GOCHE TASUNUNGURWA" in row: "1" in column with text: "PEP_NAME" in section name: "List Data"
#    And I go to Customer with id: "83010500000"
#    And I click on tab with label: "Alerts"
#    And I click on tab with label: "Open WLM Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
#    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
#    And I clear step specific jiras
#    And I click WLM Key Action button with label: "Match"
#    And I click button with label: "Save"
#    And I see alert status: "Confirmed"
#    And I logout from application

  @DNBPLATMIG-2010
  @DNBPLATMIG-1202
  @DNBPLATMIG-2268
  Scenario: Change Pep risk for Contact person Related customer Screen test (PEP list)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "Jens Stoltenberg" to text field: "SUBJECT_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I enter value: "WC_PEP" to filter field: "Detection Check"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    When I enter value: "CHARLES TAYLOR" to filter field: "Customer Name"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I click WLM Key Action button with label: "Assign To Me"
    When I run test for following jira stories: "DNBPLATMIG-2247"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I clear step specific jiras
    And I click on tab with part of label: "SELF PEP Matches"
    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH RISK" in row: "1" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Update"
    And I run test for following jira stories: "DNBPLATMIG-3066"
    And I click element by text: "PEP Risk"
    And I do not see any value in row: "1" in field with header: "Pep Risk" in section name: "PEP Risk Relationship Evaluation"
    And I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-2606"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I clear step specific jiras
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH RISK" in row: "1" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Update"
    And I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I see alert status: "Confirmed"
#    And I select value: "DATE_TIME" from "SELECT_CURRENT_DATE" where "1=1"
    And I click element with label: "Alert Management"
    And I store value in field: "CLOSED_ON"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-2387
  @DNBPLATMIG-3180
    @DNBPLATMIG-2781
  Scenario: [AC S1] Check Excluding only one Match in alert with matches with different UID
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    When I go to Customer with name: "OSAMA BIN LADEN"
    And I click on tab with label: "Alerts"
    And I enter value: "WLM - Sanctions & PEP" to filter field: "Type/Sub-Type"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see value: "3969" in field: "cell_DNB_WLM_UID_1" in row: "1" in section name: "Sanction Matches (8)"
    And I select value: "Confirmed Sanctioned list" in row: "1" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" in row: "1" from dropdown list with name: "CATEGORY"
    And I select value: "Not sanctioned list" in row: "2" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Not the same entity" in row: "2" from dropdown list with name: "CATEGORY"
    And I enter value: "Test1234" in row: "1" to field with name: "COMMENT"
    And I enter value: "Test1234" in row: "2" to field with name: "COMMENT"
    And I click button with label: "Exclude"
    And I see warning containing message: "WRN5597"
    And I select value: "Confirmed Sanctioned list" in row: "1" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" in row: "1" from dropdown list with name: "CATEGORY"
    And I select value: "Confirmed Sanctioned list" in row: "2" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" in row: "2" from dropdown list with name: "CATEGORY"
    And I enter value: "Test1234" in row: "1" to field with name: "COMMENT"
    And I enter value: "Test1234" in row: "2" to field with name: "COMMENT"
    And I click button with label: "Exclude"
    And I see value: "Test1234" in field: "cell_DNB_WLM_ExcludeList_comment_RealTime_1" in row: "1" in section name: "Sanction Matches (8)"
    And I see value: "Test1234" in field: "cell_DNB_WLM_ExcludeList_comment_RealTime_1" in row: "2" in section name: "Sanction Matches (8)"
    And I see value: "Test1234" in field: "cell_DNB_WLM_ExcludeList_comment_RealTime_1" in row: "3" in section name: "Sanction Matches (8)"
    And I see value: "Test1234" in field: "cell_DNB_WLM_ExcludeList_comment_RealTime_1" in row: "4" in section name: "Sanction Matches (8)"
    And I do not see any value in row: "5" in field with header: "Comment" in section name: "Sanction Matches (8)"
    And I do not see any value in row: "6" in field with header: "Comment" in section name: "Sanction Matches (8)"
    And I do not see any value in row: "7" in field with header: "Comment" in section name: "Sanction Matches (8)"
    And I do not see any value in row: "8" in field with header: "Comment" in section name: "Sanction Matches (8)"
    And I select value: "Confirmed Sanctioned list" in row: "1" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" in row: "1" from dropdown list with name: "CATEGORY"
    And I select value: "Not sanctioned list" in row: "5" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Not the same entity" in row: "5" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I do not see warning containing message: "WRN5597"
    And I run test for following jira stories: "DNBPLATMIG-2781"
    And I click WLM Key Action button with label: "Match"
    And I see checkbox with name: "SANCTIONED_FLAG" is selected
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2010
  @DNBPLATMIG-1202
  Scenario: Change Pep risk for Contact person Related customer Screen test (PEP Exclusion list)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "Hanna GRONKIEWICZ WALTZ" to text field: "SUBJECT_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_ID"
    And I click button with label: "Search"
    And I enter value: "WC_PEP" to filter field: "Detection Check"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    When I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "PEP Matches"
    And I run test for following jira stories: "DNBPLATMIG-1699,DNBPLATMIG-1718"
    And I see any value in field: "cell_DNB_WLM_UID_1_1" in row: "1" in section: "DNB_PEPListMatches"
    And I clear step specific jiras
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I click element with label: "PEP Risk Relationship Evaluation"
    And I see following values in dropdown field
      | VALUE     | DROPDOWN FIELD NAME |
      | HIGH_RISK | ROLE_PEP_TYPE       |
      | LOW_RISK  | ROLE_PEP_TYPE       |
      | NON_PEP    | ROLE_PEP_TYPE       |
      | UNKNOWN   | ROLE_PEP_TYPE       |
    And I select value: "HIGH RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Update"
    And I click WLM Key Action button with label: "Match"
    And I see checkbox with name: "PEP_FLAG" is selected
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-2166"
    And I see alert status: "Confirmed"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page
