#mvn clean verify -Dtags="@EBE000283-276" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@EBE000283-276

Feature: Checking if it is possible to add the Description column to search screens.

  Background:
    Given I open NetReveal Environment

  @AlertSearchScreen
  Scenario: Possibility of adding the Description column to the Alert search screen
    When I log into NetReveal as "investigator_ch"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    Then I double-check if Description column can be added to all alerts
    And I am on Main Menu
    And I am logging out
    
  @MyAlertScreen
  Scenario: Possibility of adding the Description column to the My Alert screen
    When I log into NetReveal as "investigator_ch"
    And I am on Main Menu
    And I open menu item: "Mon travail->Mes alertes->Mes alertes"
    Then I double-check if Description column can be added to my alerts
    And I am on Main Menu
    And I am logging out