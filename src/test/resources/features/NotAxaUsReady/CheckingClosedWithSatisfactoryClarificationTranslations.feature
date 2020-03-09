#mvn clean verify -Dtags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@Translation
#@EBE000283-293

Feature: Checking correct translations

  Background:
    Given I open NetReveal Environment

  Scenario: Checking if alert status is correctly translated
    And I log into NetReveal as "investigator_ch"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I am searching for all alerts in status "Alerte affectée"
    When I open alert in status "Alerte affectée"
    And I select action type: "Clôturer avec clarification satisfaisante"
    Then The alert status should be "Clôturée avec clarification satisfaisante"
    And I am on Main Menu
    And I am logging out

  Scenario: Checking if Closed with Satisfactory Clarification alert is correctly translated
    And I log into NetReveal as "supervisor_ch"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I am searching for all alerts in status "Clôturée avec clarification satisfaisante"
    And I open alert in status "Clôturée avec clarification satisfaisante"
    Then I assert that there is "Rouvrir" button displayed
    And I am on Main Menu
    And I am logging out