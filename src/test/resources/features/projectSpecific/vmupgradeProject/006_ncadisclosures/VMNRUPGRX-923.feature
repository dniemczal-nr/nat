#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-923" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-923
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-923] - 2 New NCA Disclosure ->2.2.8.2.Information Types: Passports;

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 2: Passports
    When I log into NetReveal as "<user>"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='P' |
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter remembered customer id value into field with id "VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Associated Information"
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassportItemEIM_AssocInfo_AddInfoItem6']"
    And I enter value: "Passport - AB - NAT Testing" to text field with Id: "VMEIM_AddPassport_2__EIM_AddPassport_Number_8"
    And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYOFISSUE"
    And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYCODE"
    And I click element by id: "VMEIM_AddPassport_2EIM_CreateAssociatedInfoStep2_141"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassportItemEIM_AssocInfo_AddInfoItem6']"
    And I enter value: "Passport1 - AB - NAT Testing" to text field with Id: "VMEIM_AddPassport_2__EIM_AddPassport_Number_8"
    And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYOFISSUE"
    And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYCODE"
    And I click element by id: "VMEIM_AddPassport_2EIM_CreateAssociatedInfoStep2_141"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassportItemEIM_AssocInfo_AddInfoItem6']"
    And I enter value: "Passport2 - AB - NAT Testing" to text field with Id: "VMEIM_AddPassport_2__EIM_AddPassport_Number_8"
    And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYOFISSUE"
    And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYCODE"
    And I click element by id: "VMEIM_AddPassport_2EIM_CreateAssociatedInfoStep2_141"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassportItemEIM_AssocInfo_AddInfoItem6']"
    And I enter value: "Passport3 - AB - NAT Testing" to text field with Id: "VMEIM_AddPassport_2__EIM_AddPassport_Number_8"
    And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYOFISSUE"
    And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYCODE"
    And I click element by id: "VMEIM_AddPassport_2EIM_CreateAssociatedInfoStep2_141"
    And I wait for end of the processing
    And I click on tab with label: "Cases"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20']"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
    Then I assert that I can see any element with the following texts
      | Party Info List        |
      | Other Info For:        |
      | Information Type:      |
      | ID                     |
      | Information Value      |
      | Cancel                 |
      | Select Checked Records |
    When I click on element with XPath: "//label[@for='allboxId_DISC_VM_Step2_partyinfo']"
    And I click button with label: "Cancel"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Passport:') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
    And I click button with label: "Select Checked Records"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Passport:') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow0']"
    And I click button with label: "Select Checked Records"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Passport:')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow1']"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Passport:')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
    And I ensure the checkbox with id "checkedRow3834_listrow0" is deselected
    And I click button with label: "Select Checked Records"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Passport:') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow0']"
    And I click button with label: "Select Checked Records"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Passport:')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
    And I click on element with XPath: "//label[@for='allboxId_DISC_VM_Step2_partyinfo']"
    And I click button with label: "Select Checked Records"
    Then I see warning containing message: "WRN5615 - Maximum of 3 Passports Permitted"
    When I click on element with XPath: "//a[@class='node' and contains(text(),'Passport:') and contains(text(),'VALIDATE')]"
    Then I assert that I can see any element with the following texts
      | Other Info For:        |
      | Information Type       |
      | Passport Number        |
      | Country of Nationality |
      | Further Information    |
      | Cancel                 |
      | Validate and Save      |
    And I assert that field with id "DISC_Disc_EditPassports__DISC_Disc_PassportNumber" is mandatory
    And I assert that field with id "DISC_Disc_EditPassports__COUNTRY" is mandatory
    When I enter value: "" to text field with Id: "DISC_Disc_EditPassports__DISC_Disc_PassportNumber"
    And I select first value from dropdown list with id: "DISC_Disc_EditPassports__COUNTRY"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Country of Nationality is mandatory."
    And I should see message: "CFG-10021 - Passport Number is mandatory."
    And I assert dropdown "DISC_Disc_EditPassports__COUNTRY" matches country names from the DB reference view
    When I enter value: "testtesttesttesttesttesttesttesttesttetest123" to text field with Id: "DISC_Disc_EditPassports__DISC_Disc_PassportNumber"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "DISC_Disc_EditPassports__DISC_Disc_Further_Info"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10027 - Passport Number exceeds maximum length of 30."
    And I should see message: "CFG-10027 - Further Information exceeds maximum length of 200."
    When I enter value: "testtesttesttesttesttesttestte" to text field with Id: "DISC_Disc_EditPassports__DISC_Disc_PassportNumber"
    And I enter value: "sttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttettesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "DISC_Disc_EditPassports__DISC_Disc_Further_Info"
    And I select a random value from the dropdown with id "DISC_Disc_EditPassports__COUNTRY"
    And I click button with label: "Validate and Save"
    Then I check that text field with Id: "DISC_Disc_EditPassports__DISC_Disc_PassportNumber" has "30" characters
    And I check that text field with Id: "DISC_Disc_EditPassports__DISC_Disc_Further_Info" has "200" characters
    And I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Passport:') and contains(text(),'VALIDATE')]" is not present
    When I select value: "United Kingdom" from dropdown list with name: "COUNTRY"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "WRN5636 - Invalid Passport Number must be 9 numerical digits"
    When I enter value: "012345678" to text field with Id: "DISC_Disc_EditPassports__DISC_Disc_PassportNumber"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Passport:') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
