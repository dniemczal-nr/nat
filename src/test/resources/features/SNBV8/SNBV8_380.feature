@SNBV8
@Sprint1
@SNBV8_380

Feature: WLM S&P Screen Changes

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I wait here for: "5" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"

  @priority=1
  Scenario: Changing field text name: section 4.3 Listing All Alerts
    And I click element by id: "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0"
    And I click element by id: "EIM_buttonSection_14_context_alertWLM_ContextSwitch_Alert_WLMEIM_Toolbar_Item_ContextSwitch_Alert100_spanicon"
    And I click element by id: "WLM_AlertsSearch_LinkedTo_Static"
    And I click button with label: "Search"
    Then I see value: "Subject CIF" in text field: "Subject CIF"
    And I do not see field: "Subject ID"
    And I see value: "Subject CIF" in field: "DataTables_sort_wrapper"
    And I see value: "Customer CIF" in field: "DataTables_sort_wrapper"
    And I do not see field: "Customer ID"

  @priority=2
  Scenario: Changing field text name: section 4.3 Listing All Alerts
    And I click element by id: "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0"
    And I click element by id: "EIM_buttonSection_14_context_alertWLM_ContextSwitch_Alert_WLMEIM_Toolbar_Item_ContextSwitch_Alert100_spanicon"
    And I click button with label: "Search"
    And I click element by id: "popup_WLM_AlertsSearchResultsrow0__EIM_AlertMoreDetails__EIM_AlertListOtherDetails"
    Then I see value: "Main Customer CIF" in text field: "Main Customer CIF"

  @priority=3
  Scenario: Changing field text name: section 4.3 Listing All Alerts
    And I click element by id: "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0"
    And I click element by id: "EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_Item_ContextSwitch_Alert1"
    And I click element by id: "EIM_SearchLinkedTo"
    Then I see value: "Main Customer CIF" in text field: "Main Customer CIF"
    And I do not see field: "Main Customer Id"