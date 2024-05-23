@all
@wlm
@P2
@DisplaySenderReciever
Feature: [DNBPLATMIG-5699] Displaying Sender and Reciever BIC

  Background:
    Given I open environment

  @DNBPLATMIG-5699
  Scenario Outline: Check Home Page WLM Payment tab
    When I log into application by login: "<user>" and password: "<password>"
    And I click on tab with label: "WLM Payments"
    And I enter value: "MESSAGE_TRANSACTION_IN" to filter field: "Message ID"
    Then I see value: "I" in field: "MESSAGE_DIRECTION" in the table
    When I enter value: "MESSAGE_TRANSACTION_OUT" to filter field: "Message ID"
    Then I see value: "O" in field: "MESSAGE_DIRECTION" in the table

    Examples:
      | user  | password |
      | admin | password |

  @DNBPLATMIG-5699
  Scenario Outline: Check All Alerts screen
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Search"
    And I add the "I/O" column to the result section on all alerts
    And I add the "Receiver BIC" column to the result section on all alerts
    And I add the "Sender BIC" column to the result section on all alerts
    And I enter value: "MESSAGE_TRANSACTION_IN" to filter field: "Message ID"
    Then I see value: "I" in field: "MESSAGE_DIRECTION" in the table
    And I see value: "TESTBIC1" in field: "SENDER_BIC" in the table
    When I enter value: "MESSAGE_TRANSACTION_OUT" to filter field: "Message ID"
    Then I see value: "O" in field: "MESSAGE_DIRECTION" in the table
    And I see value: "TESTBIC2" in field: "RECEIVER_BIC" in the table

    Examples:
      | user  | password |
      | admin | password |

