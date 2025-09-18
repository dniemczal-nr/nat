#mvn clean verify -Dcucumber.filter.tags="@Disclosure_Transaction_AutoPopulate" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@FintracDisclosure
@Disclosure_Transaction_AutoPopulate_DRAFT


Feature: Checking AutoPopulate Button

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  @Prerequirement_CreateDisclosureWithTransactions
    @test2
  Scenario Outline: Create case and disclosure with linked transaction
    # Creating case
    When I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field             | value         |
      | Name              | <caseName>    |
      | Description       | <caseName>    |
      | Type/Sub-Type     | AML           |
      | Organization Unit | North America |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that Case Reason value is: "Further Investigation on Case"
    # get Case id
    When I am getting Case ID from main content on Case Details Page
    # Linking Transaction
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I click link Another Transaction to the Case in Transactions tab on Transactions Page
    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
    And I click button with label: "Search"
    And I select first available Transactions checkbox on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I link Transaction to current Case on Transactions Page (Mass Action)
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I assert that remembered Transaction is present on Case Details Page
    # Creating disclosure
    When I select key action "Create FINTRAC Disclosure" on Case Details Page
    And I enter value: "<caseName>" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I see page with title: "FINTRAC STR Disclosure:"
    # Checks before clicking 'Auto Populate' button
    And I click on link with text: "Transaction Information"
    And I click on tab with label: "STR Validations"
    Then I assert that section "STR Validations" is empty on Disclosure Details Page
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "STR Validations"
    Then I assert that section "STR Validations" is empty on Disclosure Details Page
    When I click on tab with label: "Starting Action"
    Then I assert that section "Starting Action" is empty on Disclosure Details Page
    When I click on tab with label: "Completing Action"
    Then I assert that section "Completing Action" is empty on Disclosure Details Page
    And I logout

    Examples:
      | caseName |
      | TestAuto |

  @StartingAction_TypesOfFundsWithSuccess
  Scenario: Auto Populate - Starting Action - Types of Funds with expected success at the beginning
    # Searching Disclosure
    When I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Auto Populate button
    And I click button with label: "Auto Populate"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Edit Transaction
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "Starting Action"
    # Edit Starting Action
    And I click on first edit starting action for transaction on Disclosure Details Page
    And I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN1000 - To validate the action, all sources of funds must be validated"
    # Validation of Account Holder / Source of Funds
    When I click edit first account holder icon button on Disclosure Details Page
    And I wait here for: "2" seconds
    And I select value: "Account Holder" from dropdown list with name: "SRC_TYPE"
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Validating Type Of Funds - Bank Draft
    And I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Validating Type Of Funds - Cash
#    And I select value: "Cash" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Validating Type Of Funds - Casino product
#    And I select value: "Casino product" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Validating Type Of Funds - Cheque
#    And I select value: "Cheque" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Validating Type Of Funds - Domestic funds transfer
#    And I select value: "Domestic funds transfer" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Validating Type Of Funds - Email money transfer
#    And I select value: "Email money transfer" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Validating Type Of Funds - International funds transfer
#    And I select value: "International funds transfer" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Validating Type Of Funds - Investment product
#    And I select value: "Investment product" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#      # Validating Type Of Funds - Mobile money transfer
#    And I select value: "Mobile money transfer" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Validating Type Of Funds - Money order
#    And I select value: "Money order" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Changing Account Holder / Source of Funds for the next test
    When I click edit first account holder icon button on Disclosure Details Page
    And I wait here for: "2" seconds
    And I select value: "Source of funds or virtual Currency" from dropdown list with name: "SRC_TYPE"
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

