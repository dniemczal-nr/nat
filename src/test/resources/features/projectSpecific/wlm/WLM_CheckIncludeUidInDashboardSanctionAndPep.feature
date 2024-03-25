@all
@wlm
@P2
@WLM_CheckIncludeUidInDashboard

Feature: [WLM][P2][DNBPLATMIG-2136] Check Include UID in dashboard - sanction and PEP

  Background:
    Given I open environment

  @DNBPLATMIG-2136
  Scenario Outline: [AC S1] Validation of alerts dashboard for <custName>
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    And I click button with label: "Clear"
    And I enter value: "23/06/2040" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I select value: "<custName>" from tokenized list with name: "DNB_WLM_TFMatchData_for_PEP_San_tokenised_dropdown_EIM_AlertsDashboardSearch_1_select_tokenised_chosen"
    And I click button with label: "Search"
    Then I see any element with id: "EIM__AlertsDashboard_1_crossFilterDiv"
    And I logout from application

    Examples:
      | custName        |
      | BIN LADEN OSAMA |