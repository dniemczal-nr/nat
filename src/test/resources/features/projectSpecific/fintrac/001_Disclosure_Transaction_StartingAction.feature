#mvn clean verify -Dcucumber.filter.tags="@Disclosure_Transaction_StartingAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FintracDisclosure
@Disclosure_Transaction_StartingAction

Feature: Validation of Transaction for Disclosure - Starting Action

  # Entry test data:
  # Account Number - not empty
  # Financial Institution Number - not empty
  # Status of Account at time of Transaction - not empty
  # Branch number - not empty
  # Virtual Currency type - not empty
  # Type of funds - Bank Draft

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "strinvestigator"
    And I am on Main Menu
    # Searching Disclosure
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    # C250401537
    And I click on edit disclosure action button related to case id: "C250301518" on Fintrac STR Home Page
    #And I click on first unlocked edit disclosure action button on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    And I click on link in row: "1" in field "cell_DSTR_Edit_linked_Transaction" in section name: "List of Linked Transactions"
    And I click on tab with label: "Starting Action"
    # Edit Starting Action
    And I click on first edit starting action for transaction on Disclosure Details Page
    # Storing text values
    And I store value in field: "ACT_ACCOUNT_NUM"
    And I store value in field: "FIN_INSTITUTION_NUM"

    @StartingAction_Prerequirement
      @test2
  Scenario: Prerequirement - Setting test data for tests and storing values
    # First column
    When I store value selected in dropdown with name: "DIRECTION" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "AMOUNT" in scenarioContainer on Disclosure Details Page
    And I store value selected in dropdown with name: "CURRENCY_CODE" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "ACT_ACCOUNT_NUM" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "FIN_INSTITUTION_NUM" in scenarioContainer on Disclosure Details Page
    And I store value selected in dropdown with name: "ACCOUNT_VC_CURRENCY" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "ACCOUNT_VC_CURRENCY_OTHER" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "HOW_FUNDS_OBTAINED" in scenarioContainer on Disclosure Details Page
    And I store value selected in dropdown with name: "SOURCE_INFO_OBTAINED" in scenarioContainer on Disclosure Details Page
      # Second column
    And I store value selected in dropdown with name: "TYPE_OF_FUNDS" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "TYPE_OF_FUNDS_OTHER" in scenarioContainer on Disclosure Details Page
    And I store value selected in dropdown with name: "ACCOUNT_CURRENCY" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "REF_NUMBER_OTHER" in scenarioContainer on Disclosure Details Page
    And I store value selected in dropdown with name: "ACT_ACCOUNT_TYPE" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "ACCOUNT_TYPE_OTHER" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "DATE_OPENED" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "DATE_CLOSED" in scenarioContainer on Disclosure Details Page
      # Third column
    And I store value selected in dropdown with name: "VC_CURRENCY_CODE" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "VC_CURRENCY_CODE_OTHER" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "EXCHANGE_RATE" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "VC_CURRENCY_TXN_ID" in scenarioContainer on Disclosure Details Page
    And I store value selected in dropdown with name: "ACCOUNT_STATUS" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "BRANCH_NUM" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "SENDING_VC_ADDRESS" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "RECEIVING_VC_ADDRESS" in scenarioContainer on Disclosure Details Page
    And I store value selected in dropdown with name: "HAS_CONDUCTOR" in scenarioContainer on Disclosure Details Page
    # Selecting entry values
    And I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_STATUS"
    And I enter value: "ACC-ATTEST-9998-01" to text field: "ACT_ACCOUNT_NUM" if it is empty
    And I enter value: "000010" to text field: "FIN_INSTITUTION_NUM" if it is empty
    And I enter value: "2005-07-17" to text field: "DATE_OPENED" if it is empty
    And I enter value: "1" to text field: "BRANCH_NUM" if it is empty
    And I enter value: "0.02" to text field: "EXCHANGE_RATE" if it is empty
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

  Scenario Outline: Positive test cases - no need to fulfill additional fields
    When I select value: "<dropdownValue>" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "This field cannot be 'No' and have Account Holders/Source of Funds" for field: "Source Info Obtained?" on Disclosure Details Page
    # Populating correct values
    When I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous type of funds
    # Source info obtained is populated separately in the scenario
    When I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I enter value: "FIN_INSTITUTION_NUM->" to text field: "FIN_INSTITUTION_NUM"
    And I enter value: "ACT_ACCOUNT_NUM->" to text field: "ACT_ACCOUNT_NUM"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue                |
      | Bank draft                   |
      | Cash                         |
      | Cheque                       |
      | Domestic funds transfer      |
      | Email/mobile money transfer  |
      | International funds transfer |
      | Mobile money transfer        |
      | Money order                  |

  Scenario Outline: Values where Virtual Currency needs to be empty - Casino product, Investment product
    When I select value: "<dropdownValue>" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "This field cannot be 'No' and have Account Holders/Source of Funds" for field: "Source Info Obtained?" on Disclosure Details Page
    And I assert that there is error message "Virtual currency type is entered but Currency Code is not blank and Field 'Type of funds, assets or virtual currency' is one of 'Casino product', 'Investment product', 'Other' in starting Actions." for field: "Virtual Currency Type" on Disclosure Details Page
    # Populating correct values
    When I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous type of funds
    # Source info obtained is populated separately in the scenario
    When I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I enter value: "FIN_INSTITUTION_NUM->" to text field: "FIN_INSTITUTION_NUM"
    And I enter value: "ACT_ACCOUNT_NUM->" to text field: "ACT_ACCOUNT_NUM"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue                |
      | Casino product               |
      | Investment product           |

  Scenario Outline: Additional fields have to be populated for Type of Funds: Jewellery, Precious metals, Precious stones
    # Selecting given value from type of funds dropdown
    When I select value: "<dropdownValue>" from dropdown list with name: "TYPE_OF_FUNDS"
    And I enter value: "ACC-ATTEST-9998-01" to text field: "ACT_ACCOUNT_NUM" if it is empty
    And I enter value: "000010" to text field: "FIN_INSTITUTION_NUM" if it is empty
    And I select first value from dropdown list with name: "ACCOUNT_STATUS"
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
    # Populating previous type of funds
    # Source info obtained is populated separately in the scenario
    When I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I enter value: "FIN_INSTITUTION_NUM->" to text field: "FIN_INSTITUTION_NUM"
    And I enter value: "ACT_ACCOUNT_NUM->" to text field: "ACT_ACCOUNT_NUM"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue   |
      | Jewellery       |
      | Precious metals |
      | Precious stones |

  Scenario Outline: Additional fields have to be populated for Type of Funds: Virtual currency
    # Selecting given value from type of funds dropdown
    When I select value: "<dropdownValue>" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "Currency type is entered but the field 'Type of funds, assets or virtual currency' is selected as 'Virtual currency'." for field: "Currency" on Disclosure Details Page
    And I assert that there is error message "Account Currency should be empty when one of 'Jewellery', 'Precious metals', 'Precious stones', or 'Virtual currency' is selected as Type of Funds." for field: "Account Currency" on Disclosure Details Page
    And I assert that there is error message "Virtual currency type should be entered when Field 'Type of funds, assets or virtual currency' is 'Virtual currency'." for field: "Virtual Currency Type" on Disclosure Details Page
    # Populating correct values
    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "" from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
   # Populating previous type of funds
    # Source info obtained is populated separately in the scenario
    When I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I enter value: "FIN_INSTITUTION_NUM->" to text field: "FIN_INSTITUTION_NUM"
    And I enter value: "ACT_ACCOUNT_NUM->" to text field: "ACT_ACCOUNT_NUM"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue    |
      | Virtual currency |

  Scenario Outline: Additional fields have to be populated for Type of Funds: Other
    # Selecting given value from type of funds dropdown
    When I select value: "<dropdownValue>" from dropdown list with name: "TYPE_OF_FUNDS"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "Field is required as Type of Funds or Virtual Currency is 'Other'." for field: "If 'Other', please specify" on Disclosure Details Page
    And I assert that there is error message "Virtual currency type is entered but Currency Code is not blank and Field 'Type of funds, assets or virtual currency' is one of 'Casino product', 'Investment product', 'Other' in starting Actions." for field: "Virtual Currency Type" on Disclosure Details Page
    # Populating correct values
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I enter value: "test" to text field: "TYPE_OF_FUNDS_OTHER"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
   # Populating previous type of funds
    # Source info obtained is populated separately in the scenario
    When I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I clear input text field with name: "TYPE_OF_FUNDS_OTHER"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I enter value: "FIN_INSTITUTION_NUM->" to text field: "FIN_INSTITUTION_NUM"
    And I enter value: "ACT_ACCOUNT_NUM->" to text field: "ACT_ACCOUNT_NUM"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue |
      | Other         |

  Scenario: Setting previous stored values
    # First column
    When I set previous stored value from scenarioContainer in dropdown with name: "DIRECTION" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "AMOUNT" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "CURRENCY_CODE" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "ACT_ACCOUNT_NUM" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "FIN_INSTITUTION_NUM" on Disclosure Details Page
    When I set previous stored value from scenarioContainer in dropdown with name: "ACCOUNT_VC_CURRENCY" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "ACCOUNT_VC_CURRENCY_OTHER" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "HOW_FUNDS_OBTAINED" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "SOURCE_INFO_OBTAINED" on Disclosure Details Page
    # Second column
    And I set previous stored value from scenarioContainer in dropdown with name: "TYPE_OF_FUNDS" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "TYPE_OF_FUNDS_OTHER" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "ACCOUNT_CURRENCY" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "REF_NUMBER_OTHER" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "ACT_ACCOUNT_TYPE" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "ACCOUNT_TYPE_OTHER" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "DATE_OPENED" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "DATE_CLOSED" on Disclosure Details Page
    # Third column
    And I set previous stored value from scenarioContainer in dropdown with name: "VC_CURRENCY_CODE" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "VC_CURRENCY_CODE_OTHER" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "EXCHANGE_RATE" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "VC_CURRENCY_TXN_ID" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "ACCOUNT_STATUS" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "BRANCH_NUM" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "SENDING_VC_ADDRESS" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "RECEIVING_VC_ADDRESS" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "HAS_CONDUCTOR" on Disclosure Details Page
    # Confirming
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout
