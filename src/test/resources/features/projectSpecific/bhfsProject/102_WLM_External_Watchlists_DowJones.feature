#mvn clean verify -Dcucumber.filter.tags="@PRO_102_WLM_External_Watchlists_DowJones"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_102_WLM_External_Watchlists_DowJones
@BHFSGEP-1448
@screenshot

Feature: Project Specific - 102 - QA WLM - WLM_External watch lists_Dow Jones - Dow Jones FACTIVA PFA PEPs and RCAs

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Dow Jones FACTIVA PFA PEPs and RCAs
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->DowJones PFA"
    Then I see link with text: "FACTIVA PFA"
    And I wait here for: "2" seconds
    When I click on link with text: "FACTIVA PFA"
    And I wait here for: "4" seconds
    Then I see link with text: "List Data"
    And I see value: "UID" in field: "sectionContent"
    When I click element by id: "sys_wlm_section_ListDataNewsys_wlm_button_EditColumns2"
    Then I assert that the title of the page contains: "Dow Jones List Manager Edit Column"
    When I click on link with text: "Column Name"
    And I wait here for: "4" seconds
    And I click element by id: "back"
    And I wait here for: "4" seconds
    And I scroll to element with id: "sys_wlm_section_ListDataNewtab"
    Then I click first link on table with id: "sys_wlm_section_ListDataNew_listTable"
    And I assert that the title of the page contains: "Dow Jones Manager Watch Person details"
    And I see link with text: "FPFA Watch Person Details"

    Examples:
      | user  |
      | admin |