#  # Jewellery, Precious metals, Precious stones
#  @StartingAction_JewelleryPreciousMetalsPreciousStones
#  Scenario Outline: Auto Populate - Starting Action - <typeOfFunds>
#    # Searching Disclosure
#    When I open menu item: "Group Work->FINTRAC STR Home"
#    And I click on tab with label: "Disclosures - New"
#    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
#    # Transaction Information
#    And I click on link with text: "Transaction Information"
#    # Edit Transaction
#    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
#    And I click on tab with label: "Starting Action"
#    # Edit Starting Action
#    And I click on first edit starting action for transaction on Disclosure Details Page
#    # This step is crucial because if it's failing, the test will fail on 'Account Holder is mandatory' validation
#      # and time for investigation will be necessary
#    Then I see value: "Source of funds or virtual Currency" in field: "cell_DSTR_Account_Holder_1"
#    # Storing errorous values
#    When I store value in text field with name: "ACT_ACCOUNT_NUM" in scenarioContainer on Disclosure Details Page
#    And I store value in text field with name: "FIN_INSTITUTION_NUM" in scenarioContainer on Disclosure Details Page
#    And I store value selected in dropdown with name: "ACCOUNT_CURRENCY" in scenarioContainer on Disclosure Details Page
#    And I store value in text field with name: "DATE_OPENED" in scenarioContainer on Disclosure Details Page
#    And I store value selected in dropdown with name: "ACCOUNT_STATUS" in scenarioContainer on Disclosure Details Page
#     # Validating Type Of Funds
#    And I select value: "<typeOfFunds>" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "DSTRWRN014 - Financial Institution Number should be empty when one of 'Jewellery', 'Precious metals', or 'Precious stones' is selected as Type of Funds."
#    And I see warning containing message: "DSTRWRN009 - Account Currency should be empty when one of 'Jewellery', 'Precious metals', 'Precious stones', or 'Virtual currency' is selected as Type of Funds."
#    And I see warning containing message: "DSTRWRN018 - Date Account Open should be empty when one of 'Jewellery', 'Precious metals', or 'Precious stones' is selected as Type of Funds."
#    And I see warning containing message: "DSTRWRN021 - Account Status should be empty when one of 'Jewellery', 'Precious metals', or 'Precious stones' is selected as Type of Funds."
#    And I see warning containing message: "DSTRWRN010 - Account Number should be empty when one of 'Jewellery', 'Precious metals', or 'Precious stones' is selected as Type of Funds."
#    # Clearing values
#    When I clear input text field with name: "ACT_ACCOUNT_NUM"
#    And I clear input text field with name: "FIN_INSTITUTION_NUM"
#    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
#    And I clear input text field with name: "DATE_OPENED"
#    And I select value: "" from dropdown list with name: "ACCOUNT_STATUS"
#    # Validating Type Of Funds - Account Holder is mandatory.
#    And I select value: "<typeOfFunds>" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "DSTRWRN433 - Account Holder is mandatory."
#    # Changing Account Holder / Source Of Funds
#    When I click edit first account holder icon button on Disclosure Details Page
#    And I wait here for: "2" seconds
#    And I select value: "Account Holder" from dropdown list with name: "SRC_TYPE"
#    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
#    And I click button with label: "Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#     # Validating Type Of Funds - CFG-20009 - Workflow action completed.
#    When I select value: "<typeOfFunds>" from dropdown list with name: "TYPE_OF_FUNDS"
#    # Clearing values
#    When I clear input text field with name: "ACT_ACCOUNT_NUM"
#    And I clear input text field with name: "FIN_INSTITUTION_NUM"
#    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
#    And I clear input text field with name: "DATE_OPENED"
#    And I select value: "" from dropdown list with name: "ACCOUNT_STATUS"
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "CFG-20009 - Workflow action completed."
#    # Reverting changes - Previous stored values
#    When I set previous stored value from scenarioContainer in textfield with name: "ACT_ACCOUNT_NUM" on Disclosure Details Page
#    And I set previous stored value from scenarioContainer in textfield with name: "FIN_INSTITUTION_NUM" on Disclosure Details Page
#    And I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I set previous stored value from scenarioContainer in dropdown with name: "ACCOUNT_CURRENCY" on Disclosure Details Page
#    And I set previous stored value from scenarioContainer in textfield with name: "DATE_OPENED" on Disclosure Details Page
#    And I set previous stored value from scenarioContainer in dropdown with name: "ACCOUNT_STATUS" on Disclosure Details Page
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#     # Reverting changes - Account Holder / Source of Funds
#    When I click edit first account holder icon button on Disclosure Details Page
#    And I select value: "Source of funds or virtual Currency" from dropdown list with name: "SRC_TYPE"
#    And I wait here for: "2" seconds
#    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
#    And I click button with label: "Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    And I logout


#    Examples:
#      | typeOfFunds     |
      #| Jewellery       |
      #| Precious stones |
      #| Precious metals |

    # PASSED - temporary commented
