@ignore
@REVIEW_ME
@wlm
@P3
@ScreenTransaction
Feature: [WLM][P3] Transaction screen configuration

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario:  Test for list of the configured columns for the Search Result section in All Alert screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->Transaction Worklist" to call screen
    And I see page with title: "EIM: Transaction Worklist"
    And I see following columns in section
      | COLUMN NAME                   | SECTION NAME          |
      | No. of Alerts                 | Selected Transactions |
      | Transaction Id                | Selected Transactions |
      | Transaction Reference         | Selected Transactions |
      | Related Transaction Reference | Selected Transactions |
      | Alert Date/Time               | Selected Transactions |
      | Message Type                  | Selected Transactions |
      | I/O                           | Selected Transactions |
      | Sender BIC                    | Selected Transactions |
      | Receiver BIC                  | Selected Transactions |
      | Value Date                    | Selected Transactions |
      | Currency                      | Selected Transactions |
      | Amount                        | Selected Transactions |
      | Response                      | Selected Transactions |
      | Origin                        | Selected Transactions |
      | Organization Unit             | Selected Transactions |
      | No. of Matches                | Selected Transactions |
      | Message Id                    | Selected Transactions |
      | Linked Flag                   | Selected Transactions |
    And I select menu option: "Logout" to call screen
    Then I am on login page
