#mvn clean verify -Dcucumber.filter.tags="@PRO_001_CDD_Free Text Search Verifiation_Customers_IDV-Reveiw" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

Project Specific - 100 - Free Text Search Verification - Customers - IDV-Review

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_100_FreeTextSearchVerification
@BHFSGEP-2744
@screenshot

Feature Project Specific - 100 - Free Text Search Verification - Customers-IDV-Review

  Background
    Given I open NetReveal Environment

  Scenario Outline Free Text Search Verification - Customers
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I click element by id: "search-button"
    And I enter value: "CUS_1077_B629_002D" to text field with Id: "ftsSearchInput"
    And I click element by id: "search-submit-button"
    And I click on link with text: "CUS_1077_B_629_002D"
    Then I see value: "Personal Customer: CUS_1077_B_629_002D" in field: "ab-value ab-read-only"
    And I see value: "IDV-Review" in field: "ab-value ab-read-only ab-text-field"

    Examples:
      | user  |
      | admin |