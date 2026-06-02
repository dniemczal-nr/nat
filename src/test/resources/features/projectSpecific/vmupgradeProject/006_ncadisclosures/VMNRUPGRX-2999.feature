#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2999 -Dheadless=false

@VMNRUPGRX-2999
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-2999] - Disclosure -> Accounts & Transactions -> Account Details -> As per the Condition (c) , Account number and customer reference number both should be displayed then able to validate but as per del 10 to prepopulate both cannot be validated at once

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if error message appears when trying to validate  account in disclosure without providing mandatory fields
    #Creating case and linking customer and account
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21_spanicon']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click element by id: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I enter value: "%c%" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on element with XPath: "//a[starts-with(@title, 'Select Customer')]"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_AccountsEIM_btnEntities50"
    And I click button with label: "EIM_CaseEntitiesAccountsEIM_CaseEntitiesAccounts_LinkToCase2"
    And I enter value: "%a%" to text field with Id: "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_AccountName"
    And I click button with label: "Search"
    And I click on element with XPath: "//a[starts-with(@title, 'Select Account')]"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click button with label: "DISC_VM_AccTransDISC_Add_Account_12"
    Then I ensure checkbox id "allboxId_DISC_AddAdditionalAccount" is selected
    When I click button with label: "DISC_AddAdditionalAccountDISC_AddAcc_ValidateAndSave2"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Account') and contains(text(),'VALIDATE')]"
    Then I assert that I can see any element with the following texts
      | Account Details |
    When I enter value: "" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccName"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "WRN5800 - One of the following combinations of fields must be provided"
    And I should see message: "a) The account holder name, the financial institution name, the UK bank account number and the UK bank sort code; or"
    And I should see message: "b) The account holder name, the financial institution name and the customer reference number."
    And I logout

    Examples:
      | user  |
      | admin |
