#mvn clean verify -Dcucumber.filter.tags=@SNBV8_903 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_903

Feature: SNBV8-903 - Validating All Matches on Alert Details screen for All Users

  Background:
    Given I open NetReveal Environment

  Scenario Outline: All Matches on Alert Details screen is empty for All Users
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts Generic View:
      | field           | value         |
      | Date From       | 01/05/2025    |
    And I select the first not locked alert on All Alerts Page
    And I click on popup icon in column: "Individual Score" for row: "1" in section "Individual Score Details for Watchlist Entry ID"
    Then I see value: "Score Of Individual Match Data" in field: "ui-dialog-title"

    Examples:
      | users              |
      | opsinvestigator    |
      | opssupervisor      |
      | sanctinvestigator  |
      | sanctsupervisor    |