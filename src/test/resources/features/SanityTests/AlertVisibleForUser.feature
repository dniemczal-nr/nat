#mvn clean verify -Dtags="@Alerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCai
@NetRevealSanity
@P1
@NoWLM
@Alerts

Feature: NetReveal sanity tests - alert visible for user

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal at least one alert visible for user
    When I log into NetReveal as "admin_fr"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I am searching default alerts
    Then I see at least: "1" rows in All Alerts section
    And I am on Main Menu
    And I am logging out