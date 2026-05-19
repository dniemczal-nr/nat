#mvn clean verify -Dcucumber.filter.tags="@PRO_319_Confirm_Data_Type_DATE_ADDED_Field_Prohibition_Country_List_Updated"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_319_Confirm_Data_Type_DATE_ADDED_Field_Prohibition_Country_List_Updated
@BHFSGEP-3811
@screenshot

Feature: Project Specific - 319 - Confirm the data type for DATE_ADDED field in the Prohibition Country List has been updated

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Confirm the data type for DATE_ADDED field in the Prohibition Country List has been updated
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I see link with text: "Prohibition Country List"
    When I click on link with text: "Prohibition Country List"
#    Then I see value: "date_added" in cell: "1" in row: "4" in section id: "sys_wlm_section_SearchIndexes"
    And I see value: "DATE_ADDED" in cell: "5" in row: "2" in section id: "sys_wlm_section_SearchIndexes"
    When I click element by id: "sys_wlm_section_ListData_StdListsys_wlm_button_EditColumns3_spanicon"
    Then I see link with text: "Edit Columns"
    And I see value: "DATE_ADDED" in cell: "1" in row: "5" in section id: "sys_wlm_section_StdList_EditAllColumns"

    Examples:
      | user  | id |
      | admin | c% |