#mvn clean verify -Dtags="@ExternalAlertGeneration" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ExternalAlertGeneration
@BGL
@BGLN
@EBE000407-176
@ok

Feature: External Alerts - Batch Bridge

  Background:
    Given I open NetReveal Environment

  Scenario: External alerts
    When Prepare external alerts data file
    And I start generation of external alerts
    Then I wait for files to be processed
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on All Alerts Page and I search for proceeded External Alert
    And I am on Main Menu
    And I am logging out