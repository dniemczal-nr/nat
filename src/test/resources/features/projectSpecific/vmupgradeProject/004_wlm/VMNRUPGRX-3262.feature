#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3262" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3262
@wlm_regression
@full_regression
@tz_testing

Feature: [VMNRUPGRX-3262] - VM Custom Standard Lists Import

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if VM Custom Standard Lists Import is available for specified user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click link with title: "List Name: HM Treasury Confidential Designations list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_export7" in section name: "List Data"
    And I scroll internal section to the element with id: "submit"
    And I click export button by id: "submit"

    Examples:
      | user  |
      | test_lpe_risksysmgr |