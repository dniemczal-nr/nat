#mvn clean verify -Dcucumber.filter.tags="@Disclosure_Transaction_StartingAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FintracDisclosure
@Disclosure_Transaction_StartingAction

Feature: Validation of Transaction for Disclosure - Starting Action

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
    And I click on tab with label: "Starting Action"
    # Edit Starting Action
    And I click on first edit starting action for transaction on Disclosure Details Page
    And I select value: "<dropdownValue>" from dropdown list with name: "TYPE_OF_FUNDS"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user            | dropdownValue                |
      | strinvestigator | Bank draft                   |
      | strinvestigator | Cash                         |
      | strinvestigator | Casino product               |
      | strinvestigator | Cheque                       |
      | strinvestigator | Domestic funds transfer      |
      | strinvestigator | Email/mobile money transfer  |
      | strinvestigator | International funds transfer |
      | strinvestigator | Investment product           |
      #| strinvestigator | Jewellery                    |
      | strinvestigator | Mobile money transfer        |
      | strinvestigator | Money order                  |
      #| strinvestigator | Other                        |
      #| strinvestigator | Precious metals              |
      #| strinvestigator | Precious stones              |
      #| strinvestigator | Virtual currency             |