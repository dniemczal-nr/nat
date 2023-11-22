@all
@screen
@P2
@SearchTransactionWorklist
Feature: [WLM][P2][DNBPLATMIG-34] Screen WLM - Verification of filtering on the transaction screen

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-34_Prerequirements
  Scenario: Send RT message
    When I send "7" number of messages with name: "SWIFT_transaction_check.txt"

  @DNBPLATMIG-34
  Scenario Outline: Load RT transactions from file and perform search
    When I select menu option: "Group Work->Transaction Worklist" to call screen
    And I see page with title: "EIM: Transaction Worklist"
    And I maximise section: "Transaction Worklist Parameters"
    And I wait here for: "2" seconds
    And I enter value: "<TRANSACTION_REF>" to text field: "AT_TXN_REFERENCE"
    And I enter value: "<SENDER_BIC>" to text field: "AT_TXN_SENDER_BIC"
    And I enter value: "<RECEIVER_BIC>" to text field: "AT_TXN_RECEIVER_BIC"
    And I enter value: "<CURRENCY>" to text field: "AT_TXN_CURRENCY"
    And I enter value: "<MESSAGE_TYPE>" to text field: "AT_MESSAGE_TYPE"
    #    And I click button with label: "Search"
    # check if the search return any row in the list
    And I see at least: "<MIN_ROW_COUNT>" rows in section name: "Selected Transactions"
    # assign alert to me
    And I logout from application

    Examples:
      | TRANSACTION_REF       | SENDER_BIC | RECEIVER_BIC | CURRENCY | MESSAGE_TYPE | MIN_ROW_COUNT |
      | EUR_PTSAIAT2_PTSAIETT | PTSAIAT2   | BOFE1AT2     | EUR      |              | 1             |
      |                       | PTSAIAT2   | BOFE1AT2     | EUR      |              | 2             |
      |                       | PTSAIAT2   | BOFE1AT2     | EUR      |              | 2             |
      |                       |            |              | EUR      |              | 4             |
      |                       |            |              |          | 103          | 5             |
      |                       | PTSAAT01   |              |          |              | 1             |
      |                       |            | BOFEAT01     |          |              | 1             |
