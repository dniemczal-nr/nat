#mvn clean verify -Dcucumber.filter.tags="@Disclosure_Transaction_CompletingAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FintracDisclosure
@Disclosure_Transaction_CompletingAction

Feature: Validation of Transaction for Disclosure - Completing Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Testcases, which require only Source Info Obtained value set to 'No' to be successful
    When I log into NetReveal as "<user>"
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
    # Storing value
    And I store value selected in dropdown with name: "SOURCE_INFO_OBTAINED"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    And I select value: "<dropdownValue>" from dropdown list with name: "DIRECTION"
    And I select value: "Yes" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    # Error validation
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I assert that there is error message "This field cannot be 'Yes' and have NO Account Holders/Involvements" for field: "Source Info Obtained?" on Disclosure Details Page
    # Populating correct values
    When I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user            | dropdownValue                             |
      | strinvestigator | Cash Out (non-account based)              |
      | strinvestigator | Cash Withdrawal (account based)           |
      | strinvestigator | Denomination exchange                     |
      | strinvestigator | Deposit to account                        |
      | strinvestigator | Exchange to fiat currency                 |
      | strinvestigator | Exchange to virtual currency              |
      | strinvestigator | Investment product purchase or deposit    |
      | strinvestigator | Issued cheque                             |
      | strinvestigator | Life insurance policy purchase or deposit |
#      | strinvestigator | Other                                     |
      | strinvestigator | Outgoing domestic funds transfer          |
      | strinvestigator | Outgoing email money transfer             |
      | strinvestigator | Outgoing international funds transfer     |
      | strinvestigator | Outgoing mobile money transfer            |
#      | strinvestigator | Outgoing virtual currency transfer        |
      | strinvestigator | Payment to account                        |
      | strinvestigator | Purchase of / Payment for goods           |
      | strinvestigator | Purchase of / Payment for services        |
      | strinvestigator | Purchase of bank draft                    |
      | strinvestigator | Purchase of casino product                |
      | strinvestigator | Purchase of money order                   |
      | strinvestigator | Purchase of prepaid payment product/card  |
      | strinvestigator | Real estate purchase or deposit           |

  Scenario Outline: Additional fields have to be populated for Disposition Details - Added to virtual currency wallet, Outgoing virtual currency transfer
    When I log into NetReveal as "<user>"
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
    # Edit Completing Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    # Storing errorous values
    And I store value selected in dropdown with name: "CURRENCY_CODE"
    And I store value selected in dropdown with name: "DIRECTION"
    And I store value selected in dropdown with name: "ACCOUNT_CURRENCY"
    And I store value selected in dropdown with name: "SOURCE_INFO_OBTAINED"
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
    And I select value: "" from dropdown list with name: "CURRENCY_CODE"
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Populating previous values to return to previous state
    When I select value: "CURRENCY_CODE->" from dropdown list with name: "CURRENCY_CODE"
    And I select value: "DIRECTION->" from dropdown list with name: "DIRECTION"
    And I select value: "ACCOUNT_CURRENCY->" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "SOURCE_INFO_OBTAINED->" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "VC_CURRENCY_CODE->" from dropdown list with name: "VC_CURRENCY_CODE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user            | dropdownValue                      |
      | strinvestigator | Added to virtual currency wallet   |
      | strinvestigator | Outgoing virtual currency transfer |


  Scenario Outline: Additional fields have to be populated for Disposition Details - Holding funds, Purchase of jewellery/precious stones/precious metals
    When I log into NetReveal as "<user>"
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
    # Edit Completing Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    # Storing errorous values
    And I store value in field: "ACT_ACCOUNT_NUM"
    And I store value in field: "FIN_INSTITUTION_NUM"
    And I store value in field: "DATE_OPENED"
    And I store value in field: "BRANCH_NUM"
    And I store value selected in dropdown with name: "SOURCE_INFO_OBTAINED"
    And I store value selected in dropdown with name: "DIRECTION"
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
    # TO DO different xpath, but first ask about it
    And I assert that there is error message "DSTRWRN1023" for field: "Date Account Opened" on Disclosure Details Page
    And I assert that there is error message "DSTRWRN1023" for field: "Status of Account at time of Transaction" on Disclosure Details Page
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
    When I select value: "DIRECTION->" from dropdown list with name: "DIRECTION"
    And I select value: "ACCOUNT_CURRENCY->" from dropdown list with name: "ACCOUNT_CURRENCY"
    And I select value: "SOURCE_INFO_OBTAINED->" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I select value: "ACCOUNT_STATUS->" from dropdown list with name: "ACCOUNT_STATUS"
    And I enter value: "ACT_ACCOUNT_NUM->" to text field: "ACT_ACCOUNT_NUM"
    And I enter value: "FIN_INSTITUTION_NUM->" to text field: "FIN_INSTITUTION_NUM"
    And I enter value: "DATE_OPENED->" to text field: "DATE_OPENED"
    And I enter value: "BRANCH_NUM->" to text field: "BRANCH_NUM"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user            | dropdownValue               |
      | strinvestigator | Holding funds               |
      | strinvestigator | Purchase of jewellery       |
      | strinvestigator | Purchase of precious metals |
      | strinvestigator | Purchase of precious stones |