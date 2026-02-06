#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-636 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true


@Background

@snb_apps_93
@SSSMP1VUIO-636
@snb_apps_93_1.1.0
@snb_apps_93_004

Feature: SSSMP1VUIO-636-Import the list of internal BIC codes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Import the Internal BIC Codes List

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click link with title: "List Name: Internal BIC Codes List"
    And I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8"
    And I click button with label: "Next"
    And I wait here for: "3" seconds
    And I click browse button with id: "sys_wlm_screen_stdlistimport_filedetails_1_refresh_allowed__sys_wlm_field_stdlistimport_entirefilepath" and upload file: "testFiles/templates/internalBICCodesList.csv"
    And I select first value from dropdown list with name: "LOAD_METHOD"
    And I click button with label: "Import"
    And I wait for end of the processing
    Then I assert that I can see any element with text "Importing Lists completed successfully"
    When I click link with title: "List Name: Internal BIC Codes List"
    Then I enter value: "SWFT01" to text field with Id: "sys_wlm_section_QueryListData__sys_wlm_field_ListColumnValue"
    And I click button with label: "OK"
    And I assert that I can see any element with the following texts
      | SWFT01 |
    Then I enter value: "SWFT02" to text field with Id: "sys_wlm_section_QueryListData__sys_wlm_field_ListColumnValue"
    And I click button with label: "OK"
    And I assert that I can see any element with the following texts
      | SWFT02 |
    Then I enter value: "SWFT03" to text field with Id: "sys_wlm_section_QueryListData__sys_wlm_field_ListColumnValue"
    And I click button with label: "OK"
    And I assert that I can see any element with the following texts
      | SWFT03 |
#    And I assert that I can see any element with text "SWFT01"
#    And I assert that I can see any element with text "SWFT02"
#    And I assert that I can see any element with text "SWFT03"

    Examples:

      | user  |
      | admin |