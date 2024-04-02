@all
@screen
@P1
@ConditionsForGeneratingAlertsScreen
Feature: [CDD][P1][DNBPLATMIG-1186] Screen CDD ODD - Test Cases for Conditions for Generating Alerts screen

  Background:
    Given I open environment

  @DNBPLATMIG-1186
  Scenario: Check if all needed sections are visible in “Conditions for Generating Alerts” screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD" to call screen
    And I store value in field: "cell_RMM_RiskModelID" in row: "1" in section name: "Risk Model List"
    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
    Then I see section with name: "Risk Model"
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
    And I see column: "Comments" in section: "Matching Rules"
    And I see column: "Risk Model Id" in section: "Matching Rules"
    And I see any element with id: "DNB_CDD_MatchingConditionsDNB_UpdateRiskModel_Button0_spanicon"
    And I see any element with id: "DNB_CDD_MatchingConditionsDNB_CDD_DeleteAlertRules_AuditLog2_spanicon"
    And I see any element with id: "DNB_CDD_MatchingConditionsDNB_CDD_AlertSearchExportToExcel_71_spanicon"
    And I logout from application