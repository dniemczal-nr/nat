#mvn clean verify -Dcucumber.filter.tags="@PRO_101_Newdomain_CDDIDV_ID&Valerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_101_Newdomain_CDDIDV_ID&Valerts
@BHFSGEP-3035
@screenshot

Feature: Project Specific - 101 - New domain 'CDD - IDV' for ID&V alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: New domain 'CDD - IDV' for ID&V alerts
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Domains"
    Then I see link with text: "CDD - IDV"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    Then I see text: "CDD - IDV" in: " DOMAIN_CODE"
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I click element by id: "EIM_ChangeAlertType__DOMAIN_ID"
    Then I do not see field: "CDD - IDV"

    Examples:
      | user  |
      | admin |