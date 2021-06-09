@ignore
@REVIEW_ME

@common
@P2
@WLMBatch_Exclusions
Feature: [WLM_BATCH][P2] WLM Batch - Exclusions

  Background:
    Given I open environment

#  @DNBPLATMIG-1208
#  Scenario: WLM Batch - Exclusions
#    When I log into application by login: "wlm_batch_exclusions" and password: "Password1"
#    And I go to Customer with id: "83010500000"
#    And I click on tab with label: "Alerts"
#    And I click on tab with label: "Open WLM Alerts"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click on tab with part of label: "Matches (2) for Alert"
#    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime" in row: "1" in section id: "DNB_ListMatches"
#    And I click popup with hint: "PEP Exclusion List", in row: "1" in field "cell_DNB_WLM_ExcludeList_update_RealTime" in section id: "DNB_ListMatches"
#    And I select value: "Not PEP Exclusion List" from dropdown list with name: "EXCLUSION_LIST_ID" in popup section
#    And I select value: "Same person" from dropdown list with name: "CATEGORY" in popup section
#    And I enter value: "Test" to text field: "COMMENT" in popup section
#    And I click button with label: "Exclude" in popup section
#    And I see value: "Yes" in field: "cell_DNB_WLM_Excluded_RealTime" in row: "1" in section id: "DNB_ListMatches"
##  Automatically prefilled information when excluding Sanction and PEP matches
#    When I run test for following jira stories: "DNBPLATMIG-1253"
#    And I see following values in table in section with following id
#      | VALUE                  | FIELD NAME                                | ROW NUMBER | SECTION ID      |
#      | Yes                    | cell_DNB_WLM_Excluded_RealTime            | 1          | DNB_ListMatches |
#      | Not PEP Exclusion List | cell_DNB_WLM_ExcludeList_update_RealTime  | 1          | DNB_ListMatches |
#      | Same person            | cell_DNB_WLM_ExclCategory                 | 1          | DNB_ListMatches |
#      | Test                   | cell_DNB_WLM_ExcludeList_comment_RealTime | 1          | DNB_ListMatches |
##  DNBPLATMIG-1258 Exclude multiple hits in the exclusion list in the same go
#    When I run test for following jira stories: "DNBPLATMIG-1258"
#    And I go to Customer with id: "AT_2_BATCH_000004"
#    And I click on tab with label: "Alerts"
#    And I click on tab with label: "Open WLM Alerts"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click on tab with part of label: "Matches (2) for Alert"
#    And I click on select check box in row: "1" in section id: "DNB_ListMatches"
#    And I click button with label: "Exclude"
#    And I select value: "PEP Exclusion List" from dropdown list with name: "EXCLUSION_LIST_ID"
#    And I select value: "Low risk" from dropdown list with name: "CATEGORY"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    When I run test for following jira stories: "DNBPLATMIG-1253"
#    And I see following values in table in section with following id
#      | VALUE              | FIELD NAME                                | ROW NUMBER | SECTION ID      |
#      | Yes                | cell_DNB_WLM_Excluded_RealTime            | 1          | DNB_ListMatches |
#      | PEP Exclusion List | cell_DNB_WLM_ExcludeList_update_RealTime  | 1          | DNB_ListMatches |
#      | Low risk           | cell_DNB_WLM_ExclCategory                 | 1          | DNB_ListMatches |
#      | Test               | cell_DNB_WLM_ExcludeList_comment_RealTime | 1          | DNB_ListMatches |
#    And I logout from application

  @DNBPLATMIG-1208,DNBPLATMIG-1258,DNBPLATMIG-1652
  Scenario: WLM Batch - Exclusions
    When I log into application by login: "wlm_batch_exclusions" and password: "Password1"
    And I go to Customer with id: "83010500000"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I see tab with label: "Sanction Matches"
    And I see tab with label: "PEP Matches"
    And I see tab with label: "Matches"
    And I click on tab with part of label: "Sanction Matches"
    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1" in row: "1" in section name: "Sanction Matches"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I see warning containing message: "The New Alert is not assigned to any user. Please, Assign the alert before Excluding."
    And I click WLM Key Action button with label: "Assign To Me"
    When I run test for following jira stories: "DNBPLATMIG-1253"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 1" to text field: "COMMENT"
    And I click button with label: "Exclude"
#  Automatically prefilled information when excluding Sanction and PEP matches
    And I see following values in table in section with following name
      | VALUE     | FIELD NAME                       | ROW NUMBER | SECTION NAME     |
      | Yes       | cell_DNB_WLM_Excluded_RealTime_1 | 1          | Sanction Matches |
      | Exclude 1 | COMMENT                          | 1          | Sanction Matches |
    And I see following values in table in section with following name
      | VALUE     | FIELD NAME                       | ROW NUMBER | SECTION NAME     |
      | Yes       | cell_DNB_WLM_Excluded_RealTime_1 | 2          | Sanction Matches |
      | Exclude 1 | COMMENT                          | 2          | Sanction Matches |
    And I click on tab with part of label: "PEP Matches"
    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1_1" in row: "1" in section name: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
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
    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
    And I click popup with hint: "PEP Risk", in row: "1" in field "cell_DNB_WLM_PEPRiskRelEv_RelatedPEPRisk" in section name: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH_RISK" from dropdown list with name: "PEP_TYPE" in popup section
    And I click button with label: "Update" in popup section
    And I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I see alert status: "Confirmed"
    And I logout from application

  @DNBPLATMIG-2010,DNBPLATMIG-1202
  Scenario: Change Pep risk for Contact person Related customer Screen test
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    When I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I do not see icon button with hint: "PEP Risk"
    And I click on tab with part of label: "Sanction Matches"
    And I select value: "Confirmed Sanctioned List" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I do not see icon button with hint: "PEP Risk"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP List" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I click icon button with hint: "PEP Risk"
    And I select value: "HIGH RISK" from dropdown list with name: "PEP_TYPE" in popup section
    And I click button with label: "Update" in popup section
    And I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I see alert status: "Confirmed"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page
