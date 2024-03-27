@all
@screen
@P3
@AlertSearchAndFilter
Feature: [WLM][P3][DNBPLATMIG-34] Screen WLM - Search Filter

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    When I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to

  @DNBPLATMIG-34
  Scenario Outline:  Filter alerts in All Alerts screen
    When I click button with label: "Search"
    And I clear filters on interactive section
    And I see column: "<COLUMN>" in section: "<SECTION>"
    And I wait here for: "8" seconds
    And I enter range_from value: "<FROM_VALUE>" and range_to value: "<TO_VALUE>" in column: "<COLUMN>" in section name: "<SECTION>"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I logout from application

    Examples:
      | FROM_VALUE | TO_VALUE | COLUMN            | SECTION             |
      | 0          | 100      | Score in %        | Matching WLM Alerts |
      | 0          | 1        | Number of Matches | Matching WLM Alerts |
