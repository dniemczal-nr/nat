#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-952 -Dheadless=false

@VMNRUPGRX-952
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-952] - 2 New NCA Disclosure ->2.5.3 Account

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Accounts Details screen at Disclosure
    When I log into NetReveal as "<user>"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='C' |
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on node XPath "//a[contains(@class,'node') and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I click button with label: "Add Destination"
    And I ensure checkbox id "checkbox_DISC_step5_Destination__DISC_Dest_Account" is selected
    And I click button with label: "Cancel"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Account ***VALIDATE***')]" is not present
    When I click on node XPath "//a[contains(@class,'node') and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I click button with label: "Add Destination"
    And I ensure checkbox id "checkbox_DISC_step5_Destination__DISC_Dest_Account" is selected
    And I click button with label: "Validate and Save"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Account ***VALIDATE***')]"
    When I click on node XPath "//a[contains(@class,'node') and contains(text(),'Account ***VALIDATE***')]"
    Then I assert that I can see any element with the following texts
      | Hint                                   |
      | Financial Insitution Name              |
      | Account Name                           |
      | Account Number                         |
      | Customer Reference Number              |
      | Other Account Reference                |
      | Sort Code                              |
      | Building Society Roll Number           |
      | International Account (Non-UK Account) |
      | IBAN                                   |
      | BIC                                    |
      | Cancel                                 |
      | Validate and Save                      |
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_FinancialInstName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_AccountName"
    And I enter value: "testtesttesttesttesttest22sttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_CustRefNumber"
    And I enter value: "testtesttesttesttesttest23sttesttesttesttesttesttetesttesttesttesttesttesttesttes3testtesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_OtherAccRef"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_BuildingSocRollNum"
    And I click button with label: "Validate and Save"
    And I click on node XPath "//a[contains(@class,'node selected') and contains(text(),'Account')]"
    And I check that text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_FinancialInstName" has "160" characters
    And I check that text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_AccountName" has "160" characters
    And I check that text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_CustRefNumber" has "50" characters
    And I check that text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_OtherAccRef" has "50" characters
    And I check that text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_BuildingSocRollNum" has "18" characters
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Account') and contains(text(),'VALIDATE')]" is not present
    When I click on node XPath "//a[contains(@class,'node selected') and contains(text(),'Account')]"
    And I enter value: "testtesttesttesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_AccountNumber"
    And I enter value: "testtesttesttesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_SortCode"
    And I enter value: "testtesttesttesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_IBAN"
    And I enter value: "testtesttesttesttesttest22" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_BIC"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5658 - Invalid Account Number"
    And I should see message: "WRN5645 - Invalid IBAN format please move to Other Account Reference field."
    And I should see message: "WRN5641 - Invalid Sort Code"
    And I should see message: "WRN5646 - Invalid Bank Identifier Code format"
    When I enter value: "12345678" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_AccountNumber"
    And I enter value: "22-33-44" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_SortCode"
    And I enter value: "AB1241251251521" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_IBAN"
    And I enter value: "ASD12342" to text field with Id: "VMDISC_step5_DestinationAccount__VMDISC_BIC"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Account') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
