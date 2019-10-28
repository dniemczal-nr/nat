#mvn clean verify -Dtags="@EBE000283-295" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@EBE000283-295

Feature: The column "Scenario name" displays all the scenarios in case of alert grouping

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "investigator_ch"
    And I am on Main Menu

  Scenario: The column "Scenario name" in the "All Alerts"
    When I open menu item: "Travail de groupe->Toutes les alertes"
    And I am searching for alert with ID "A20190517034613" on all alerts page
    Then I assert that Scenario Name popup on all alerts page contains more than "200" characters
    When I filter Scenario name on all alerts page using: "IWM-MNE-2 High number and amount of cheque deposits"
    Then I see exactly: "1" rows in All Alerts section
    And I am on Main Menu
    And I am logging out

  Scenario: The column "Scenario name" in the "My Alerts"
    When I open menu item: "Mon travail->Mes alertes->Mes alertes"
    And I am searching for alert with ID "A20190517034613" on My alerts page
    Then I assert that Scenario Name popup on my alerts page contains more than "200" characters
    When I filter Scenario name on my alerts page using: "IWM-MNE-2 High number and amount of cheque deposits"
    Then I see exactly: "1" rows in My Alerts section
    And I am on Main Menu
    And I am logging out