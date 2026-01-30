#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5682" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5682
@2.9_regression
@ncadisclosures_regression2
@full_regression

Feature: [VMNRUPGRX-5683] - [SAI-INT] NCA Disclosure is mapping incorrect country field for Passports and Identity Cards

  Background:
    Given I open NetReveal Environment

  Scenario Outline: [SAI-INT] NCA Disclosure is mapping incorrect country field for Passports and Identity Cards (VMNRUPGRX-5683)
    When I log into NetReveal as "<user>"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='P' ORDER BY CUSTOMER_SOURCE_REF_ID DESC |
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter remembered customer id value into field with id "VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Associated Information"
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassportItemEIM_AssocInfo_AddInfoItem6']"
    And I enter value: "AB - NAT Testing" to text field with Id: "VMEIM_AddPassport_2__EIM_AddPassport_Number_8"
    And I select outcome value: "USA" from dropdown list with id: "VMEIM_AddPassport_2__COUNTRYOFISSUE"
    And I select outcome value: "Uganda" from dropdown list with id: "VMEIM_AddPassport_2__COUNTRYCODE"
    And I remember value at "//*[@id='VMEIM_AddPassport_2__COUNTRYCODE']" and store it as "PassportCountry1"
    And I click element by id: "VMEIM_AddPassport_2EIM_CreateAssociatedInfoStep2_141"
    And I wait for end of the processing
    And I hove over element with title: "Add Item"
    And I click link with title: "Other Identification"
    And I select outcome value: "Identity Cards" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__ID_TYPE"
    And I enter value: "Identity Card - AB - NAT Testing" to text field with Id: "VMEIM_AddAssociatedInformationOtherIdent__EIM_OtherIdentIDNumberRW"
    And I select outcome value: "Bahamas" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__ID_ISSUING_COUNTRY"
    And I select outcome value: "Algeria" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__COUNTRYCODE"
    And I remember value at "//*[@id='VMEIM_AddAssociatedInformationOtherIdent__COUNTRYCODE']" and store it as "IdentityCardCountry1"
    And I click element by id: "VMEIM_AddAssociatedInformationOtherIdentEIM_CreateAssocInfoOtherIdent10"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddOtherIdnetItemEIM_AssocInfo_AddInfoItem20']"
    And I select outcome value: "Passport" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__ID_TYPE"
    And I enter value: "AB - NAT Testing2" to text field with Id: "VMEIM_AddAssociatedInformationOtherIdent__EIM_OtherIdentIDNumberRW"
    And I select outcome value: "Brazil" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__ID_ISSUING_COUNTRY"
    And I select outcome value: "Bolivia" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__COUNTRYCODE"
    And I remember value at "//*[@id='VMEIM_AddAssociatedInformationOtherIdent__COUNTRYCODE']" and store it as "PassportCountry2"
    And I click element by id: "VMEIM_AddAssociatedInformationOtherIdentEIM_CreateAssocInfoOtherIdent10"
    And I wait for end of the processing
    And I click on tab with label: "Cases"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20']"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
    And I wait for end of the processing
    And I click on element with XPath: "//tr[td[normalize-space()='AB - NAT Tes']]//label"
    And I click on element with XPath: "//tr[td[normalize-space()='AB - NAT Testing2']]//label"
    And I click button with label: "Select Checked Records"
    And I click on element with XPath: "//a[normalize-space(text())='Add Identity Card']"
    And I click on element with XPath: "//tr[td[normalize-space()='Identity Card - AB - NAT']]//label"
    And I click button with label: "Select Checked Records"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Passport: AB - NAT Tes') and contains(text(),'***VALIDATE***')]"
    And I remember value at "//*[@id='DISC_Disc_EditPassports__COUNTRY']" and store it as "PassportCountry3"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Passport: AB - NAT Testing2') and contains(text(),'***VALIDATE***')]"
    And I remember value at "//*[@id='DISC_Disc_EditPassports__COUNTRY']" and store it as "PassportCountry4"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Identity Card: Identity Card - AB - NAT') and contains(text(),'***VALIDATE***')]"
    And I remember value at "//*[@id='DISC_Disc_EditOtherInfo2__COUNTRY']" and store it as "IdentityCardCountry2"
    Then I compare scenario variable "PassportCountry1" with scenario variable "PassportCountry3"
    And I compare scenario variable "PassportCountry2" with scenario variable "PassportCountry4"
    And I compare scenario variable "IdentityCardCountry1" with scenario variable "IdentityCardCountry2"
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |