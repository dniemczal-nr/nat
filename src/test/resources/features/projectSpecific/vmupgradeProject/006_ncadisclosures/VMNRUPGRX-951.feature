#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-951 -Dheadless=false

@VMNRUPGRX-951
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-951] - 2 New NCA Disclosure ->2.5.1 Future Specified Activity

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
    Then I assert that I can see any element with the following texts
      | Activity Description |
      | Activity Value       |
      | Activity Date        |
      | Add Destination      |
      | Cancel               |
      | Validate and Save    |
    And I assert that field with id "DISC_step5_FutureActivity__DISC_ActivityDescription" is mandatory
    And I assert that field with id "DISC_step5_FutureActivity__DISC_ActivityValue" is mandatory
    When I enter value: "" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Activity Description is mandatory."
    And I should see message: "CFG-10021 - Activity Value is mandatory."
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Future Specified Activity')]"
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]" is not present
    And I check that text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription" has "2000" characters
    When I select date "-2" days from now for field: "DISC_step5_FutureActivity__DISC_ActivityDate"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5665 - The Activity Date must be in the future."
    When I click on element with XPath: "//*[@id='DISC_step5_FutureActivity__DISC_ActivityDate']"
    And I click button with label: "Today"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5665 - The Activity Date must be in the future."
    When I select date "2" days from now for field: "DISC_step5_FutureActivity__DISC_ActivityDate"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter value: "1.001" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter value: "1.0015" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I see value: "1.002" in field: "DISC_ACTIVITY_VALUE"
    When I enter value: "0.9" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10103 - Activity Value cannot be less than 1."
    When I click button with label: "Add Destination"
    Then I assert that I can see any element with the following texts
      | Account           |
      | Address           |
      | Description       |
      | Cancel            |
      | Validate and Save |
    When I ensure checkbox id "checkbox_DISC_step5_Destination__DISC_Dest_Account" is selected
    And I click button with label: "Cancel"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Account ***VALIDATE***')]" is not present
    When I click on node XPath "//a[contains(@class,'node selected') and contains(text(),'Future Specified Activity')]"
    And I click button with label: "Add Destination"
    And I ensure checkbox id "checkbox_DISC_step5_Destination__DISC_Dest_Account" is selected
    And I click button with label: "Validate and Save"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Account ***VALIDATE***')]"
    When I click on node XPath "//a[contains(@class,'node') and contains(text(),'Destination')]"
    And I ensure checkbox id "checkbox_DISC_step5_Destination__DISC_Dest_Account" is selected
    And I ensure checkbox id "checkbox_DISC_step5_Destination__DISC_Dest_Address" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5677 - Up to one Destination type can be selected if required."
    And I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Address ***VALIDATE***')]" is not present
    When I ensure the checkbox with id "checkbox_DISC_step5_Destination__DISC_Dest_Account" is deselected
    And I ensure the checkbox with id "checkbox_DISC_step5_Destination__DISC_Dest_Address" is deselected
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Address ***VALIDATE***')]" is not present
    And I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Account ***VALIDATE***')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
