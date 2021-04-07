#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@wlm_batch
@P1
@WLMBatch_SingleAlert
Feature: [WLM_BATCH][P1] WLM Batch Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1202
  Scenario: Check actions Request info->Disprove->Reopen->Disprove
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_1_BATCH_000003' AND SOURCE_SYSTEM='WLM BATCH'"
    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Request Info"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.AWAITING_INFORMATION.ACTIONS"
    And I click WLM Key Action button with label: "Disprove"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Disprove"
    And I click button with label: "Save"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-1202
  Scenario: Check actions Disproved->Reopen->Match
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_1_BATCH_000004' AND SOURCE_SYSTEM='WLM BATCH'"
    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Disprove"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"
    And I select menu option: "Logout" to call screen
    Then I am on login page

#  @DNBPLATMIG-1202
#  Scenario: Check actions Request info->Confirm
#    Then I am on login page
#    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_1_BATCH_000005' AND SOURCE_SYSTEM='WLM BATCH'"
#    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click WLM Key Action button with label: "Request Info"
#    And I click button with label: "Save"
#    And I click WLM Key Action button with label: "Confirm"
#    When I run test for following jira stories: "DNBPLATMIG-1631"
#    And I see following values in dropdown field
#      | VALUE     | DROPDOWN FIELD NAME |
#      | High Risk | PEP_TYPE            |
#      | Low Risk  | PEP_TYPE            |
#      | Unknown   | PEP_TYPE            |
#      | NonPEP    | PEP_TYPE            |
#    And I click on checkbox with name: "PEP_FLAG"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page

#  @DNBPLATMIG-1202
#  Scenario: Check actions Request Info->Info Received->Confirm
#    Then I am on login page
#    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_1_BATCH_000006' AND SOURCE_SYSTEM='WLM BATCH'"
#    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click WLM Key Action button with label: "Request Info"
#    And I click button with label: "Save"
#    And I click WLM Key Action button with label: "Info Received"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
#    And I click WLM Key Action button with label: "Confirm"
#    And I click button with label: "Save"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page

  @DNBPLATMIG-1202
  Scenario: Check actions Match->Confirmed
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    Then I go to Customer with id: "02096044844_TEST_01"
#    And I click on tab with label: "Alerts"
#    And I click on tab with label: "Open WLM Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "New" to filter field: "DNB_AML_HMPG_WLMBatchAlerts_interactiveListTable_DNB_AML_HMPG_WLM_Status_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER" in section name: "Alert Management"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    Then I clear step specific jiras
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Exclude"
    When I run test for following jira stories: "DNBPLATMIG-2273"
    And I click WLM Key Action button with label: "Match"
    And I see checkbox with name: "SANCTIONED_FLAG" is selected
    Then I clear step specific jiras
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Confirmed"
    When I run test for following jira stories: "DNBPLATMIG-1683"
    And I click button with label: "Reopen"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Link to New Case"
    And I click on checkbox with name: "PEP_FLAG"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    Then I enter value: "[ALERT_IDENTIFIER]" to filter field: "DNB_AML_HMPG_WLMBatchAlerts_interactiveListTable_DNB_AML_HMPG_CDD_AlertIdentifier_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I select menu option: "Logout" to call screen
    Then I am on login page

##    WLM_PEP
#  @DNBPLATMIG-1331
#  Scenario: Check actions Request info->Disprove->Under Investigation->Match
#    Then I am on login page
#    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "SOURCE_SYSTEM='WLM BATCH' AND WW_DOMAIN_CODE='WLM_PEP'"
#    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click WLM Key Action button with label: "Request info"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.AWAITING_INFORMATION_AFTER_ASSIGN_TO_ME.ACTIONS"
#    And I click WLM Key Action button with label: "Disprove"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
#    And I click WLM Key Action button with label: "Reopen"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION_AFTER_ASSIGN_TO.ACTIONS"
#    And I click on tab with label: "PEP Matches"
#    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
#    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Exclude"
#    And I click WLM Key Action button with label: "Match"
#    And I click on checkbox with name: "PEP_FLAG"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
#
#  @DNBPLATMIG-1331
#  Scenario: Check actions Request info->Confirm
#    Then I am on login page
#    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "SOURCE_SYSTEM='WLM BATCH' AND WW_DOMAIN_CODE='WLM_PEP'"
#    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click WLM Key Action button with label: "Request Info"
#    And I click button with label: "Save"
#    And I click WLM Key Action button with label: "Confirm"
#    When I run test for following jira stories: "DNBPLATMIG-1631"
#    And I see following values in dropdown field
#      | VALUE     | DROPDOWN FIELD NAME |
#      | High Risk | PEP_TYPE            |
#      | Low Risk  | PEP_TYPE            |
#      | Unknown   | PEP_TYPE            |
#      | NonPEP    | PEP_TYPE            |
#    And I click on checkbox with name: "PEP_FLAG"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
##    WLM_EMP
#  @DNBPLATMIG-1331
#  Scenario: Check actions Request info->Disprove->Under Investigation->Match
#    Then I am on login page
#    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "SOURCE_SYSTEM='WLM BATCH' AND WW_DOMAIN_CODE='WLM_EMP'"
#    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click WLM Key Action button with label: "Request info"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.AWAITING_INFORMATION_AFTER_ASSIGN_TO_ME.ACTIONS"
#    And I click WLM Key Action button with label: "Disprove"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
#    And I click WLM Key Action button with label: "Reopen"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION_AFTER_ASSIGN_TO.ACTIONS"
#    And I click on tab with label: "PEP Matches"
#    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
#    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Exclude"
#    And I click WLM Key Action button with label: "Match"
#    And I click on checkbox with name: "PEP_FLAG"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
#  @DNBPLATMIG-1331
#  Scenario: Check actions Request info->Confirm
#    Then I am on login page
#    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "SOURCE_SYSTEM='WLM BATCH' AND WW_DOMAIN_CODE='WLM_EMP'"
#    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click WLM Key Action button with label: "Request Info"
#    And I click button with label: "Save"
#    And I click WLM Key Action button with label: "Confirm"
#    When I run test for following jira stories: "DNBPLATMIG-1631"
#    And I see following values in dropdown field
#      | VALUE     | DROPDOWN FIELD NAME |
#      | High Risk | PEP_TYPE            |
#      | Low Risk  | PEP_TYPE            |
#      | Unknown   | PEP_TYPE            |
#      | NonPEP    | PEP_TYPE            |
#    And I click on checkbox with name: "PEP_FLAG"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
  @DNBPLATMIG-1916
  Scenario: Check DisApproved Key action on Self-Declared-PEP match
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter value: "24/02/2021" to text field: "CREATION_TIMESTAMP_FROM"
    And I click button with label: "Search"
    And I enter value: "%self%" to filter field: "WLM_AlertsSearchResults_interactiveListTable_WLM_AlertShortDescription_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Disprove"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I select menu option: "Logout" to call screen
    Then I am on login page

