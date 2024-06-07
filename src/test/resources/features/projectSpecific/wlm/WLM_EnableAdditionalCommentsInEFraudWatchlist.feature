@all
#@wlm
@P2
@WLM_EnableCommentsIneFraudWatchlist

Feature: [DNBPLATMIG-5397][POC] Enable additional comments (fields) in eFraud Watchlist

  Background:
    Given I open environment

  @DNBPLATMIG-5397
  Scenario: Checking if eFraudWatchlistAML is added and add it if not
    When I run DB update from file: "DNBPLATMIG-5397.sql"

  @DNBPLATMIG-5397
  Scenario Outline: Checking if eFraudWatchlistAML is added - GUI
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "<listName>" to filter field: "List Name"
    Then I see link with field: "" and text: "<listName>"

    Examples:
      | listName           |
      | eFraudWatchlistAML |
