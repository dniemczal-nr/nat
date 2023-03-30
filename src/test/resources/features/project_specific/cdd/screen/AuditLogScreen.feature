@ignore
@cdd
@P1
@AuditLogScreen
Feature: [CDD][P1] Test Cases for Audit Log screen

  Background:
    Given I open environment

  @DNBPLATMIG-1189
  Scenario: Check if all needed sections are visible in “Audit Log” screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
    And I click element by id: "DNB_CDD_MatchingConditionsDNB_CDD_DeleteAlertRules_AuditLog2_spanicon"
    And I see section with name: "Search Audit Log"
    And I see section with name: "Audit Log"
    And I see any element with id: "DNB_CDD_Search_DeleteAlertRules_AuditLog__DNB_CDD_DeleteAlertRules_AuditLog_PerformedBy"
    And I see any element with id: "DNB_CDD_Search_DeleteAlertRules_AuditLog__ACTION"
    And I see any element with id: "DNB_CDD_Search_DeleteAlertRules_AuditLog__DNB_CDD_DeleteAlertRules_AuditLog_PerformedBetween__FROM"
    And I see any element with id: "DNB_CDD_Search_DeleteAlertRules_AuditLog__DNB_CDD_DeleteAlertRules_AuditLog_PerformedBetween__TO"
    And I enter value: "23/06/2040" to text field: "ACTION_DATE_TO"
    And I click button with label: "Submit"
    And I see any element with id: "DNB_CDD_Result_DeleteAlertRules_AuditLog_sort0"
    And I see any element with id: "DNB_CDD_Result_DeleteAlertRules_AuditLog_sort1"
    And I see column: "Action Date" in section: "Audit Log"
    And I see column: "Action" in section: "Audit Log"
    And I see column: "Comment" in section: "Audit Log"
    And I see column: "Performed By" in section: "Audit Log"
  # Make sure you can export to csv
    And I click icon button with hint: "Export to csv"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-1186
#  Scenario: Check “Audit Log” screen
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    And I see any value in field: "RISK_MODEL_ID" in row: "1" in section: "Matching Rules"
#    And I click popup with hint: "Generate Alert Final Rule", in row: "1" in field "GENERATE_ALERT_FINAL_RULE" in section name: "Matching Rules"
#    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
#    And I enter value: "Test_1" to text field: "COMMENTS" in popup section
#    And I click button with label: "Save" in popup section
#    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    When I enter value: "Test_1" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_Comments_filterCell_0"
#    And I see value: "No" in field: "GENERATE_ALERT_FINAL_RULE" in row: "1" in section name: "Matching Rules"
#    And I see value: "Yes" in field: "SUPPRESS_ALERT" in row: "1" in section name: "Matching Rules"
#    And I see value: "Test_1" in field: "COMMENTS" in row: "1" in section name: "Matching Rules"
#    And I click element by id: "DNB_CDD_MatchingConditionsDNB_CDD_DeleteAlertRules_AuditLog2_spanicon"
#    And I select value: "Update Rule" from dropdown list with name: "ACTION"
#    And I click button with label: "Submit"
#    And I see value: "Update Rule" in field: "cell_DNB_CDD_AuditLog_TypeAction" in row: "1" in section name: "Audit Log"
#    And I see part of value: "Generate Alert Rule changed into: No. User Comment: Test_1." in field: "cell_DNB_CDD_AuditLog_Comment" in row: "1" in section: "Audit Log"
#    And I see value: "admin lastname" in field: "cell_DNB_CDD_AuditLog_PerformedBy" in row: "1" in section: "Audit Log"
#    And I click icon button with hint: "Back"
#    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
#    And I click button with label: "Submit"
#    And I click popup with hint: "Generate Alert Final Rule", in row: "1" in field "GENERATE_ALERT_FINAL_RULE" in section name: "Matching Rules"
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
#    And I enter value: "Test_2" to text field: "COMMENTS" in popup section
#    And I click button with label: "Save" in popup section
#    And I see value: "No" in field: "GENERATE_ALERT_FINAL_RULE" in row: "1" in section name: "Matching Rules"
#    And I see value: "No" in field: "SUPPRESS_ALERT" in row: "1" in section name: "Matching Rules"
#    And I see value: "Test_2" in field: "COMMENTS" in row: "1" in section name: "Matching Rules"
#    And I click element by id: "DNB_CDD_MatchingConditionsDNB_CDD_DeleteAlertRules_AuditLog2_spanicon"
#    And I select value: "Update Rule" from dropdown list with name: "ACTION"
#    And I click button with label: "Submit"
#    And I see value: "Update Rule" in field: "cell_DNB_CDD_AuditLog_TypeAction" in row: "1" in section name: "Audit Log"
#    And I see part of value: "Generate Alert Rule changed into: Yes. User Comment: Test_2." in field: "cell_DNB_CDD_AuditLog_Comment" in row: "1" in section: "Audit Log"
#    And I see value: "admin lastname" in field: "cell_DNB_CDD_AuditLog_PerformedBy" in row: "1" in section: "Audit Log"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-2724
  Scenario: Check comments in Customer Audit Log
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click button with label: "Rescore"
    And I enter value: "Risk Score Test" to text field: "COMMENTS"
    And I click element by id: "CDD_RescoreCustomerPopUpCDD_RescoreFromPopUp10_spanicon"
    And I click button with label: "Risk Score Analysis"
    And I click on tab with label: "Audit Log"
    And I select value: "Rescore Customer" from dropdown list: "ACTION_ID"
    And I click button with label: "Search"
    And I see value: "Risk Score Test" in field: "cell_EIM_CustHistoryAuditLogMatchingList_listAction" in row: "1" in section: "Audit Log"
    And I logout from application

