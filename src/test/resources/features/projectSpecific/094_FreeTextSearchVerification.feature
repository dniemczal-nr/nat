#mvn clean verify -Dcucumber.filter.tags="@PRO_094_SearchMenu_UI"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_094_FreeTextSearchVerification
@BHFSGEP-2744
@screenshot

Feature: Project Specific - 094 - Free Text Search Verification - Customers

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Free Text Search Verification - Customers
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I wait here for: "2" seconds
    And I click on search button
    And I click element by id: "ftsSearchInput"
    And I enter value: "cdd" to text field with ValueName: "FTS_SEARCH_TEXT"
    And I click element by id: "search-submit-button"
    Then I click element by id: "popup_fts_searchResultsrow0__fts_more_details__fts_search_more_details"

    Examples:
      | user  |
      | admin |
