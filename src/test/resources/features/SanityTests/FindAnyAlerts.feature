#mvn clean verify -Dtags="@Alerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@2
@NetReveal
@P1
@CrossVerticals
@Alerts

Feature: Find any alerts

  Background:
    Given I open NetReveal Environment

  @2-1
  Scenario: Find any alerts on All Alerts screen
    When I log into NetReveal as "amlinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    Then I see at least: "2" rows in All Alerts section