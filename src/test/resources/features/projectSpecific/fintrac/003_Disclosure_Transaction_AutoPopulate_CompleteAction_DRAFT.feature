#mvn clean verify -Dcucumber.filter.tags="@Disclosure_Transaction_AutoPopulate" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FintracDisclosure_NEW
@Disclosure_Transaction_AutoPopulate_CompleteAction_DRAFT


Feature: Checking AutoPopulate Button - Completing Action

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  @Prerequirement_CreateDisclosureWithTransactions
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
    When I am getting id of the current Disclosure on Disclosure Details Page
    # Checks before clicking 'Auto Populate' button
    And I click on link with text: "Transaction Information"
    And I click on tab with label: "STR Validations"
    Then I assert that section "STR Validations" is empty on Disclosure Details Page
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "STR Validations"
    Then I assert that section "STR Validations" is empty on Disclosure Details Page
    When I click on tab with label: "Completing Action"
    Then I assert that section "Completing Action" is empty on Disclosure Details Page
    And I logout

    Examples:
      | caseName |
      | TestAuto |

  @CompletingAction_DispositionDetailsWithSuccess
  Scenario: Auto Populate - Completing Action - Disposition details with expected success at the beginning
    # Unlocking disclosure if it's locked
    When I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Disclosure and unlock it if it is needed on Lock Manager Page
    # Searching Disclosure
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    #And I click on edit disclosure action button related to case id: "C250901340" on Fintrac STR Home Page
    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
     # Auto Populate button
    And I click button with label: "Auto Populate"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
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
    When I click edit first involvement account holder icon button on Disclosure Details Page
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
    When I click delete first involvement account holder icon button on Disclosure Details Page
    And I click button with label: "YES"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    And I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    And I logout

  @CompletingAction_SendingReceivingVCAddressOnly
  Scenario Outline: Auto Populate - Completing Action - Sending/Receiving VC Address Only - <dispositionDetail>
     # Unlocking disclosure if needed
    When I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Disclosure and unlock it if it is needed on Lock Manager Page
    # Searching Disclosure
    And I am on Main Menu
    When I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
    #And I click on edit disclosure action button related to case id: "C250901340" on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "Completing Action"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    # Step for avoiding further investigation
    Then I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    # Disposition Details - Sending/ReceivingVC errors.
    And I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN1056 - Cannot have Sending Virtual Currency as empty  when Attempted Transaction Indicator is 'No'"
    And I see warning containing message: "DSTRWRN1059 - Cannot have Receiving Virtual Currency as empty  when Attempted Transaction Indicator is 'No'"
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Test Address" to text field: "SENDING_VC_ADDRESS"
    And I enter value: "Test Address" to text field: "RECEIVING_VC_ADDRESS"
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
    When I click edit first involvement account holder icon button on Disclosure Details Page
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Test Address" to text field: "SENDING_VC_ADDRESS"
    And I enter value: "Test Address" to text field: "RECEIVING_VC_ADDRESS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Setting previous values
    When I select value: "Purchase of bank draft" from dropdown list with name: "DISPOSITION_DETAILS"
    And I clear textarea field with name: "SENDING_VC_ADDRESS"
    And I clear textarea field with name: "RECEIVING_VC_ADDRESS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Removing Account Holder / Involvement for the next test
    When I click delete first involvement account holder icon button on Disclosure Details Page
    And I click button with label: "YES"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    And I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    And I logout

    Examples:
      | dispositionDetail                         |
      | Cash Withdrawal (account based)           |
      | Deposit to account                        |
      | Exchange to fiat currency                 |
      | Investment product purchase or deposit    |
      | Real estate purchase or deposit           |
      | Purchase of prepaid payment product/card  |
      | Life insurance policy purchase or deposit |
      | Purchase of money order                   |
      | Purchase of / Payment for services        |
      | Purchase of casino product                |
      | Purchase of / Payment for goods           |
      | Payment to account                        |
      | Outgoing virtual currency transfer        |
      | Exchange to virtual currency              |

  @CompletingAction_AddedToVCWallet
  Scenario Outline: Auto Populate - Completing Action - Sending/Receiving VC Address Only - <dispositionDetail>
     # Unlocking disclosure if needed
    When I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Disclosure and unlock it if it is needed on Lock Manager Page
    # Searching Disclosure
    And I am on Main Menu
    When I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
    #And I click on edit disclosure action button related to case id: "C250901340" on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "Completing Action"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    # Step for avoiding further investigation
    Then I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    # Disposition Details - Sending/ReceivingVC errors.
    And I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN1021 - Cannot have Sending Virtual Currency Address as empty when Receiving Virtual is empty and Disposition Details as 'Added to virtual currency wallet' or 'Outgoing virtual currency transfer' and Transacton Indicator as 'No'"
    And I see warning containing message: "DSTRWRN1019 - Cannot have Receiving Virtual Currency Address  as empty when Sending Virtual is empty and Disposition Details as 'Added to virtual currency wallet' or 'Outgoing virtual currency transfer' and Transacton Indicator as 'No'"
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Test Address" to text field: "SENDING_VC_ADDRESS"
    And I enter value: "Test Address" to text field: "RECEIVING_VC_ADDRESS"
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
    When I click edit first involvement account holder icon button on Disclosure Details Page
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Test Address" to text field: "SENDING_VC_ADDRESS"
    And I enter value: "Test Address" to text field: "RECEIVING_VC_ADDRESS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Setting previous values
    When I select value: "Purchase of bank draft" from dropdown list with name: "DISPOSITION_DETAILS"
    And I clear textarea field with name: "SENDING_VC_ADDRESS"
    And I clear textarea field with name: "RECEIVING_VC_ADDRESS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Removing Account Holder / Involvement for the next test
    When I click delete first involvement account holder icon button on Disclosure Details Page
    And I click button with label: "YES"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    And I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    And I logout

    Examples:
      | dispositionDetail                         |
      | Added to virtual currency wallet          |


  @CompletingAction_SendingReceivingVCAddressAndOther
  Scenario Outline: Auto Populate - Completing Action - Sending/Receiving VC Address and Other - <dispositionDetail>
     # Unlocking disclosure if needed
    When I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Disclosure and unlock it if it is needed on Lock Manager Page
    # Searching Disclosure
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
    #And I click on edit disclosure action button related to case id: "C250901340" on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "Completing Action"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    # Step for avoiding further investigation
    Then I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    # Disposition Details - Sending/ReceivingVC errors.
    And I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN1059 - Cannot have Receiving Virtual Currency as empty  when Attempted Transaction Indicator is 'No'"
    And I see warning containing message: "DSTRWRN1056 - Cannot have Sending Virtual Currency as empty  when Attempted Transaction Indicator is 'No'"
    And I see warning containing message: "DSTRWRN116 - This field cannot be empty and Disposition Details is 'Other'"
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Test Address" to text field: "SENDING_VC_ADDRESS"
    And I enter value: "Test Address" to text field: "RECEIVING_VC_ADDRESS"
    And I enter value: "Other" to text field: "TYPE_OF_FUNDS_OTHER"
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
    When I click edit first involvement account holder icon button on Disclosure Details Page
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Test Address" to text field: "SENDING_VC_ADDRESS"
    And I enter value: "Test Address" to text field: "RECEIVING_VC_ADDRESS"
    And I enter value: "Other" to text field: "TYPE_OF_FUNDS_OTHER"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Setting previous values
    When I select value: "Purchase of bank draft" from dropdown list with name: "DISPOSITION_DETAILS"
    And I clear textarea field with name: "SENDING_VC_ADDRESS"
    And I clear textarea field with name: "RECEIVING_VC_ADDRESS"
    And I clear input text field with name: "TYPE_OF_FUNDS_OTHER"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Removing Account Holder / Involvement for the next test
    When I click delete first involvement account holder icon button on Disclosure Details Page
    And I click button with label: "YES"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    And I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    And I logout

    Examples:
      | dispositionDetail |
      | Other             |

  @CompletingAction_SendingReceivingVCAddressAndAccNumFinInsEmpty
  Scenario Outline: Auto Populate - Completing Action - Sending/Receiving VC Address and Acc Num, Fin ins empty - <dispositionDetail>
     # Unlocking disclosure if needed
    When I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Disclosure and unlock it if it is needed on Lock Manager Page
      # Searching Disclosure
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
    #And I click on edit disclosure action button related to case id: "C250901340" on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "Completing Action"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    # Storing current values
    And I store value in text field with name: "ACT_ACCOUNT_NUM" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "FIN_INSTITUTION_NUM" in scenarioContainer on Disclosure Details Page
    # Step for avoiding further investigation
    Then I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    # Disposition Details - Sending/ReceivingVC errors.
    And I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN1056 - Cannot have Sending Virtual Currency as empty  when Attempted Transaction Indicator is 'No'"
    And I see warning containing message: "DSTRWRN1059 - Cannot have Receiving Virtual Currency as empty  when Attempted Transaction Indicator is 'No'"
    And I see warning containing message: "DSTRWRN4011 - 'Financial Inst Number' is not required if 'Disposition Details' is one of 'Purchase of jewellery', 'Purchase precious metals', 'Holding funds' or 'Purchase of precious stones'."
    And I see warning containing message: "DSTRWRN166 - This field cannot have a value and Disposition Details be one of the following 'Purchase jewellery', 'Purchase precious metals', 'Holding funds', 'Purchase of precious stones'."
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Test Address" to text field: "SENDING_VC_ADDRESS"
    And I enter value: "Test Address" to text field: "RECEIVING_VC_ADDRESS"
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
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
    When I click edit first involvement account holder icon button on Disclosure Details Page
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Test Address" to text field: "SENDING_VC_ADDRESS"
    And I enter value: "Test Address" to text field: "RECEIVING_VC_ADDRESS"
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Setting previous values
    When I select value: "Purchase of bank draft" from dropdown list with name: "DISPOSITION_DETAILS"
    And I clear textarea field with name: "SENDING_VC_ADDRESS"
    And I clear textarea field with name: "RECEIVING_VC_ADDRESS"
    And I set previous stored value from scenarioContainer in textfield with name: "ACT_ACCOUNT_NUM" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "FIN_INSTITUTION_NUM" on Disclosure Details Page
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Removing Account Holder / Involvement for the next test
    When I click delete first involvement account holder icon button on Disclosure Details Page
    And I click button with label: "YES"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    And I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    And I logout

    Examples:
      | dispositionDetail           |
      | Purchase of jewellery       |
      | Purchase of precious metals |
      | Purchase of precious stones |

  @CompletingAction_AccNumFinInsEmpty
  Scenario Outline: Auto Populate - Completing Action - Acc Num, Fin ins empty - <dispositionDetail>
     # Unlocking disclosure if needed
    When I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Disclosure and unlock it if it is needed on Lock Manager Page
    # Searching Disclosure
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    And I click on tab with label: "Disclosures - New"
    And I click on edit disclosure action button related to remembered case id on Fintrac STR Home Page
    #And I click on edit disclosure action button related to case id: "C250901340" on Fintrac STR Home Page
    # Transaction Information
    And I click on link with text: "Transaction Information"
    # Edit Transaction
    When I click on link in row: "1" in field " EDIT_IMG_SRC" in section name: "List of Linked Transactions"
    And I click on tab with label: "Completing Action"
    # Edit Starting Action
    And I click on first edit completing action for transaction on Disclosure Details Page
    # Storing current values
    And I store value in text field with name: "ACT_ACCOUNT_NUM" in scenarioContainer on Disclosure Details Page
    And I store value in text field with name: "FIN_INSTITUTION_NUM" in scenarioContainer on Disclosure Details Page
    # Step for avoiding further investigation
    Then I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    # Disposition Details - Sending/ReceivingVC errors.
    And I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN4011 - 'Financial Inst Number' is not required if 'Disposition Details' is one of 'Purchase of jewellery', 'Purchase precious metals', 'Holding funds' or 'Purchase of precious stones'."
    And I see warning containing message: "DSTRWRN166 - This field cannot have a value and Disposition Details be one of the following 'Purchase jewellery', 'Purchase precious metals', 'Holding funds', 'Purchase of precious stones'."
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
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
    When I click edit first involvement account holder icon button on Disclosure Details Page
    And I select first value from dropdown list with name: "ACCOUNT_TYPE"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Disposition Details - Fulfilling Sending/ReceivingVC - DSTRWRN404 - Involvement/Account Holder is mandatory.
    When I select value: "<dispositionDetail>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I clear input text field with name: "ACT_ACCOUNT_NUM"
    And I clear input text field with name: "FIN_INSTITUTION_NUM"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Setting previous values
    When I select value: "Purchase of bank draft" from dropdown list with name: "DISPOSITION_DETAILS"
    And I clear textarea field with name: "SENDING_VC_ADDRESS"
    And I clear textarea field with name: "RECEIVING_VC_ADDRESS"
    And I set previous stored value from scenarioContainer in textfield with name: "ACT_ACCOUNT_NUM" on Disclosure Details Page
    And I set previous stored value from scenarioContainer in textfield with name: "FIN_INSTITUTION_NUM" on Disclosure Details Page
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    # Removing Account Holder / Involvement for the next test
    When I click delete first involvement account holder icon button on Disclosure Details Page
    And I click button with label: "YES"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    And I assert that section "Involvement/Account Holder" is empty on Disclosure Details Page
    And I logout

    Examples:
      | dispositionDetail |
      | Holding funds     |





