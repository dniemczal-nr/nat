@all
@wlm
@P3
@AlertSearchAndFilter
Feature: [WLM][P3] All Alerts - Search_Filter 2

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario Outline:  Filter alerts in All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I clear filters on interactive section
    And I see column: "<COLUMN>" in section: "Matching WLM Alerts"
    And I wait here for: "5" seconds
    And I enter text: "<VALUE>" in column named: "<COLUMN>" in section name: "<TABLE>"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I logout from application
    Examples:
      | VALUE | COLUMN           | TABLE               |
      | WSR   | Alert Identifier | Matching WLM Alerts |
      | EU    | Description      | Matching WLM Alerts |
      | WC    | Detection Check  | Matching WLM Alerts |
      | 999   | Amount           | Matching WLM Alerts |
      | EUR   | Currency         | Matching WLM Alerts |

  @DNBPLATMIG-34
  Scenario Outline:  Filter alerts in All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I see page with title: "EIM: Search Alerts"
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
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

  @DNBPLATMIG-34
  Scenario Outline:  Filter alerts in All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I see page with title: "EIM: Search Alerts"
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I wait here for: "2" seconds
    And I click button with label: "Search"
    And I wait here for: "2" seconds
    And I clear filters on interactive section
    And I see column: "<VALUE>" in section: "<TABLE>"
    And I wait here for: "8" seconds
    And I choose option: "<VALUE>" in column: "<COLUMN>" in section name: "<TABLE>"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I logout from application
    Examples:
      | VALUE                        | COLUMN        | TABLE               |
      | High                         | Priority      | Matching WLM Alerts |
      | WLM - Filtering Transactions | Type/Sub-Type | Matching WLM Alerts |
      | New                          | Status        | Matching WLM Alerts |
      | Real Time                    | Source        | Matching WLM Alerts |
      | None                         | Check Reason  | Matching WLM Alerts |
