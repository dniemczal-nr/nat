#mvn clean verify -Dcucumber.filter.tags=@SNBV8_2711 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables

Feature: SNBV8-1777 - Change Subject CIF to Client ID and map to Tax Number

  Background:
    Given I open NetReveal Environment

  @SNBV8_2711
  Scenario: Column visibility verification in GUI
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I click button with label: "Search"
    And I reset results to default view
    And I add the "Client ID" column to the result section on all alerts if not visible
    Then I see column: "Client ID" in section: "Matching Alerts"
    But I do not see field: "Subject CIF"
    And I verify the "Subject CIF" column cannot be re-added in the plusMinusColumns list
