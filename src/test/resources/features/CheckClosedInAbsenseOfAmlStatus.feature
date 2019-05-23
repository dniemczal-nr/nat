#mvn clean verify -Dtags="@ClosedInAbsence" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCai
@NetRevealNonSanity
@P1
@EBE000283-293
@ClosedInAbsence

Feature: Checking if Closed in Absence of AML Indica status and corresponding actions are correctly translated.
  Background:
    Given I open NetReveal Environment

  Scenario: Possibility of adding the Description column to the Alert search screen
    When I log into NetReveal as "amlinquiry"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I am searching for all alerts in status "Alerte affectée"
    And I click on first alert link on All Alerts
    And In Key Actions section click on the option: "Clôturer dans l’absence d’indice LCB"
    And I fill in the mandatory fields: "test" on EIM_ReasonAndComment and click Save
    Then The Alert Key Action status should be: "Clôturer dans l’absence d’indice LCB"
    When I am on Main Menu
    And I am logging out
    And I am on the NetReveal LoginPage
    And I log into NetReveal as "amlinquiry"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I am searching for all alerts in status "Clôturée en l’absence d’indice LCB"
    And I click on first alert link on All Alerts
    Then In Key Actions section there should be an option: "Rouvrir"
