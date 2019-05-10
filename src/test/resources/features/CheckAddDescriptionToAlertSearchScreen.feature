#mvn clean verify -Dtags="@EBE000283-276" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@P2
@EBE000283-276

Feature: Checking if it is possible to add the Description column to search screens.

  Background:
    Given I open NetReveal Environment

  @NetReveal
  @AlertSearchScreen
  Scenario: Possibility of adding the Description column to the Alert search screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I double-check if Description column can be added to all alerts

  @NetReveal
  @MyAlertScreen
  Scenario: Possibility of adding the Description column to the My Alert screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Alerts"
    Then I double-check if Description column can be added to my alerts