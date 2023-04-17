#mvn clean verify -Dcucumber.filter.tags="@PRO_095_FreeTextSearchVerification_WLMAlerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@Smoke
@NetRevealGenericPermissionsCdd
@PRO_095_FreeTextSearchVerification_WLMAlerts
@BHFSGEP-2745
@screenshot

Feature: Project Specific - 095 - Free Text Search Verification - WLM Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Free Text Search Verification - WLM Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I click element with title: "Search - ALT+/ "
    And I enter value: "wlm Alert" to text field with Id: "ftsSearchInput"
    And I click element by id: "search-submit-button"
    Then I click element by id: "popup_fts_searchResultsrow0__fts_more_details__fts_search_more_details"

    Examples:
      | user  |
      | admin |
