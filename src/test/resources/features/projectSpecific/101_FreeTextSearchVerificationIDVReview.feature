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
    Then I see link with text: "CDD - IDV"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    Then I see value: "CDD - IDV" in field: " DOMAIN_CODE"
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I click element by id: "EIM_ChangeAlertType__DOMAIN_ID"
    Then I do not see field: "CDD - IDV"

    Examples:
      | user  |
      | admin |