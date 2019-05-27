#mvn clean verify -Dtags="@EBE000283-289" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCai
@NetRevealNonSanity
@P2
@CorrectName
@AllAlerts
@EBE000283-289

Feature: Checking if the "Shared" option is not available on the Organization Unit drop-down list

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "amlinquiry"
    And I am on Main Menu

  Scenario: Shared option is not available on the Search Alerts screen
    When I open menu item: "Travail de groupe->Toutes les alertes"
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list