#    # Other
#  @StartingAction_Other
#  Scenario Outline: Auto Populate - Starting Action - Other
#    # Searching Disclosure
#    When I open menu item: "Group Work->FINTRAC STR Home"
#    And I click on tab with label: "Disclosures - New"
#    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
#    # Transaction Information
#    And I click on link with text: "Transaction Information"
#    # Edit Transaction
#    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
#    And I click on tab with label: "Starting Action"
#    # Edit Starting Action
#    And I click on first edit starting action for transaction on Disclosure Details Page
#    # This step is crucial because if it's failing, the test will fail on 'Account Holder is mandatory' validation
#      # and time for investigation will be necessary
#    Then I see value: "Source of funds or virtual Currency" in field: "cell_DSTR_Account_Holder_1"
#     # Validating Type Of Funds
#    When I select value: "<typeOfFunds>" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "DSTRWRN152 - Field is required as Type of Funds or Virtual Currency is 'Other'."
#    # Putting required value
#    When I enter value: "Test" to text field: "TYPE_OF_FUNDS_OTHER"
#     # Validating Type Of Funds - Other - Account Holder is mandatory.
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "DSTRWRN433 - Account Holder is mandatory."
#    # Changing Account Holder / Source Of Funds
#    When I click edit first account holder icon button on Disclosure Details Page
#    And I select value: "Account Holder" from dropdown list with name: "SRC_TYPE"
#    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
#    And I click button with label: "Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#     # Validating Type Of Funds - Other - CFG-20009 - Workflow action completed.
#    When I select value: "<typeOfFunds>" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I enter value: "Test" to text field: "TYPE_OF_FUNDS_OTHER"
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "CFG-20009 - Workflow action completed."
#    # Reverting changes - Previous stored values
#    When I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I clear input text field with name: "TYPE_OF_FUNDS_OTHER"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#     # Reverting changes - Account Holder / Source of Funds
#    When I click edit first account holder icon button on Disclosure Details Page
#    And I select value: "Source of funds or virtual Currency" from dropdown list with name: "SRC_TYPE"
#    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
#    And I click button with label: "Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    And I logout
#    Examples:
#      | typeOfFunds |
#      | Other       |

    # Virtual Currency
