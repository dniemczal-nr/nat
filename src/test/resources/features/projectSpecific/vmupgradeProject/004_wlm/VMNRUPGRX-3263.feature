#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3263" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3263
@wlm_regression
@full_regression
@wlm_regression_set_02

Feature: [VMNRUPGRX-3263] - VM Custom Standard Lists Export

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if WLM filtering configuration export is available for specified user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click link with title: "List Name: HM Treasury Confidential Designations list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_export7" in section name: "List Data"
    And I scroll internal section to the element with id: "transformer"
    And I click export button by id: "submit"
    And I wait here for: "3" seconds
    Then I should not see any error message
    When I click link with title: "List Name: VM Ad Hoc Lists"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_export7" in section name: "List Data"
    And I scroll internal section to the element with id: "transformer"
    And I click export button by id: "submit"
    And I wait here for: "3" seconds
    Then I should not see any error message
    When I click link with title: "List Name: Subject Worldcheck Exclusion list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_export7" in section name: "List Data"
    And I scroll internal section to the element with id: "transformer"
    And I click export button by id: "submit"
    And I wait here for: "3" seconds
    Then I should not see any error message
    When I click link with title: "List Name: Subject HMT Confidential Designations Exclusion list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_export7" in section name: "List Data"
    And I scroll internal section to the element with id: "transformer"
    And I click export button by id: "submit"
    And I wait here for: "3" seconds
    Then I should not see any error message
    When I click link with title: "List Name: Subject VM Ad Hoc List Exclusion list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_export7" in section name: "List Data"
    And I click export button by id: "submit"
    And I wait here for: "3" seconds
    Then I should not see any error message

    Examples:
      | user                |
      | test_lpe_risksysmgr |