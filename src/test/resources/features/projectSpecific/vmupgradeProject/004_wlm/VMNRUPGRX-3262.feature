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
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8" in section name: "List Data"
    #And I scroll internal section to the element with id: "submit"
    And I click button with label: "Next"
    And I wait here for: "3" seconds
    And I click browse button with id: "sys_wlm_screen_stdlistimport_filedetails_1_refresh_allowed__sys_wlm_field_stdlistimport_entirefilepath" and upload file: "testFiles/templates/HM Treasury Confidential Designations list.txt"
    And I select first value from dropdown list with name: "LOAD_METHOD"
    





    #And I put file "" from "" local test files into "" remote server folder
    #And I get file "" from SVN "" folder and put it locally in "" test files
    #And I file
    #And I put exported file "" into {path} locally


    Examples:
      | user  |
      | test_lpe_risksysmgr |