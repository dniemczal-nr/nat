#mvn clean verify -Dcucumber.filter.tags="@Disclosure_Transaction_CompletingAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FintracDisclosure
@Disclosure_Transaction_CompletingAction

Feature: Validation of Transaction for Disclosure - Completing Action

  # TODO - select unlocked disclosure in case of paraller run

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Positive test cases - no need to fulfill additional fields
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Searching Disclosure
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on first unlocked edit disclosure action button on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    And I click on link in row: "1" in field "cell_DSTR_Edit_linked_Transaction" in section name: "List of Linked Transactions"
    And I click on tab with label: "Completing Action"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    And I select value: "<dropdownValue>" from dropdown list with name: "DIRECTION"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user            | dropdownValue                             |
      | strinvestigator | Added to virtual currency wallet          |
#      | strinvestigator | Cash Out (non-account based)              |
#      | strinvestigator | Cash Withdrawal (account based)           |
#      | strinvestigator | Denomination exchange                     |
#      | strinvestigator | Deposit to account                        |
#      | strinvestigator | Exchange to fiat currency                 |
#      | strinvestigator | Exchange to virtual currency              |
#      | strinvestigator | Holding funds                             |
#      | strinvestigator | Investment product purchase or deposit    |
#      | strinvestigator | Issued cheque                             |
#      | strinvestigator | Life insurance policy purchase or deposit |
#      | strinvestigator | Other                                     |
#      | strinvestigator | Outgoing domestic funds transfer          |
#      | strinvestigator | Outgoing email money transfer             |
#      | strinvestigator | Outgoing international funds transfer     |
#      | strinvestigator | Outgoing mobile money transfer            |
#      | strinvestigator | Outgoing virtual currency transfer        |
#      | strinvestigator | Payment to account                        |
#      | strinvestigator | Purchase of / Payment for goods           |
#      | strinvestigator | Purchase of / Payment for services        |
#      | strinvestigator | Purchase of bank draft                    |
#      | strinvestigator | Purchase of casino product                |
#      | strinvestigator | Purchase of jewellery                     |
#      | strinvestigator | Purchase of money order                   |
#      | strinvestigator | Purchase of precious metals               |
#      | strinvestigator | Purchase of precious stones               |
#      | strinvestigator | Purchase of prepaid payment product/card  |
#      | strinvestigator | Real estate purchase or deposit           |