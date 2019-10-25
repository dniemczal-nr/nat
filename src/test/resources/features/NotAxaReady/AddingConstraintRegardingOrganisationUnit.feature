#mvn clean verify -Dtags="@EBE000283-281" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@EBE000283-281

Feature: Adding a constraint regarding the choice of the Organisation Unit

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "investigator_ch"
    And I am on Main Menu

  Scenario: Adding a constraint regarding the choice of the Organisation Unit
    When I open menu item: "Mon travail->Mes alertes->Créer une nouvelle alerte"
    And I enter the test description on Create Alert Page
    Then I assert that options on Create alert page in dropdown are
      | orgUnit                        | page |
      | Hong Kong - Gestion de Fortune | 1    |
      | Singapour - Gestion de Fortune | 1    |
      | Suisse - Gestion de Fortune    | 1    |
    When I proceed to second step of Create Alert
    Then I assert that options on Create alert page in dropdown are
      | orgUnit                        | page |
      | Hong Kong - Gestion de Fortune | 2    |
      | Singapour - Gestion de Fortune | 2    |
      | Suisse - Gestion de Fortune    | 2    |
    And I am on Main Menu
    And I am logging out