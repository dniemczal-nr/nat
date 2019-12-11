#mvn clean verify -Dtags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Test

Feature: Test

  Background:
    Given I open NetReveal Environment

  Scenario: External alerts
    And Prepare external alerts data file
    And I start generation of external alerts
    And I wait for files to be processed
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I search for proceeded External Alert
    And I am on Main Menu
    And I am logging out