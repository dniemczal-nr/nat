#mvn clean verify -Dtags="@Alerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@P1
@NoWLM
@Alerts

Feature: Find any alerts

  Background:
    Given I open NetReveal Environment

  Scenario: Find any alerts on All Alerts screen
    When I log into NetReveal as "amlinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    Then I see at least: "1" rows in All Alerts section