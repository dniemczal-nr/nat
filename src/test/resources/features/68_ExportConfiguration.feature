#mvn clean verify -Dtags="@68" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@68
@ExportConfiguration
@NetReveal

Feature: 68 Export Configuration screens

  Background:
    Given I open NetReveal Environment

  @68-1
  @P1
  @NetRevealSanity
  @Positive
  @EBE000320-978
  Scenario: 68-1 Base Platform Configuration Export
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Config Management->Export Configuration"
    And I select "2" applications from the list and click Export on Base Platform Configuration Export screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @68-2
  @P2
  @NetRevealSanity
  @Positive
  @Administration
  @ExportWLMConfig
  @WatchlistManager
  @EBE000320-978
  Scenario: 68-2 Export WLM Config
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Export WLM config"
    And I click Next on Export WLM Config screen
    And I select "2" data sources from the list and click Next on Export WLM Config screen
    And I select "2" lists from the list and click Export on Export WLM Config screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @68-3
  @P2
  @NetRevealSanity
  @Positive
  @Administration
  @ExportWLMConfig
  @WatchlistManager
  @EBE000320-978
  Scenario: 68-3 Export WLM Config with - export all the configuration
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Export WLM config"
    And I check 'Export All The Configuration:' and click Next on Export WLM Config screen
    And I click Next on Export WLM Config screen
    And I select "2" lists from the list and click Export on Export WLM Config screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @68-4
  @P2
  @NetRevealSanity
  @Administration
  @Positive
  @EBE000320-978
  Scenario: 68-2 Export WLM Config
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value                  |
      | Name        | AutoTestRuleSet        |
      | Description | test                   |
      | Org Unit    | Nordea Group           |
      | Domain      | Filtering Transactions |
      | Enabled     | No                     |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration"
    And I select "1" rules from the list and click Export on Export Match Exclusion Configuration screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out