#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3264" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3264
@wlm_regression
@full_regression
  @tz_testing

Feature: [VMNRUPGRX-3264] - Export VM's custom WLM Matching Algorithms

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if VM's custom WLM Matching Algorithms export is available for specified user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                     | value      |
      | Alert ID                  | W%         |
      | Created Between/From      | 01/01/2015 |
    And I select the checkbox for a row with status "New" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I select the checkbox for a row with status "Disproved" in table id "WLM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Key Actions"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20"
    And I select value: "Ringfence" from dropdown list with id: "WLM_MassActionWorkflowBatch_Popup__ACTION_CODE"


    Examples:
      | user                |
      | test_lpe_risksysmgr |