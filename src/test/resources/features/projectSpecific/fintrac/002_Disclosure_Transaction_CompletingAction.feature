#mvn clean verify -Dcucumber.filter.tags="@Disclosure_Transaction_CompletingAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FintracDisclosure
@Disclosure_Transaction_CompletingAction

Feature: Validation of Transaction for Disclosure - Completing Action

  # Entry test data:
  # - Currency (CURRENCY_CODE) - any value
  # - Account Currency (ACCOUNT_CURRENCY) - any value
  # - VC Currency (VC_CURRENCY_CODE) - empty
  # - Disposition Details (DIRECTION) - Cash Out

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "strinvestigator"
    And I am on Main Menu
    # Searching Disclosure
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to case id: "C250401537" on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    And I click on link in row: "1" in field "cell_DSTR_Edit_linked_Transaction" in section name: "List of Linked Transactions"
    And I click on tab with label: "Completing Action"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page

    Scenario: Prerequirement - Setting test data for tests and storing values
      # First column
      When I store value in text field with name: "AMOUNT" in scenarioContainer on Disclosure Details Page
      And I store value selected in dropdown with name: "CURRENCY_CODE" in scenarioContainer on Disclosure Details Page
      And I store value in text field with name: "ACT_ACCOUNT_NUM" in scenarioContainer on Disclosure Details Page
      And I store value in text field with name: "FIN_INSTITUTION_NUM" in scenarioContainer on Disclosure Details Page
      And I store value selected in dropdown with name: "ACCOUNT_VC_CURRENCY" in scenarioContainer on Disclosure Details Page
      And I store value in text field with name: "ACCOUNT_VC_CURRENCY_OTHER" in scenarioContainer on Disclosure Details Page
      And I store value in text field with name: "VALUE_IN_CAD" in scenarioContainer on Disclosure Details Page
      And I store value selected in dropdown with name: "SOURCE_INFO_OBTAINED" in scenarioContainer on Disclosure Details Page
      # Second column
      And I store value selected in dropdown with name: "DIRECTION" in scenarioContainer on Disclosure Details Page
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
      And I store value selected in dropdown with name: "HAS_BENEFICIARY" in scenarioContainer on Disclosure Details Page
      # Selecting testing data
      And I select value: "Cash Out (non-account based)" from dropdown list with name: "DIRECTION"
      And I select first value from dropdown list with name: "CURRENCY_CODE"
      And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
      And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
      And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
      And I clear input text field with name: "TYPE_OF_FUNDS_OTHER"
      And I click button with label: "Validate and Save"
      Then I see success containing message: "CFG-20009 - Workflow action completed."
      And I logout


  Scenario Outline: Testcases, which require only Source Info Obtained value set to 'No' to be successful
    # Action
    When I select value: "<dropdownValue>" from dropdown list with name: "DIRECTION"
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "This field cannot be 'Yes' and have NO Account Holders/Involvements" for field: "Source Info Obtained?" on Disclosure Details Page
    # Populating correct values for given dropdown
    When I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous values
    # Except Source info obtained - here we change it separately through scenario
    When I select value: "Cash Out (non-account based)" from dropdown list with name: "DIRECTION"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue                             |
      | Cash Out (non-account based)              |
      | Cash Withdrawal (account based)           |
      | Denomination exchange                     |
      | Deposit to account                        |
      | Exchange to fiat currency                 |
      | Exchange to virtual currency              |
      | Investment product purchase or deposit    |
      | Issued cheque                             |
      | Life insurance policy purchase or deposit |
      | Outgoing domestic funds transfer          |
      | Outgoing email money transfer             |
      | Outgoing international funds transfer     |
      | Outgoing mobile money transfer            |
      | Payment to account                        |
      | Purchase of / Payment for goods           |
      | Purchase of / Payment for services        |
      | Purchase of bank draft                    |
      | Purchase of casino product                |
      | Purchase of money order                   |
      | Purchase of prepaid payment product/card  |
      | Real estate purchase or deposit           |


  Scenario Outline: Additional fields have to be populated for Disposition Details - Added to virtual currency wallet, Outgoing virtual currency transfer
    # Selecting given value from type of funds dropdown
    When I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "<dropdownValue>" from dropdown list with name: "DIRECTION"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "This field cannot have a value and Disposition Details be one of the following 'Added to virtual currency wallet','Outgoing virtual currency transfer'" for field: "Currency" on Disclosure Details Page
    And I assert that there is error message "This field cannot be 'Yes' and have NO Account Holders/Involvements" for field: "Source Info Obtained?" on Disclosure Details Page
    And I assert that there is error message "This field cannot have a value and have Direction Details be one of the following 'Purchase jewellery', 'Purchase precious metals', 'Added to virtual currency wallet', 'Outgoing virtual currency transfer', 'Holding funds', 'Purchase of precious stones'" for field: "Account Currency" on Disclosure Details Page
    And I assert that there is error message "This field cannot be empty and have Direction Details be one of the following 'Added to virtual currency wallet', 'Outgoing virtual currency transfer'" for field: "Virtual Currency Type" on Disclosure Details Page
    # Populating correct values
    And I select value: "" from dropdown list with name: "CURRENCY_CODE"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous values to return to previous state
    When I select value: "Cash Out (non-account based)" from dropdown list with name: "DIRECTION"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue                      |
      | Added to virtual currency wallet   |
      | Outgoing virtual currency transfer |


  Scenario Outline: Additional fields have to be populated for Disposition Details - Holding funds, Purchase of jewellery/precious stones/precious metals
    # Storing errorous values
    When I store value in field: "ACT_ACCOUNT_NUM"
    And I store value in field: "FIN_INSTITUTION_NUM"
    And I store value in field: "DATE_OPENED"
    And I store value in field: "BRANCH_NUM"
    And I store value selected in dropdown with name: "ACCOUNT_CURRENCY"
    And I store value selected in dropdown with name: "ACCOUNT_STATUS"
    # Selecting given value from type of funds dropdown
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "<dropdownValue>" from dropdown list with name: "DIRECTION"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "This field cannot have a value and Disposition Details be one of the following 'Purchase jewellery', 'Purchase precious metals', 'Holding funds', 'Purchase of precious stones'." for field: "Account Number" on Disclosure Details Page
    And I assert that there is error message "'Financial institution number' is entered but Details of Disposition is selected from one of 'Purchase jewellery', 'Purchase precious metals', 'Holding funds', 'Purchase of precious stones' in Completing Action." for field: "Financial Inst Number" on Disclosure Details Page
    And I assert that there is error message "This field cannot be 'Yes' and have NO Account Holders/Involvements" for field: "Source Info Obtained?" on Disclosure Details Page
    And I assert that there is error message "This field cannot have a value and have Direction Details be one of the following 'Purchase jewellery', 'Purchase precious metals', 'Added to virtual currency wallet', 'Outgoing virtual currency transfer', 'Holding funds', 'Purchase of precious stones'" for field: "Account Currency" on Disclosure Details Page
    And I assert that there is error message "This field cannot have a value and have Direction selected Purchase of jewellery, Purchase precious metals, Holding funds, or Purchase of precious Stones " for field: "Date Account Opened" on Disclosure Details Page
    And I assert that there is error message "This field cannot have a value and have Direction selected Purchase of jewellery, Purchase precious metals, Holding funds, or Purchase of precious Stones " for field: "Status of Account at time of Transaction" on Disclosure Details Page
    And I assert that there is error message "Branch Number should be empty when one of 'Jewellery', 'Precious metals', or 'Precious stones' is selected as Type of Funds." for field: "Branch Number" on Disclosure Details Page
    # Populating correct values
    When I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I clear input text field with name: "DATE_OPENED"
    And I select value: "" from dropdown list with name: "ACCOUNT_STATUS"
    And I clear input text field with name: "BRANCH_NUM"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous values to return to previous state
    When I select value: "Cash Out (non-account based)" from dropdown list with name: "DIRECTION"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I enter value: "FIN_INSTITUTION_NUM->" to text field: "FIN_INSTITUTION_NUM"
    And I enter value: "DATE_OPENED->" to text field: "DATE_OPENED"
    And I enter value: "BRANCH_NUM->" to text field: "BRANCH_NUM"
    And I enter value: "ACT_ACCOUNT_NUM->" to text field: "ACT_ACCOUNT_NUM"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue               |
      | Holding funds               |
      | Purchase of jewellery       |
      | Purchase of precious metals |
      | Purchase of precious stones |

  Scenario Outline: Additional fields have to be populated for Disposition Details - Outgoing virtual currency transfer
    # Storing errorous values
    When I store value selected in dropdown with name: "CURRENCY_CODE"
    And I store value selected in dropdown with name: "ACCOUNT_CURRENCY"
    And I store value selected in dropdown with name: "VC_CURRENCY_CODE"
    # Selecting given value from type of funds dropdown
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "<dropdownValue>" from dropdown list with name: "DIRECTION"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "This field cannot have a value and Disposition Details be one of the following 'Added to virtual currency wallet','Outgoing virtual currency transfer'" for field: "Currency" on Disclosure Details Page
    And I assert that there is error message "This field cannot be 'Yes' and have NO Account Holders/Involvements" for field: "Source Info Obtained?" on Disclosure Details Page
    And I assert that there is error message "This field cannot have a value and have Direction Details be one of the following 'Purchase jewellery', 'Purchase precious metals', 'Added to virtual currency wallet', 'Outgoing virtual currency transfer', 'Holding funds', 'Purchase of precious stones'" for field: "Account Currency" on Disclosure Details Page
    And I assert that there is error message "This field cannot be empty and have Direction Details be one of the following 'Added to virtual currency wallet', 'Outgoing virtual currency transfer'" for field: "Virtual Currency Type" on Disclosure Details Page
    # Populating correct values
    When I select value: "" from dropdown list with name: "CURRENCY_CODE"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous values to return to previous state
    When I select value: "Cash Out (non-account based)" from dropdown list with name: "DIRECTION"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue                      |
      | Outgoing virtual currency transfer |

  Scenario Outline: Additional fields have to be populated for Disposition Details - Other
    # Selecting given value from type of funds dropdown
    When I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "<dropdownValue>" from dropdown list with name: "DIRECTION"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "This field cannot be empty and Direction Details is 'Other'" for field: "If 'Other', please specify" on Disclosure Details Page
    And I assert that there is error message "This field cannot be 'Yes' and have NO Account Holders/Involvements" for field: "Source Info Obtained?" on Disclosure Details Page
    # Populating correct values
    When I enter value: "Test" to text field: "TYPE_OF_FUNDS_OTHER"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous values to return to previous state
    When I select value: "Cash Out (non-account based)" from dropdown list with name: "DIRECTION"
    And I select first value from dropdown list with name: "CURRENCY_CODE"
    And I select first value from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
    And I clear input text field with name: "TYPE_OF_FUNDS_OTHER"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | dropdownValue |
      | Other         |

  Scenario: Setting previous stored values
    # First column
    When I set previous stored value from scenarioContainer in textfield with name: "AMOUNT" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "CURRENCY_CODE" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "ACT_ACCOUNT_NUM" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "FIN_INSTITUTION_NUM" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "ACCOUNT_VC_CURRENCY" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "ACCOUNT_VC_CURRENCY_OTHER" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "VALUE_IN_CAD" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in dropdown with name: "SOURCE_INFO_OBTAINED" on Disclosure Details Page
    # Second column
    And I set previous stored value from scenarioContainer in dropdown with name: "DIRECTION" on Disclosure Details Page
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
    And I set previous stored value from scenarioContainer in dropdown with name: "HAS_BENEFICIARY" on Disclosure Details Page
    # Confirming
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout
