#mvn clean verify -Dcucumber.filter.tags="@PRO_134_Comparative_Information_for_Watchlist_Entry"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_134_Comparative_Information_for_Watchlist_Entry
@BHFSGEP-4516
@screenshot

Feature: Project Specific - 134 - Comparative Information for Watchlist Entry section not updating when clicking on second watchlist entry ID hyperlink

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Comparative Information for Watchlist Entry section not updating when clicking on second watchlist entry ID hyperlink
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click element with label: "<watchlistentryid>"
    Then I see link with text: "<scoredetailsentryid>"
    And I see link with text: "<comparitiveentryid>"



    Examples:
      | user  | id                    | watchlistentryid | scoredetailsentryid                                      | comparitiveentryid                                      |
      | admin | WSB220523000000228498 | 4753231          | Individual Score Details for Watchlist Entry ID: 4753231 | Comparative Information for Watchlist Entry ID: 4753231 |
      | admin | WSB220523000000228498 | 1016634          | Individual Score Details for Watchlist Entry ID: 1016634 | Comparative Information for Watchlist Entry ID: 1016634 |
