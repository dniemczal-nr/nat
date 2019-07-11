#mvn clean verify -Dtags="@2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@2
@NetReveal
@P1
@CrossVerticals
@Alerts

Feature: Find any alerts

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "amlinvestigator"
    And I am on Main Menu

  @2-1
  Scenario: Find any alerts on All Alerts screen
    When I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    Then I see at least: "2" rows in Matching Alerts section
