#mvn clean verify -Dcucumber.filter.tags="@Disclosure_Transaction_StartingAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FintracDisclosure
@Disclosure_Transaction_StartingAction

Feature: Validation of Transaction for Disclosure - Starting Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Positive test cases - no need to fulfill additional fields
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Searching Disclosure
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to case id: "C250401537" on Fintrac STR Home Page
    #And I click on first unlocked edit disclosure action button on Fintrac STR Home Page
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
      | strinvestigator | Mobile money transfer        |
      | strinvestigator | Money order                  |
      #| strinvestigator | Other                        |

  Scenario Outline: Additional fields have to be populated for Type of Funds: Jewellery, Precious metals, Precious stones
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Searching Disclosure
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to case id: "C250401537" on Fintrac STR Home Page
    #And I click on first unlocked edit disclosure action button on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    And I click on link in row: "1" in field "cell_DSTR_Edit_linked_Transaction" in section name: "List of Linked Transactions"
    And I click on tab with label: "Starting Action"
    # Edit Starting Action
    And I click on first edit starting action for transaction on Disclosure Details Page
    # Storing errorous values
    And I store value in field: "ACT_ACCOUNT_NUM"
    And I store value in field: "FIN_INSTITUTION_NUM"
    And I store value selected in dropdown with name: "ACCOUNT_CURRENCY"
    And I store value selected in dropdown with name: "ACCOUNT_STATUS"
    And I store value selected in dropdown with name: "TYPE_OF_FUNDS"
    # Selecting given value from type of funds dropdown
    And I select value: "<dropdownValue>" from dropdown list with name: "TYPE_OF_FUNDS"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "Account Number should be empty when one of 'Jewellery', 'Precious metals', or 'Precious stones' is selected as Type of Funds." for field: "Account Number" on Disclosure Details Page
    And I assert that there is error message "Financial Institution Number should be empty when one of 'Jewellery', 'Precious metals', or 'Precious stones' is selected as Type of Funds." for field: "Financial Inst Number" on Disclosure Details Page
    And I assert that there is error message "Account Currency should be empty when one of 'Jewellery', 'Precious metals', 'Precious stones', or 'Virtual currency' is selected as Type of Funds." for field: "Account Currency" on Disclosure Details Page
    And I assert that there is error message "Account Status should be empty when one of 'Jewellery', 'Precious metals', or 'Precious stones' is selected as Type of Funds." for field: "Status of Account at time of Transaction" on Disclosure Details Page
    # Populating correct values
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "" from dropdown list with name: "ACCOUNT_STATUS"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous values to return to previous state
    When I enter value: "ACT_ACCOUNT_NUM->" to text field: "ACT_ACCOUNT_NUM"
    And I enter value: "FIN_INSTITUTION_NUM->" to text field: "FIN_INSTITUTION_NUM"
    And I select value: "ACCOUNT_CURRENCY->" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "ACCOUNT_STATUS->" from dropdown list with name: "ACCOUNT_STATUS"
    And I select value: "TYPE_OF_FUNDS->" from dropdown list with name: "TYPE_OF_FUNDS"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user            | dropdownValue   |
      | strinvestigator | Jewellery       |
      | strinvestigator | Precious metals |
      | strinvestigator | Precious stones |

  Scenario Outline: Additional fields have to be populated for Type of Funds: Virtual currency
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Searching Disclosure
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to case id: "C250401537" on Fintrac STR Home Page
    #And I click on first unlocked edit disclosure action button on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    And I click on link in row: "1" in field "cell_DSTR_Edit_linked_Transaction" in section name: "List of Linked Transactions"
    And I click on tab with label: "Starting Action"
    # Edit Starting Action
    And I click on first edit starting action for transaction on Disclosure Details Page
    # Storing errorous values
    And I store value selected in dropdown with name: "ACCOUNT_CURRENCY"
    And I store value selected in dropdown with name: "VC_CURRENCY_CODE"
    And I store value selected in dropdown with name: "TYPE_OF_FUNDS"
    And I store value selected in dropdown with name: "CURRENCY_CODE"
    # Selecting given value from type of funds dropdown
    And I select value: "<dropdownValue>" from dropdown list with name: "TYPE_OF_FUNDS"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "Currency type is entered but the field 'Type of funds, assets or virtual currency' is selected as 'Virtual currency'." for field: "Currency" on Disclosure Details Page
    And I assert that there is error message "Account Currency should be empty when one of 'Jewellery', 'Precious metals', 'Precious stones', or 'Virtual currency' is selected as Type of Funds." for field: "Account Currency" on Disclosure Details Page
    And I assert that there is error message "Virtual currency type should be entered when Field 'Type of funds, assets or virtual currency' is 'Virtual currency'." for field: "Virtual Currency Type" on Disclosure Details Page
    # Populating correct values
    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "" from dropdown list with name: "CURRENCY_CODE"
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous values to return to previous state
    When I select value: "ACCOUNT_CURRENCY->" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "VC_CURRENCY_CODE->" from dropdown list with name: "VC_CURRENCY_CODE"
    And I select value: "TYPE_OF_FUNDS->" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select value: "CURRENCY_CODE->" from dropdown list with name: "CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user            | dropdownValue    |
      | strinvestigator | Virtual currency |