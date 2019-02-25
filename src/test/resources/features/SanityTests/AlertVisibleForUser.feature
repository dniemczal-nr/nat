#mvn clean verify -Dtags="@NetRevealSanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@P1
@Ale
Feature: NetReveal sanity tests - alert visible for user

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal at least one alert visible for user
    When I log into NetReveal application by login: "amlinvestigator" and password: "Password1"
    And I am on Main Menu
    And I am choosing Group Work -> All Alerts
    And I am searching default alerts
    Then I see at least: "1" rows in all alerts section

