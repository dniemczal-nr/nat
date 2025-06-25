#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3262" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3262
@wlm_regression
@full_regression

  #Before running this feature, ensure that the following files are present in the specified directory:

Feature: [VMNRUPGRX-3262] - VM Custom Standard Lists Import

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if VM Custom Standard Lists Import is available for specified user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    #Step1
    And I click link with title: "List Name: HM Treasury Confidential Designations list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8" in section name: "List Data"
    And I click button with label: "Next"
    And I wait here for: "3" seconds
    And I click browse button with id: "sys_wlm_screen_stdlistimport_filedetails_1_refresh_allowed__sys_wlm_field_stdlistimport_entirefilepath" and upload file: "testFiles/templates/HM Treasury Confidential Designations list.txt"
    And I select first value from dropdown list with name: "LOAD_METHOD"
    And I click button with label: "Import"
    And I wait here for: "10" seconds
    Then I assert that I can see any element with text "Importing Lists completed successfully"
    #Step2
    When I click link with title: "VM Ad Hoc Lists"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8" in section name: "List Data"
    And I click button with label: "Next"
    And I wait here for: "3" seconds
    And I click browse button with id: "sys_wlm_screen_stdlistimport_filedetails_1_refresh_allowed__sys_wlm_field_stdlistimport_entirefilepath" and upload file: "testFiles/templates/VM Ad Hoc Lists.txt"
    And I select first value from dropdown list with name: "LOAD_METHOD"
    And I click button with label: "Import"
    And I wait here for: "10" seconds
    Then I assert that I can see any element with text "Importing Lists completed successfully"
    #Step3
    When I click link with title: "Subject Worldcheck Exclusion list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8" in section name: "List Data"
    And I click button with label: "Next"
    And I wait here for: "3" seconds
    And I click browse button with id: "sys_wlm_screen_stdlistimport_filedetails_1_refresh_allowed__sys_wlm_field_stdlistimport_entirefilepath" and upload file: "testFiles/templates/Subject Worldcheck Exclusion list.txt"
    And I select first value from dropdown list with name: "LOAD_METHOD"
    And I click button with label: "Import"
    And I wait here for: "100" seconds
    Then I assert that I can see any element with text "Importing Lists completed successfully"
    #Step4
    When I click link with title: "Subject HMT Confidential Designations Exclusion list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8" in section name: "List Data"
    And I click button with label: "Next"
    And I wait here for: "3" seconds
    And I click browse button with id: "sys_wlm_screen_stdlistimport_filedetails_1_refresh_allowed__sys_wlm_field_stdlistimport_entirefilepath" and upload file: "testFiles/templates/Subject HMT Confidential Designations Exclusion list.txt"
    And I select first value from dropdown list with name: "LOAD_METHOD"
    And I click button with label: "Import"
    And I wait here for: "10" seconds
    Then I assert that I can see any element with text "Importing Lists completed successfully"
    #Step5
    When I click link with title: "Subject VM Ad Hoc List Exclusion list"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8" in section name: "List Data"
    And I click button with label: "Next"
    And I wait here for: "3" seconds
    And I click browse button with id: "sys_wlm_screen_stdlistimport_filedetails_1_refresh_allowed__sys_wlm_field_stdlistimport_entirefilepath" and upload file: "testFiles/templates/Subject VM Ad Hoc List Exclusion list.txt"
    And I select first value from dropdown list with name: "LOAD_METHOD"
    And I click button with label: "Import"
    And I wait here for: "100" seconds
    Then I assert that I can see any element with text "Importing Lists completed successfully"
    And I logout

    Examples:
      | user  |
      | test_lpe_risksysmgr |