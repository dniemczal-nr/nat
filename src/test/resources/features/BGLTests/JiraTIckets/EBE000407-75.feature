#mvn clean verify -Dtags="@EBE000407-75" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-75
@BGL
@FORTIS_CLONE
@todo
  #todo: lw0: sprawdzić i poprawić

Feature: EBE000407-75
  Description: The priority of the alert was very high due to a TF flag. Without deleting the TF flag,
  the system has automatically updated the priority to high. This should never happen as the TF flag is still on the alert.

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-75 Check do all TF flag alerts have priority Very High
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I list all alerts with TF flag option
    Then I assert that listed alerts have Priority "Very High"
    And I am on Main Menu
    And I am logging out