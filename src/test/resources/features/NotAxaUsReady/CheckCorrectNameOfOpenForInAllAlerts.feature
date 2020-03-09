#mvn clean verify -Dtags="@CorrectName" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@CorrectName
#@AllAlerts
#@EBE000283-159

Feature: Checking if the Open for (in days) column has the correct French name: Ouverte depuis (jours) in All Alerts.

  Background:
    Given I open NetReveal Environment

  Scenario: Open for (in days) column has the correct French name
    When I log into NetReveal as "investigator_ch"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    Then In the Matching Alerts section table there should be a column "Ouverte depuis (en jrs)"
    And I am on Main Menu
    And I am logging out