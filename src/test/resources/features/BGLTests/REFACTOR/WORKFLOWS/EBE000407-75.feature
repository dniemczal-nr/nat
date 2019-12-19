#mvn clean verify -Dtags="@EBE000407-75" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-75
@BGL
@FORTIS_CLONE
@WORKFLOWS
@FLAGS

Feature: Check do all TF Flag alerts have priority Very High
  Description: The priority of the alert was very high due to a TF flag. Without deleting the TF flag,
  the system has automatically updated the priority to high. This should never happen as the TF flag is still on the alert.

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "CUST*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value    |
      | Description | AutoTest |
      | Score       | 8888     |
      | TF Flag     | Yes      |
    And I click save button to create new alert
    Then The alert is created and I am on details page

  Scenario: EBE000407-75 Check do all TF flag alerts have priority Very High
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I list all alerts with TF flag option
    Then I assert that listed alerts have Priority "Very High"
    And I am on Main Menu
    And I am logging out