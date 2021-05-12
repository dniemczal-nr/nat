@ignore
@REVIEW_ME

@common
@P2
@WLMBatch_Exclusions
Feature: [WLM_BATCH][P2] WLM Batch - Exclusions

  Background:
    Given I open environment

  @DNBPLATMIG-1208
  Scenario: WLM Batch - Exclusions
    When I log into application by login: "wlm_batch_exclusions" and password: "Password1"
    And I go to Customer with id: "83010500000"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "Matches (2) for Alert"
    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime" in row: "1" in section id: "DNB_ListMatches"
    And I click popup with hint: "PEP Exclusion List", in row: "1" in field "cell_DNB_WLM_ExcludeList_update_RealTime" in section id: "DNB_ListMatches"
    And I select value: "Not PEP Exclusion List" from dropdown list with name: "EXCLUSION_LIST_ID" in popup section
    And I select value: "Same person" from dropdown list with name: "CATEGORY" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click button with label: "Exclude" in popup section
    And I see value: "Yes" in field: "cell_DNB_WLM_Excluded_RealTime" in row: "1" in section id: "DNB_ListMatches"
#  Automatically prefilled information when excluding Sanction and PEP matches
    When I run test for following jira stories: "DNBPLATMIG-1253"
    And I see following values in table in section with following id
      | VALUE                  | FIELD NAME                                | ROW NUMBER | SECTION ID      |
      | Yes                    | cell_DNB_WLM_Excluded_RealTime            | 1          | DNB_ListMatches |
      | Not PEP Exclusion List | cell_DNB_WLM_ExcludeList_update_RealTime  | 1          | DNB_ListMatches |
      | Same person            | cell_DNB_WLM_ExclCategory                 | 1          | DNB_ListMatches |
      | Test                   | cell_DNB_WLM_ExcludeList_comment_RealTime | 1          | DNB_ListMatches |
#  DNBPLATMIG-1258 Exclude multiple hits in the exclusion list in the same go
    When I run test for following jira stories: "DNBPLATMIG-1258"
    And I go to Customer with id: "AT_2_BATCH_000004"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "Matches (2) for Alert"
    And I click on select check box in row: "1" in section id: "DNB_ListMatches"
    And I click button with label: "Exclude"
    And I select value: "PEP Exclusion List" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Low risk" from dropdown list with name: "CATEGORY"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-1253"
    And I see following values in table in section with following id
      | VALUE              | FIELD NAME                                | ROW NUMBER | SECTION ID      |
      | Yes                | cell_DNB_WLM_Excluded_RealTime            | 1          | DNB_ListMatches |
      | PEP Exclusion List | cell_DNB_WLM_ExcludeList_update_RealTime  | 1          | DNB_ListMatches |
      | Low risk           | cell_DNB_WLM_ExclCategory                 | 1          | DNB_ListMatches |
      | Test               | cell_DNB_WLM_ExcludeList_comment_RealTime | 1          | DNB_ListMatches |
    And I logout from application

