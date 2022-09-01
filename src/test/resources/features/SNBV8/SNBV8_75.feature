@SNBV8
@Sprint1

Feature: SNBV8-75 - WLM S&P Screen Changes

  @SNBV8_75
  Scenario: Hide Mass WLM S&P Alert Workflow Actions
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I select first checkbox on Alert Details Page
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20_spanicon"
    And I click element by id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"
    Then I see value: "Assign" in dropdown list with name: "ACTION_CODE"




