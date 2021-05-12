@ignore
@REVIEW_ME
@common
@P2
@SearchTransactionWorklist
Feature: [WLM][P2] Verification of filtering on the transaction screen

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario Outline:  Load RT transactions from file and perform search
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Services Manager->Send Test Message" to call screen
    And I see page with title: "Send Real-Time Message"
    And I set variable: "MESSAGE_ID" with value: "<MESSAGE_ID>"
    And I read message with Id: "[MESSAGE_ID]" from file: "SWIFT_transaction_check.txt"
    And I enter value: "[MESSAGE_CONTENT]" to text field: "MESSAGE_TEXT"
    And I click button with label: "Send"
    And I wait here for: "5" seconds
    And I select menu option: "Group Work->Transaction Worklist" to call screen
    And I see page with title: "EIM: Transaction Worklist"
    And I maximise section: "Transaction Worklist Parameters"
    And I wait here for: "2" seconds
    And I enter value: "<TRANSACTION_REF>" to text field: "AT_TXN_REFERENCE"
    And I enter value: "<SENDER_BIC>" to text field: "AT_TXN_SENDER_BIC"
    And I enter value: "<RECEIVER_BIC>" to text field: "AT_TXN_RECEIVER_BIC"
    And I enter value: "<CURRENCY>" to text field: "AT_TXN_CURRENCY"
    And I enter value: "<MESSAGE_TYPE>" to text field: "AT_MESSAGE_TYPE"
    And I click button with label: "Search"
    # check if the search return any row in the list
    And I see at least: "<MIN_ROW_COUNT>" rows in section name: "Selected Transactions"
    # assign alert to me
    And I select menu option: "Logout" to call screen
    Then I am on login page
    Examples:
      | MESSAGE_ID     | TRANSACTION_REF       | SENDER_BIC | RECEIVER_BIC | CURRENCY | MESSAGE_TYPE | MIN_ROW_COUNT |
      | AT#T#2019#0001 | EUR_PTSAIAT2_PTSAIETT | PTSAIAT2   | BOFE1AT2     | EUR      |              | 1             |
      | AT#T#2019#0002 |                       | PTSAIAT2   | BOFE1AT2     | EUR      |              | 2             |
      | AT#T#2019#0003 |                       | PTSAIAT2   | BOFE1AT2     | EUR      |              | 2             |
      | AT#T#2019#0004 |                       |            |              | EUR      |              | 4             |
      | AT#T#2019#0005 |                       |            |              |          | 103          | 5             |
      | AT#T#2019#0006 |                       | PTSAAT01   |              |          |              | 1             |
      | AT#T#2019#0007 |                       |            | BOFEAT01     |          |              | 1             |