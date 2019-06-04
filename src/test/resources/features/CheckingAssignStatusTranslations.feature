#mvn clean verify -Dtags="@Translation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCai
@NetRevealNonSanity
@P2
@Translation
@EBE000283-293

Feature: Checking correct translations

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "amlinvestigator"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I am searching for all alerts in status "Nouvelle alerte"
    When I open alert in status "Nouvelle alerte"

  Scenario Outline: Checking if Assigned status and corresponding actions are correctly translated

    And I select action type: "<Action type>"
    Then The alert status should be "<Alert status>"
    And The alert is assigned to: "<User>"
    And I am on Main Menu
    And I am logging out

    Examples:
      | Action type         | Alert status    | User                  |
      | Nouvelle alerte     | Alerte affectée | admin lastname        |
      | Assigner à moi-même | Alerte affectée | amlinquiry amlinquiry |
