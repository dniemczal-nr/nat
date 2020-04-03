#mvn clean verify -Dtags="@ClosedInAbsence" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P1
#@EBE000283-293
#@ClosedInAbsence

Feature: Checking if Closed in Absence of AML Indica status and corresponding actions are correctly translated.
  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "supervisor_ch"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"

  Scenario: Changing key action and filling mandatory fields
    When I am searching for all alerts in status "Alerte affectée"
    And I open alert in status "Alerte affectée"
    And I select action type: "Clôturer dans l’absence d’indice LCB"
    Then The alert status should be "Clôturée en l’absence d’indice LCB"
    And I am on Main Menu
    And I am logging out

  Scenario: Checking if alert have actions changed
    When I am searching for all alerts in status "Clôturée en l’absence d’indice LCB"
    And I open alert in status "Clôturée en l’absence d’indice LCB"
    Then I assert that there is "Rouvrir" button displayed
    And I am on Main Menu
    And I am logging out