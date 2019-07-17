#mvn clean verify -Dtags="@NetRevealNonSanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealNonSanity
@CorrectName
@AllAlerts

Feature: Checking if the Open for (in days) column has the correct French name: Ouverte depuis (jours) in All Alerts.

  Background:
    Given I open NetReveal Environment

  Scenario: Open for (in days) column has the correct French name
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    Then In the Matching Alerts section table there should be a column "Ouverte depuis (en jrs)"
    And I am on Main Menu
    And I am logging out