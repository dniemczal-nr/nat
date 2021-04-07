@ignore
@wlm
@P3
@AlertSearchAndFilter
Feature: [WLM][P3] All Alerts - Search_Filter 2

  Background:
    Given I open environment

#  @DNBPLATMIG-34
#  Scenario Outline:  Alerts searching in All Alerts screen
#    And I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I see page with title: "EIM: Search Alerts"
#    And I click button with label: "Clear"
#    And I select View with name: "Watch List Manager"
#    And I click section with label: "Core Attributes"
#    And I click section with label: "Linked To"
#    And I wait here for: "5" seconds
#    And I enter value: "<VALUE>" to text field: "<FIELD>"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "<COLUMN>" in section name: "Matching Alerts"
#    And I select menu option: "Logout" to call screen
#    Examples:
#      | VALUE   | FIELD                        | COLUMN           |
#      |         | LATEST_ACTION_TIMESTAMP_FROM | ALERT_IDENTIFIER |
#      | PARA%   | AT_MESSAGE_IDENTIFIER        | ALERT_IDENTIFIER |

  @DNBPLATMIG-34
  Scenario Outline:  Filter alerts in All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I see page with title: "EIM: Search Alerts"
    And I select View with name: "Watch List Manager"
    And I wait here for: "2" seconds
    And I click button with label: "Search"
    And I clear filters on interactive section
    And I see column: "<COLUMN>" in section: "Matching Alerts"
    And I wait here for: "5" seconds
    And I enter text: "<VALUE>" in column named: "<COLUMN>" in section name: "<TABLE>"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select menu option: "Logout" to call screen
    Examples:
      | VALUE | COLUMN           | TABLE           |
      | WSR   | Alert Identifier | Matching Alerts |
      | EU    | Description      | Matching Alerts |
      | WC    | Detection        | Matching Alerts |
#      | PARA  | Message ID       | Matching Alerts |
      | 999   | Amount           | Matching Alerts |
      | EUR   | Currency         | Matching Alerts |

  @DNBPLATMIG-34
  Scenario Outline:  Filter alerts in All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I see page with title: "EIM: Search Alerts"
    And I select View with name: "Watch List Manager"
    And I click button with label: "Search"
    And I clear filters on interactive section
    And I see column: "<COLUMN>" in section: "Matching Alerts"
    And I wait here for: "8" seconds
    And I enter range_from value: "<FROM_VALUE>" and range_to value: "<TO_VALUE>" in column: "<COLUMN>" in section name: "<SECTION>"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select menu option: "Logout" to call screen
    Examples:
      | FROM_VALUE | TO_VALUE | COLUMN            | SECTION         |
      | 0          | 100      | Score in %        | Matching Alerts |
      | 0          | 1        | Number of Matches | Matching Alerts |

  @DNBPLATMIG-34
  Scenario Outline:  Filter alerts in All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I see page with title: "EIM: Search Alerts"
    And I select View with name: "Watch List Manager"
    And I wait here for: "2" seconds
    And I click button with label: "Search"
    And I wait here for: "2" seconds
    And I clear filters on interactive section
    And I choose option: "<VALUE>" in column: "<COLUMN>" in section name: "<TABLE>"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select menu option: "Logout" to call screen
    Examples:
      | VALUE                  | COLUMN        | TABLE           |
      | High                   | Priority      | Matching Alerts |
      | Filtering Transactions | Type/Sub-Type | Matching Alerts |
      | New                    | Status        | Matching Alerts |
      | Real Time              | Source        | Matching Alerts |
      | None                   | Check Reason  | Matching Alerts |