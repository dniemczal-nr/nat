#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-954" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-954
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-954] 2 New NCA Disclosure ->2.5.6 Criminal or Terrorist Property

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create and checking NCA Disclosure behaviour with Defence Requested
    When I log into NetReveal as "<user>"
    And I wait here for: "3" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    Then I assert that I can see any element with the following ids
      | DISC_step5_Property__DISC_PropertyDesc     |
      | DISC_step5_Property__DISC_PropertyValue    |
      | DISC_step5_Property__DISC_CURRENCY         |
      | cancel                                     |
      | DISC_step5_PropertyDISC_Property_Validate1 |
    And I assert that field with id "DISC_step5_Property__DISC_PropertyDesc" is mandatory
    And I assert that field with id "DISC_step5_Property__DISC_PropertyValue" is mandatory
    And I assert that field with id "DISC_step5_Property__DISC_CURRENCY" is mandatory
    When I click button with label: "Validate and Save"
    Then I should see message: "CFG-10021 - Currency is mandatory."
    And I should see message: "CFG-10021 - Property Description is mandatory."
    And I should see message: "CFG-10021 - Property Value is mandatory."
    And I assert that I can see any element with the following texts
      | Criminal or Terrorist Property ***VALIDATE*** |
    And I assert that all values in dropdown field "DISC_step5_Property__DISC_CURRENCY" are among the following values
      | ADP |
      | AED |
      | AFA |
      | ALL |
      | AMD |
      | ANG |
      | AOA |
      | AOR |
      | ARS |
      | ATS |
      | AUD |
      | AWG |
      | AZM |
      | BAM |
      | BBD |
      | BDT |
      | BEF |
      | BGL |
      | BHD |
      | BIF |
      | BMD |
      | BND |
      | BOB |
      | BOV |
      | BRL |
      | BSD |
      | BTN |
      | BWP |
      | BYB |
      | BZD |
      | CAD |
      | CHF |
      | CLF |
      | CLP |
      | CNY |
      | COP |
      | CRC |
      | CUP |
      | CVE |
      | CYP |
      | CZK |
      | DEM |
      | DJF |
      | DKK |
      | DOP |
      | DZD |
      | ECS |
      | ECV |
      | EEK |
      | EGP |
      | ERN |
      | ESP |
      | ETB |
      | EUR |
      | FIM |
      | FJD |
      | FKP |
      | FRF |
      | GBP |
      | GEL |
      | GHC |
      | GIP |
      | GMD |
      | GNF |
      | GRD |
      | GTQ |
      | GWP |
      | GYD |
      | HKD |
      | HNL |
      | HRK |
      | HTG |
      | HUF |
      | IDR |
      | IEP |
      | ILS |
      | INR |
      | IQD |
      | IRR |
      | ISK |
      | ITL |
      | JMD |
      | JOD |
      | JPY |
      | KES |
      | KGS |
      | KHR |
      | KMF |
      | KPW |
      | KRW |
      | KWD |
      | KYD |
      | LAK |
      | LBP |
      | LKR |
      | LRD |
      | LSL |
      | LTL |
      | LUF |
      | LVL |
      | LYD |
      | MAD |
      | MDL |
      | MGF |
      | MKD |
      | MMK |
      | MNT |
      | MOP |
      | MRO |
      | MTL |
      | MUR |
      | MVR |
      | MWK |
      | MXN |
      | MXV |
      | MYR |
      | MZM |
      | NAD |
      | NGN |
      | NIO |
      | NLG |
      | NOK |
      | NPR |
      | NZD |
      | OMR |
      | PAB |
      | PEN |
      | PGK |
      | PHP |
      | PKR |
      | PLN |
      | PTE |
      | PYG |
      | QAR |
      | ROL |
      | RUB |
      | RWF |
      | SAR |
      | SBD |
      | SCR |
      | SDD |
      | SEK |
      | SGD |
      | SHP |
      | SIT |
      | SKK |
      | SLL |
      | SOS |
      | SRG |
      | STD |
      | SVC |
      | SYP |
      | SZL |
      | THB |
      | TJR |
      | TMM |
      | TND |
      | TOP |
      | TPE |
      | TRL |
      | TTD |
      | TWD |
      | TZS |
      | UAH |
      | UGX |
      | USD |
      | USN |
      | UYU |
      | UZS |
      | VEB |
      | VND |
      | VUV |
      | WST |
      | XAF |
      | XAG |
      | XAU |
      | XBA |
      | XBB |
      | XBC |
      | XBD |
      | XCD |
      | XDR |
      | XEU |
      | XFO |
      | XFU |
      | XOF |
      | XOP |
      | XPD |
      | XPF |
      | XPT |
      | XXX |
      | YER |
      | YUM |
      | ZAR |
      | ZMK |
      | ZRN |
      | ZWD |
      | RSD |
    When I enter random text with size 2000 to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select value: "USD" from dropdown list with name: "DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | Criminal or Terrorist Property ***VALIDATE*** |
    When I click on element with XPath: "//a[@class='node selected' and contains(text(),'Criminal or Terrorist Property')]"
    And I enter value: "1.001" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[@class='node selected' and contains(text(),'Criminal or Terrorist Property')]"
    And I enter value: "1.000001" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[@class='node selected' and contains(text(),'Criminal or Terrorist Property')]"
    Then I assert that value in the element with id "DISC_step5_Property__DISC_PropertyValue" equals: "1"
    #10
    When I click on element with XPath: "//a[@class='node selected' and contains(text(),'Criminal or Terrorist Property')]"
    And I enter value: "0.1" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10103 - Property Value cannot be less than 1."
    When I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | DISC_ValidatingAndSubmittingFormtab |
    #12
    When I click on element with XPath: "//a[@class='node selected' and contains(text(),'Criminal or Terrorist Property')]"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #13
    When I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property')]"
    And I click button with label: "DISC_step5_PropertyDISC_Property_Delete1"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #1
    When I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
        #2
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #3
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #4
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #5
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #6
    When I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #7
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #8
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #9
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #10
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test10" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #11
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test11" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #12
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test12" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #13
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test13" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #14
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test14" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #15
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test15" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #16
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test16" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #17
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test17" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #18
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test18" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    #19
    And I click button with label: "Add Criminal or Terrorist Property"
    And I enter value: "test19" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click button with label: "Add Criminal or Terrorist Property"
    Then I should see message: "WRN5655 - It is not possible to add more than 20 Criminal or Terrorist Property entries."
    And I logout
    And I wait here for: "3" seconds


    Examples:
      | user          |
      | test_lpe_mgr  |
      | test_lpe_inv  |
      | test_lpe_supr |
