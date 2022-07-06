#mvn clean verify -Dcucumber.filter.tags="@PRO_096_FreeTextSearchVerification_Cases"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_096_FreeTextSearchVerification_Cases
@BHFSGEP-2766
@screenshot

Feature: Project Specific - 096 - Free Text Search Verification - Cases

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Free Text Search Verification - Cases
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I click element by id: "search-button"
    And I enter value: "cases" to text field with Id: "ftsSearchInput"
    And I click element by id: "search-submit-button"
    Then I click element by id: "popup_fts_searchResultsrow0__fts_more_details__fts_search_more_details"

    Examples:
      | user  |
      | admin |
