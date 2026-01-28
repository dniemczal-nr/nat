@vmupgrade
@c2.9.0.0
@vmnrupgrx-933
@release_c2.9.0.0

Feature: [VMNRUPGRX-5683] - [SAI-INT] NCA Disclosure is mapping incorrect country field for Passports and Identity Cards

  # Step 1.
  Background:
  Given I open NetReveal Environment

  Scenario Outline: [SAI-INT] NCA Disclosure is mapping incorrect country field for Passports and Identity Cards (VMNRUPGRX-5683)
  When I log into NetReveal as "<user>"
  And I am on Main Menu

     # Step 2.
  And I open menu item: "Back Office->Subjects->Customers"
  And I am searching for all customers with type "<customerType>" and category "<customerCategory>"
  And I get first Customer Name on Customers Page
  And I select the first available Customer on Customers Page
  Then I click on link with text: "<screen>"


  # Step 3.

  # Passport
  When I navigate to "Associated Information" tab on Customer Details Page
  And I hove over element with title: "Add Item"
  And I click link with title: "Passport"
  And I enter value: "C23872372323" to text field with Id: "VMEIM_AddPassport_2__EIM_AddPassport_Number_8"
  ########## And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYOFISSUE"
  ########## And I select a random value from the dropdown with id "VMEIM_AddPassport_2__COUNTRYCODE"
  And I select outcome value: "USA" from dropdown list with id: "VMEIM_AddPassport_2__COUNTRYOFISSUE"
  And I select outcome value: "Uganda" from dropdown list with id: "VMEIM_AddPassport_2__COUNTRYCODE"
  And I click element by id: "VMEIM_AddPassport_2EIM_CreateAssociatedInfoStep2_141"
  And I see success containing message: "CFG-20009 - Workflow action completed."

  # Identity Card
  When I navigate to "Associated Information" tab on Customer Details Page
  And I hove over element with title: "Add Item"
  And I click link with title: "Other Identification"
  And I select outcome value: "Identity Cards" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__ID_TYPE"
  And I enter value: "C23343432323" to text field with Id: "VMEIM_AddAssociatedInformationOtherIdent__EIM_OtherIdentIDNumberRW"
  And I select outcome value: "Bahamas" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__ID_ISSUING_COUNTRY"
  And I select outcome value: "Algeria" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__COUNTRYCODE"
  And I click element by id: "VMEIM_AddAssociatedInformationOtherIdentEIM_CreateAssocInfoOtherIdent10"
  And I see success containing message: "CFG-20009 - Workflow action completed."

  # Add a new Passport from Other Identification section
  When I navigate to "Associated Information" tab on Customer Details Page
  And I hove over element with title: "Add Item"
  And I click link with title: "Other Identification"
  And I select outcome value: "Passport" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__ID_TYPE"
  And I enter value: "f2332oo1323" to text field with Id: "VMEIM_AddAssociatedInformationOtherIdent__EIM_OtherIdentIDNumberRW"
  And I select outcome value: "Brazil" from dropdown list with id: "VMEIM_AddAssociatedInformationOtherIdent__ID_ISSUING_COUNTRY"
  And I click element by id: "VMEIM_AddAssociatedInformationOtherIdentEIM_CreateAssocInfoOtherIdent10"
  And I see success containing message: "CFG-20009 - Workflow action completed."

  # Step 4.

  When I navigate to "Cases" tab on Customer Details Page
  And I hove over element with title: "Create a new case on customer"
  And I click element by id: "VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20_spanicon"
  And I hove over Key Actions button
  And I click button with label: "Create NCA Disclosure"
  And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
  And I click button with label: "Confirm"
  And I see success containing message: "CFG-20009 - Workflow action completed."

  # Step 5.
  # In the Party Information section for the main subject, add entities mentioned in Step#3 to the Disclosure

  And I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Passport:') and contains(text(),'VALIDATE')]" is not present
  And I click on element with XPath: "//a[normalize-space(text())='Add Passport']"
  And I click on element with XPath: "//label[@for='allboxId_DISC_VM_Step2_partyinfo']"
  And I click button with label: "Select Checked Records"
  And I see success containing message: "CFG-20009 - Workflow action completed."
  And I click on element with XPath: "//a[normalize-space(text())='Add Identity Card']"
  And I click on element with XPath: "//label[@for='allboxId_DISC_VM_Step2_partyinfo']"
  And I click button with label: "Select Checked Records"
  And I see success containing message: "CFG-20009 - Workflow action completed."

  # Step 6.

  #Observe the country field value displayed for the Passport/Identity Card in the Disclosure and check it with database

  When I click on element with XPath: "//a[@class='node' and contains(text(),'Passport:') and contains(text(),'VALIDATE')]"
  And I assert dropdown "DISC_Disc_EditPassports__COUNTRY" matches country names from the DB reference view
  And I click button with label: "Validate and Save"

  When I click on element with XPath: "//a[@class='node' and contains(text(),'Identity Card:') and contains(text(),'VALIDATE')]"
  And I assert dropdown "DISC_Disc_EditOtherInfo2__COUNTRY" matches country names from the DB reference view
  And I click button with label: "Validate and Save"

  # Uncomment to see the last screen
  # And I wait here for: "2" seconds


    Examples:
      | user         | customerType | customerCategory | screen               |
      | test_lpe_inv | Personal     | Connected Party  | Biographical Summary |