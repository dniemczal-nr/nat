#mvn clean verify -Dcucumber.filter.tags="@PRO_097_FreeTextSearchVerification_AssociatedParties"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_097_FreeTextSearchVerification_AssociatedParties
@BHFSGEP-2767
@screenshot

Feature: Project Specific - 097 - Free Text Search Verification - Associated Parties

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Free Text Search Verification - Associated Parties
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I click element by id: "search-button"
    And I enter double quotes value: "Associated Party" to text field with Id: "ftsSearchInput"
    And I click element by id: "search-submit-button"
    Then I see value: "Associated Party" in field: "ab-value ab-control ab-text-field"

    Examples:
      | user  |
      | admin |
