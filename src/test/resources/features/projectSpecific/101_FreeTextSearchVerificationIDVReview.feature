#mvn clean verify -Dcucumber.filter.tags="@PRO_101_CDD_Free Text Search Verifiation_Customers_IDV-Reveiw" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_101_FreeTextSearchVerification
@BHFSGEP-3035
@screenshot

Feature: Project Specific - 101 - Free Text Search Verification - Customers - IDV-Review

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Free Text Search Verification - Customers
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Domains"
    Then I see value: "CDD - IDV" in field: "ab-icon ab-icon-/netreveal/imgs/WorkItems.png"
    And I open menu item: "Groupwork->All Alerts->Supplementary Attributes"
    And I click element by id: "EIM_AlertsSearch__EIM__AllAlerts_SupplementaryAttributes"
    Then I see value: "Type/Sub-Type" in field: "ab-label"
    When I click element by id: "EIM_AlertsSearch__DOMAIN_ID"
    And I select value: "CDD - IDV" to combobox field with Id: "EIM_AlertsSearch__DOMAIN_ID"
    And I click element by id: "search-submit-button"
    And I select the first available Alert ID on Matching Alerts Page
    And I click on link with text: "A2201037522"
    Then I see toggle header with status: "CDDBHFS__IDVAlertDetails_v32tab"


    Examples:
      | user  |
      | admin |