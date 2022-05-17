#mvn clean verify -Dcucumber.filter.tags="@PRO_045_WLM_SubjectDowJonesPFAExclusionList"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_045_WLM_SubjectDowJonesPFAExclusionList
@BHFSGEP-1210
@screenshot

Feature: Project Specific - 045 - WLM Verify Subject Dow Jones PFA Exclusion List structure and fields in system - WLM_Exclusion Lists - Subject Dow Jones PFA Exclusion List

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM_Exclusion Lists - Subject Dow Jones PFA Exclusion List
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click on link with text: "Subject Dow Jones PFA Exclusion List"
    Then I see value: "Subject Dow Jones PFA Exclusion List" in field: "sectionContent"
    When I click icon button with hint: "Edit Column"
    And I click element by id: "sys_wlm_section_StdList_EditAllColumns_sort0"
    Then I see value: "ADDED_TIMESTAMP" in field: "sectionContent"
    And I see value: "WATCHLIST_ENTRY_NAME" in field: "sectionContent"

    Examples:
      | user                       |
      | admin                      |