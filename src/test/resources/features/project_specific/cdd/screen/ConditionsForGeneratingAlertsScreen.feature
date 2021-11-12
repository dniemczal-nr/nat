@all
@cdd
@P1
@ConditionsForGeneratingAlertsScreen
Feature: [CDD][P1] Test Cases for Conditions for Generating Alerts screen

  Background:
    Given I open environment

  @DNBPLATMIG-1186
  Scenario: Check if all needed sections are visible in “Conditions for Generating Alerts” screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD" to call screen
    And I store value in field: "cell_RMM_RiskModelID" in row: "1" in section name: "Risk Model List"
    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
    And I see section with name: "Risk Model"
    And I see section with name: "Search for Rules"
    And I see section with name: "Matching Rules"
    And I see value: "You use Current Risk Model." in text field: "RISK_MODEL"
    And I see any element with id: "DNB_CDD_SearchForConditions__RISK_MODEL_ID"
    And I see any element with id: "DNB_CDD_SearchForConditions__FROM_LEVEL"
    And I see any element with id: "DNB_CDD_SearchForConditions__TO_LEVEL"
    And I see any element with id: "DNB_CDD_SearchForConditions__GENERATE_ALERT"
    And I see any element with id: "DNB_CDD_SearchForConditions__CHANGE_TYPE"
    And I see any element with id: "DNB_CDD_SearchForConditions__GENERATE_ALERT_FINAL_RULE"
    And I see any element with id: "DNB_CDD_SearchForConditions__ORGUNIT_ID"
    # Matching Rules
    And I see column: "Org Unit" in section: "Matching Rules"
    And I see column: "From Level" in section: "Matching Rules"
    And I see column: "To Level" in section: "Matching Rules"
    And I see column: "Change Type" in section: "Matching Rules"
    And I see column: "Risk Level Transition" in section: "Matching Rules"
    And I see column: "Generate Alert Final Rule" in section: "Matching Rules"
    And I see column: "Suppress Alert" in section: "Matching Rules"
    And I see column: "Comments" in section: "Matching Rules"
    And I see column: "Risk Model Id" in section: "Matching Rules"
    And I see any element with id: "DNB_CDD_MatchingConditionsDNB_UpdateRiskModel_Button0_spanicon"
    And I see any element with id: "DNB_CDD_MatchingConditionsDNB_CDD_DeleteAlertRules_AuditLog2_spanicon"
    And I see any element with id: "DNB_CDD_MatchingConditionsDNB_CDD_AlertSearchExportToExcel_71_spanicon"
    And I logout from application
    Then I am on login page