#  @StartingAction_VirtualCurrency
#  Scenario Outline: Auto Populate - Starting Action - Virtual Currency
#    # Searching Disclosure
#    When I open menu item: "Group Work->FINTRAC STR Home"
#    And I click on tab with label: "Disclosures - New"
#    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
#    # Transaction Information
#    And I click on link with text: "Transaction Information"
#    # Edit Transaction
#    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
#    And I click on tab with label: "Starting Action"
#    # Edit Starting Action
#    And I click on first edit starting action for transaction on Disclosure Details Page
#    # This step is crucial because if it's failing, the test will fail on 'Account Holder is mandatory' validation
#      # and time for investigation will be necessary
#    Then I see value: "Source of funds or virtual Currency" in field: "cell_DSTR_Account_Holder_1"
#    # Storing errorous values
#    When I store value selected in dropdown with name: "CURRENCY_CODE" in scenarioContainer on Disclosure Details Page
#    And I store value selected in dropdown with name: "ACCOUNT_CURRENCY" in scenarioContainer on Disclosure Details Page
#     # Validating Type Of Funds - Virtual Currency
#    And I select value: "<typeOfFunds>" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "DSTRWRN211 - Virtual currency type should be entered when Field 'Type of funds, assets or virtual currency' is 'Virtual currency'."
#    And I see warning containing message: "DSTRWRN007 - Currency type is entered but the field 'Type of funds, assets or virtual currency' is selected as 'Virtual currency'."
#    And I see warning containing message: "DSTRWRN009 - Account Currency should be empty when one of 'Jewellery', 'Precious metals', 'Precious stones', or 'Virtual currency' is selected as Type of Funds."
#    And I see warning containing message: "DSTRWRN1087 - Cannot have Receiving Virtual Address as empty when type of funds is 'Virtual Currency', the Sending Virtual Address is empty and the transactions was no attempted"
#    And I see warning containing message: "DSTRWRN1085 - Cannot have Sending Virtual Address as empty when type of funds is 'Virtual Currency', the Receiving Virtual Address is empty and the transactions was no attempted"
#    # Putting required values
#    When I select value: "" from dropdown list with name: "CURRENCY_CODE"
#    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
#    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
#    And I enter value: "Test" to text field: "SENDING_VC_ADDRESS"
#    And I enter value: "Test" to text field: "RECEIVING_VC_ADDRESS"
#     # Validating Type Of Funds - Virtual Currency - Account Holder is mandatory.
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "DSTRWRN433 - Account Holder is mandatory."
#    # Changing Account Holder / Source Of Funds
#    When I click edit first account holder icon button on Disclosure Details Page
#    And I wait here for: "2" seconds
#    And I select value: "Account Holder" from dropdown list with name: "SRC_TYPE"
#    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
#    And I click button with label: "Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    # Putting required values
#    When I select value: "" from dropdown list with name: "CURRENCY_CODE"
#    And I select value: "" from dropdown list with name: "ACCOUNT_CURRENCY"
#    And I select first value from dropdown list with name: "VC_CURRENCY_CODE"
#    And I enter value: "Test" to text field: "SENDING_VC_ADDRESS"
#    And I enter value: "Test" to text field: "RECEIVING_VC_ADDRESS"
#     # Validating Type Of Funds - Other - CFG-20009 - Workflow action completed.
#    When I select value: "<typeOfFunds>" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "CFG-20009 - Workflow action completed."
#    # Reverting changes - Previous stored values
#    When I select value: "Bank draft" from dropdown list with name: "TYPE_OF_FUNDS"
#    And I select value: "European Euro" from dropdown list with name: "CURRENCY_CODE"
#    And I select value: "European Euro" from dropdown list with name: "ACCOUNT_CURRENCY"
#    And I select value: "" from dropdown list with name: "VC_CURRENCY_CODE"
#    And I clear input text field with name: "TYPE_OF_FUNDS_OTHER"
#    And I clear textarea field with name: "SENDING_VC_ADDRESS"
#    And I clear textarea field with name: "RECEIVING_VC_ADDRESS"
#    And I click button with label: "Validate and Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#     # Reverting changes - Account Holder / Source of Funds
#    When I click edit first account holder icon button on Disclosure Details Page
#    And I wait here for: "2" seconds
#    And I select value: "Source of funds or virtual Currency" from dropdown list with name: "SRC_TYPE"
#    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
#    And I click button with label: "Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    And I logout
#
#    Examples:
#      | typeOfFunds      |
#      | Virtual currency |

  @CompletingAction_DispositionDetailsWithSuccess
  Scenario: Auto Populate - Completing Action - Disposition details with expected success at the beginning
    # Searching Disclosure
    When I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "Completing Action"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    # Step for avoiding further investigation
    Then I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    # Disposition Details - Cash Out (non-account based) - Account Holder is mandatory.
    When I select value: "Cash Out (non-account based)" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
    # Disposition Details - Denomination exchange - Account Holder is mandatory.
    When I select value: "Denomination exchange" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
    # Disposition Details - Issued cheque - Account Holder is mandatory.
    When I select value: "Issued cheque" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
    # Disposition Details - Outgoing domestic funds transfer - Account Holder is mandatory.
    When I select value: "Outgoing domestic funds transfer" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
    # Disposition Details - Outgoing email money transfer - Account Holder is mandatory.
    When I select value: "Outgoing email money transfer" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
    # Disposition Details - Outgoing international funds transfer - Account Holder is mandatory.
    When I select value: "Outgoing international funds transfer" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
    # Disposition Details - Outgoing mobile money transfer - Account Holder is mandatory.
    When I select value: "Outgoing mobile money transfer" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
    # Disposition Details - Purchase of bank draft - Account Holder is mandatory.
    When I select value: "Purchase of bank draft" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
    # Adding Account Holder / Involvement
    When I click button with label: "Add New Involvement/Account"
      #Popup
    And I select value: "Account Holder" from dropdown list with name: "SRC_TYPE"
    And I enter value: "Test" to text field: "SRC_GIVEN_NAME"
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I enter value: "Auto" to text field: "SURNAME"
    And I click button with label: "Save"
    # Validation if source of funds were added correctly
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I see value: "Account Holder" in field: "cell_DSTR_Account_Holder_CompleteAct"
    # Editing Account Holder to make validation successful
    When I click edit first account holder icon button on Disclosure Details Page
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Cash Out (non-account based) - CFG-20009 - Workflow action completed.
    When I select value: "Cash Out (non-account based)" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Denomination exchange -CFG-20009 - Workflow action completed.
    When I select value: "Denomination exchange" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Issued cheque - CFG-20009 - Workflow action completed.
    When I select value: "Issued cheque" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Outgoing domestic funds transfer - CFG-20009 - Workflow action completed.
    When I select value: "Outgoing domestic funds transfer" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Outgoing email money transfer - CFG-20009 - Workflow action completed.
    When I select value: "Outgoing email money transfer" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Outgoing international funds transfer - CFG-20009 - Workflow action completed.
    When I select value: "Outgoing international funds transfer" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Outgoing mobile money transfer - CFG-20009 - Workflow action completed.
    When I select value: "Outgoing mobile money transfer" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Purchase of bank draft - CFG-20009 - Workflow action completed.
    When I select value: "Purchase of bank draft" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Removing Account Holder / Involvement for the next test
    When I click delete first account holder icon button on Disclosure Details Page
    Then I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    And I logout

#  @CompletingAction_SendingReceivingVCAddressOnly
#  Scenario: Auto Populate - Completing Action - Disposition details with Sending/Receiving VC Address Only
#    # Searching Disclosure
#    When I open menu item: "Group Work->FINTRAC STR Home"
#    And I click on tab with label: "Disclosures - New"
#    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
#    # Transaction Information
#    And I click on link with text: "Transaction Information"
#    # Edit Transaction
#    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
#    And I click on tab with label: "Completing Action"
#    # Edit Starting Action
#    And I click on first edit completing action for transaction on Disclosure Details Page
#    # Step for avoiding further investigation
#    Then I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
#    # Disposition Details -Added to virtual currency wallet - Sending/ReceivingVC errors.
#    And I select value: "Added to virtual currency wallet" from dropdown list with name: "DISPOSITION_DETAILS"
#    And I click button with label: "Validate and Save"
#    Then I see warning containing message: "DSTRWRN404 - Involvement/Account Holder is mandatory."
