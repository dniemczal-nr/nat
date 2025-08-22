#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-1091 -Dheadless=false

@VMNRUPGRX-1091
@ncadisclosures_regression
@full_regression

Feature: [VMNRUPGRX-1091] - Addresses are not mandatory for a Main Party or other party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on DAML Case
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21_spanicon']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click button with label: "Link Customer To Case"
    And I enter value: "ST01_CYB05_TC01_CUS01_REF" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click button with label: "Select Customer: Select:Joe lee Jones"
    Then I click button with label: "Link Customer To Case"
    And I enter value: "ST01_CYB065_TC01_CUS01_REF" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click button with label: "Select Customer: Select:Joe lee Jones"
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Main Party') and contains(text(),'VALIDATE')]"
    And I click button with label: "Validate and Save"
    And I do not see link with text: "Addresses ***VALIDATE***"
    And I click element by text: "Add Additional Subjects"
    And I click on checkbox with name: "allbox"
    And I click element by text: "Select Checked Subjects"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Other Party') and contains(text(),'VALIDATE')]"
    And I click button with label: "Validate and Save"
    And I do not see link with text: "Addresses ***VALIDATE***"
    And I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click on checkbox with name: "allbox"
    And I click element by text: "Select Checked Address"
    And I see link with text: "Addresses ***VALIDATE***"
    And I see link with text: "9 Eden Gate Priory Delgany Wicklow 555000 ***VALIDATE***"
    And I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click on checkbox with name: "allbox"
    And I click element by text: "Select Checked Address"
    And I see link with text: "Addresses ***VALIDATE***"
    And I see link with text: "9 Eden Gate Priory Delgany Wicklow 555000 ***VALIDATE***"
    And I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on checkbox with name: "checkedRow3833"
    And I click element by text: "Select Checked Address"
    Then I click button with label: "Validate All"
    Then I should see message: "WNCA3070 - Step 2 Other Party: Address Country Code is Mandatory"
    And I click on element with XPath: "//a[normalize-space()='9 Eden Gate Priory Delgany Wicklow 555000 ***VALIDATE***']"
    And I select value: "Aruba" from dropdown list with name: "COUNTRY_CODE"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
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
    And I click on element with XPath: "//*[contains(text(),'Other Party')]/following::a[contains(text(),'Addresses')][1]"
    And I click on checkbox with name: "checkedRow3833"
    And I click element by text: "Select Checked Address"
    Then I click button with label: "Validate All"
    And I assert that I can see any element with text "No"
    And I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click on checkbox with name: "checkedRow3833"
    And I click element by text: "Select Checked Address"
    Then I click button with label: "Validate All"
    And I assert that I can see any element with text "Yes"
    And I click on element with XPath: "//a[normalize-space()='9 Eden Gate Priory Delgany Wicklow 555000 ***VALIDATE***']"
    And I select value: "Aruba" from dropdown list with name: "COUNTRY_CODE"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I assert that I can see any element with text "No"
    Then I click button with label: "Send for Approval"
    And I click on element with XPath: "//*[normalize-space(text())='Edit']"
    And I click button with label: "Approve"
    And I click on element with XPath: "//*[normalize-space(text())='Send File']"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click on element with XPath: "//*[normalize-space(text())='Update DAML Response']"
    And I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I logout
    Examples:
      | user  |
      #| test_lpe_risksysmgr |
      | test_live_supr      |
      #| test_live_mgr       |
