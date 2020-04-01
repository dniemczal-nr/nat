#mvn clean verify -Dtags="@EBE000283-303" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@Transactions
#@EBE000283-303

Feature: Checking if a transaction in Counterpart / FSG has correct values for "Amount", "Currency" and "Amount in Operation Currency"

  Background:
    Given I open NetReveal Environment

  Scenario: Checking correct values for "Amount", "Currency" and "Amount in Operation Currency" for investigator_ch
    When I log into NetReveal as "investigator_ch"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I am providing and submitting a search criteria on Transactions:
      | field                | value                   |
      | Transaction ID       | TXN-CAI001-CIB-REF-0044 |
      | Accounting Date From |                         |
    And I click on "1" transaction link on Transactions
    And I save value of Amount, Currency and Amount in operation Currency on Transaction Summary Details
    And I click on Counterpart / FSG ID on Transaction Summary Details
    And I am searching for Transaction "TXN-CAI001-CIB-REF-0044" on Personal Customer Summary
    Then I assert that saved values of Amount, Currency and Amount in operation Currency on Counterpart / FSG screen are correct
    And I am on Main Menu
    And I am logging out

  Scenario:Checking correct values for "Amount", "Currency" and "Amount in Operation Currency" for supervisor_ch
    When I log into NetReveal as "supervisor_ch"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I am providing and submitting a search criteria on Transactions:
      | field                | value                   |
      | Transaction ID       | TXN-CAI001-CIB-REF-0044 |
      | Accounting Date From |                         |
    And I click on "1" transaction link on Transactions
    And I save value of Amount, Currency and Amount in operation Currency on Transaction Summary Details
    And I click on Counterpart / FSG ID on Transaction Summary Details
    And I am searching for Transaction "TXN-CAI001-CIB-REF-0044" on Personal Customer Summary
    Then I assert that saved values of Amount, Currency and Amount in operation Currency on Counterpart / FSG screen are correct
    And I am on Main Menu
    And I am logging out