#
#  @DNBPLATMIG-1186
#  Scenario: Check if “Risk Model” section works properly
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD" to call screen
#    And I click on icon button in row: "1" in field "cell_RMM_RiskModelCopy" in section name: "Risk Model List"
#    And I click button with label: "Copy"
#    And I click on icon button in row: "1" in field "cell_RMM_RiskModelProduction" in section name: "Risk Model List"
#    And I enter value: "test" to text field: "DESCRIPTION"
#    And I click button with label: "Move to Production"
#    And I store value in field: "cell_RMM_RiskModelID" in row: "1" in section name: "Risk Model List"
#    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
#    And I click button with label: "Update Risk Model"
#    And I see part of value: "[cell_RMM_RiskModelID]" in dropdown list with name: "RISK_MODEL_ID"
#    And I see part of value: " - Current in production" in dropdown list with name: "RISK_MODEL_ID"
#    # Make sure you can export to csv
#    And I click icon button with hint: "Export to csv"
#    # Test for “Risk Level Transition” field
#    And I select value: "No" from dropdown list with name: "GENERATE_ALERT"
#    And I click button with label: "Submit"
#    When I enter value: "Yes" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_RiskLevelTransition_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT"
#    And I click button with label: "Submit"
#    When I enter value: "No" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_RiskLevelTransition_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    # clear data
#    And I click button with label: "Clear"
#    When I enter value: "" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_RiskLevelTransition_filterCell_0"
#    # Test for “Risk Level Transition” field
#    And I select part of value: "[cell_RMM_RiskModelID]" from dropdown list with name: "RISK_MODEL_ID"
#    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    And I see no rows in section name: "Matching Rules"
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    When I enter value: "No" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_GenerateAlertFinalRule_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    # clear data
#    And I click button with label: "Clear"
#    When I enter value: "" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_GenerateAlertFinalRule_filterCell_0"
#    # Test for “Change Type” field
#    And I select part of value: "[cell_RMM_RiskModelID]" from dropdown list with name: "RISK_MODEL_ID"
#    And I select value: "Customer data" from dropdown list with name: "CHANGE_TYPE"
#    And I click button with label: "Submit"
#    When I enter value: "Score card data" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ChangeType_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    And I select value: "Score card data" from dropdown list with name: "CHANGE_TYPE"
#    And I click button with label: "Submit"
#    When I enter value: "Customer data" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ChangeType_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#     # clear data
#    And I click button with label: "Clear"
#    When I enter value: "" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ChangeType_filterCell_0"
#    # Test for “From Level” field
#    And I select part of value: "[cell_RMM_RiskModelID]" from dropdown list with name: "RISK_MODEL_ID"
#        #High
#    And I select value: "High" from dropdown list with name: "FROM_LEVEL"
#    And I click button with label: "Submit"
#    When I enter value: "Increased" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Standard" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Low" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#        #Increased
#    And I select value: "Increased" from dropdown list with name: "FROM_LEVEL"
#    And I click button with label: "Submit"
#    When I enter value: "High" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Standard" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Low" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#        #Standard
#    And I select value: "Standard" from dropdown list with name: "FROM_LEVEL"
#    And I click button with label: "Submit"
#    When I enter value: "Increased" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "High" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Low" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#        #Low
#    And I select value: "Low" from dropdown list with name: "FROM_LEVEL"
#    And I click button with label: "Submit"
#    When I enter value: "Increased" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Standard" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "High" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#     # clear data
#    And I click button with label: "Clear"
#    When I enter value: "" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_FromLevel_filterCell_0"
#    # Test for “To Level” field
#    And I select part of value: "[cell_RMM_RiskModelID]" from dropdown list with name: "RISK_MODEL_ID"
#        #High
#    And I select value: "High" from dropdown list with name: "TO_LEVEL"
#    And I click button with label: "Submit"
#    When I enter value: "Increased" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Standard" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Low" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#        #Increased
#    And I select value: "Increased" from dropdown list with name: "TO_LEVEL"
#    And I click button with label: "Submit"
#    When I enter value: "High" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Standard" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Low" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#        #Standard
#    And I select value: "Standard" from dropdown list with name: "TO_LEVEL"
#    And I click button with label: "Submit"
#    When I enter value: "Increased" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "High" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Low" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#        #Low
#    And I select value: "Low" from dropdown list with name: "TO_LEVEL"
#    And I click button with label: "Submit"
#    When I enter value: "Increased" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Standard" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "High" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#    # clear data
#    And I click button with label: "Clear"
#    When I enter value: "" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_ToLevel_filterCell_0"
#     # “Generate Alert Final Rule”, “Risk Level Transition” and “Suppress Alert” in Matching Alert Rules works properly
#    And I select part of value: "[cell_RMM_RiskModelID]" from dropdown list with name: "RISK_MODEL_ID"
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    When I enter value: "Yes" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_GenerateAlertFinalRule_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Yes" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_RiskLevelTransition_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "No" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_SuppressAlertRules_DeleteAlert_filterCell_0"
#    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    When I enter value: "No" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_GenerateAlertFinalRule_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "No" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_RiskLevelTransition_filterCell_0"
#    And I see no rows in section name: "Matching Rules"
#    When I enter value: "Yes" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_SuppressAlertRules_DeleteAlert_filterCell_0"
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-1186
#  Scenario: Check if “Risk Model Id” column includes two different values (one for the previous risk model and the second for current risk model).
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD" to call screen
#    And I click on icon button in row: "1" in field "cell_RMM_RiskModelCopy" in section name: "Risk Model List"
#    And I click button with label: "Copy"
#    And I click on icon button in row: "1" in field "cell_RMM_RiskModelProduction" in section name: "Risk Model List"
#    And I enter value: "test" to text field: "DESCRIPTION"
#    And I click button with label: "Move to Production"
#    And I store value in field: "cell_RMM_RiskModelID" in row: "1" in section name: "Risk Model List"
#    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
#    And I click button with label: "Update Risk Model"
#    And I select part of value: "[cell_RMM_RiskModelID]" from dropdown list with name: "RISK_MODEL_ID"
#    And I click button with label: "Submit"
#    And I click button with label: "Clear"
#    And I select value: "" from dropdown list with name: "RISK_MODEL_ID"
#    And I select value: "High" from dropdown list with name: "FROM_LEVEL"
#    And I select value: "High" from dropdown list with name: "TO_LEVEL"
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT"
#    And I select value: "Customer data" from dropdown list with name: "CHANGE_TYPE"
#    And I select values: "SHA - Shared" from multi-choice list with name: "ORGUNIT_ID"
#    And I click button with label: "Submit"
#    And I see at least: "2" rows in section name: "Matching Rules"
#    And I see value: "SHA" in field: "ORGUNIT_CODE" in row: "1" in section name: "Matching Rules"
#    And I see value: "SHA" in field: "ORGUNIT_CODE" in row: "2" in section name: "Matching Rules"
#    And I see value: "High" in field: "FROM_LEVEL" in row: "1" in section name: "Matching Rules"
#    And I see value: "High" in field: "FROM_LEVEL" in row: "2" in section name: "Matching Rules"
#    And I see value: "High" in field: "TO_LEVEL" in row: "1" in section name: "Matching Rules"
#    And I see value: "High" in field: "TO_LEVEL" in row: "2" in section name: "Matching Rules"
#    And I see value: "Customer data" in field: "CHANGE_TYPE" in row: "1" in section name: "Matching Rules"
#    And I see value: "Customer data" in field: "CHANGE_TYPE" in row: "2" in section name: "Matching Rules"
#    And I see value: "Yes" in field: "GENERATE_ALERT" in row: "1" in section name: "Matching Rules"
#    And I see value: "Yes" in field: "GENERATE_ALERT" in row: "2" in section name: "Matching Rules"
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-1186
#  Scenario: Check if properly data is displayed after action in “Generate Final Rule Popup” section
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
##    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    And I click popup with hint: "Generate Alert Final Rule", in row: "1" in field "GENERATE_ALERT_FINAL_RULE" in section name: "Matching Rules"
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
#    And I enter value: "Test_1" to text field: "COMMENTS" in popup section
#    And I click button with label: "Save" in popup section
#    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    When I enter value: "Test_1" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_Comments_filterCell_0"
#    And I see value: "No" in field: "GENERATE_ALERT_FINAL_RULE" in row: "1" in section name: "Matching Rules"
#    And I see value: "Yes" in field: "SUPPRESS_ALERT" in row: "1" in section name: "Matching Rules"
#    And I see value: "Test_1" in field: "COMMENTS" in row: "1" in section name: "Matching Rules"
#    When I enter value: "" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_Comments_filterCell_0"
#    And I click button with label: "Submit"
#    And I click popup with hint: "Generate Alert Final Rule", in row: "1" in field "GENERATE_ALERT_FINAL_RULE" in section name: "Matching Rules"
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
#    And I enter value: "Test_2" to text field: "COMMENTS" in popup section
#    And I click button with label: "Save" in popup section
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    When I enter value: "Test_2" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_Comments_filterCell_0"
#    And I see value: "Yes" in field: "GENERATE_ALERT_FINAL_RULE" in row: "1" in section name: "Matching Rules"
#    And I see value: "No" in field: "SUPPRESS_ALERT" in row: "1" in section name: "Matching Rules"
#    And I see value: "Test_2" in field: "COMMENTS" in row: "1" in section name: "Matching Rules"
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-1186
#  Scenario: Check if the User gets the warning message during saving new changes for “Generate Alert Final Rule” for the previous Risk Model.
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
#    And I select value: "1000 - Previously in production" from dropdown list with name: "RISK_MODEL_ID"
#    And I click button with label: "Submit"
#    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
#    And I click button with label: "Submit"
#    And I click popup with hint: "Generate Alert Final Rule", in row: "1" in field "GENERATE_ALERT_FINAL_RULE" in section name: "Matching Rules"
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
#    And I enter value: "Test_3" to text field: "COMMENTS" in popup section
#    And I click button with label: "Save" in popup section
#    And I see warning containing message: "WRN5594 – You cannot update Generate Alert Final Rule flag for historical Risk Model"
#    And I logout from application
#    Then I am on login page
