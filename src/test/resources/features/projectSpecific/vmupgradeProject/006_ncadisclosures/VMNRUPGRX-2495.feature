#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-886 -Dheadless=false

@VMNRUPGRX-2495
@ncadisclosures_regression
@full_regression
  @zn_testing

Feature: [VMNRUPGRX-2495] - Group Work -> All Disclosure -> Enter the Subject I'd of the customer -> Click on search button -> Error message is displayed

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on DAML Case
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21_spanicon']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click button with label: "Link Customer To Case"
    And I enter value: "ST01_20160116_SEGTEST_DEFAULT_CUS01_REF" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click button with label: "Select Customer: Select:trish lee Jones"
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    When I click on element with XPath: "//div[contains(@id,'RepDetailsAndReason')]//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(text(),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[contains(@id,'RepDetailsAndReason')]//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space()='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Main Party') and contains(text(),'VALIDATE')]"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Defence') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - ZN" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - ZN" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - ZN" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    #And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I click on element with XPath: "//*[normalize-space(text())='Edit']"
    And I click button with label: "Approve"
    And I click on element with XPath: "//*[normalize-space(text())='Send File']"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click on element with XPath: "//*[normalize-space(text())='Update DAML Response']"
    And I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
      | Subject ID        | ST01_20160116_SEGTEST_DEFAULT_CUS01_REF |
    And I select the first available case to view on All Disclosures Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "ST01_20160116_SEGTEST_DEFAULT_CUS01_REF-ST01_20160116_SEGTEST_DEFAULT_CUS01_REF-ST01_20160116_SEGTEST_DEFAULT_CUS01_REF" to text field: "SEARCH_SUBJECT_ID"
    And I click button with label: "Search"
    Then I should see message: "CFG-10059 - There were validation errors, see below. CFG-10027 - Subject ID exceeds maximum length of 100."
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "" to text field: "SEARCH_SUBJECT_ID"
    And I enter value: "ACC-17-20011113" to text field: "TIN_ACCOUNT_KEY_SEARCH"
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    Then I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "ACC-17-20011113-ACC-17-20011113-ACC-17-20011113" to text field: "TIN_ACCOUNT_KEY_SEARCH"
    And I click button with label: "Search"
    Then I should see message: "CFG-10059 - There were validation errors, see below. CFG-10027 - Account ID exceeds maximum length of 40."
    And I logout
    Examples:
      | user  |
      | test_lpe_risksysmgr |
      | test_live_supr      |
      | test_live_mgr       |