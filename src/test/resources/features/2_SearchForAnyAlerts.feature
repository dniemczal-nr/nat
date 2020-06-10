#mvn clean verify -Dtags="@2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@2
@BasePlat
@Alerts

Feature: 2 Search for any alerts

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "AML Investiator"
    And I am on Main Menu

  @2-1
  @NetReveal
  @P1
  Scenario: 2-1 Search for any alerts on All Alerts screen
    When I open menu item: "Group Work->All Alerts"
    And I search for alerts using default search parameters
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out