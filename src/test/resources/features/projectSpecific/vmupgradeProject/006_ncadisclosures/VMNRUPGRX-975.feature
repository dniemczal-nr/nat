#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-975 -Dheadless=false

@VMNRUPGRX-975
@ncadisclosures_regression
@full_regression
@zn_testing

Feature: [VMNRUPGRX-975] - Subject Section -> 2.2.7 Edit Address details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Case and Disclosure on DAML Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "VMNRUPGRX-975" to text field: "CASE_NAME"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I click button with label: "Continue"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML__VM_AML_REPORTING_SEGMENT"
    And I enter value: "12/12/2035" to text field with Id: "VMAML__CreateCaseStep2_v32_DAML__AML__DueDate_Edit_v32_DAML"
    And I click button with label: "Save"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click button with label: "Link Customer To Case"
    And I enter value: "NB_hCY_160" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click button with label: "Select Customer: Select:Ka Sang Shum"
    And I click element by id: "VMEIM_OtherAssociatedPartiestab"
    And I click button with label: "Link another Associated Party"
    And I enter value: "AP%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click element by text: "Search"
    And I click button with label: "Select Associated Party: Select:AP personal"
    And I click button with label: "Name: AP personal"
    And I click element by id: "VMEIM_AssocInfo_TreeViewtab"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click element by id: "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects_AssociatedCustomersEIM_CaseFraudSubjects0_spanicon"
    And I click button with label: "Name: Ka Sang Shum"
    And I click element by id: "VMEIM_AssocInfo_TreeViewtab"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click element by id: "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_1687_button100"
    And I click button with label: "Case Details"
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select value: "Ka Sang Shum" from dropdown list with name: "MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I assert that I can see any element with text "Main Party ***VALIDATE***"
    And I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click on checkbox with name: "checkedRow3833"
    Then I assert that I can see any element with the following texts
      | BuildingNumber/Name |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | Town/City |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Postal Code |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Valid From |
    And I assert that I can see any element with the following texts
      | Valid To |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Select Checked Address |
    Then I click button with label: "Cancel"
    And I should not see any error message
    Then I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    Then I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click on checkbox with name: "checkedRow3833"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Address"
    Then I should see message: "WRN5592 - Maximum of 10 addresses can be selected"
    Then I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click element by id: "EIM_buttonSection_14EIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0_spanicon"
    And I remember value at "//table[@id='DISC_VM_CaseDiscContent_listTable']//tr[1]/td[2]" and store it as "disclosureID"
    Then I click on element with XPath: "//a[normalize-space()='Edit']"
    And I click on element with XPath: "//a[normalize-space()='VMNRUPGRX-975 San Diego AF ***VALIDATE***']"
    Then I assert that I can see any element with the following texts
      | Address For |
    And I assert that I can see any element with the following texts
      | Current Address |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | Town or City |
    And I assert that I can see any element with the following texts
      | Address Type |
    And I assert that I can see any element with the following texts
      | Building Number or Name |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Validate and Save |
    Then I assert that field with id "DISC_step2_EditAddressDetails__CURRENT_ADDRESS" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_Street" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_PostCode" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__ADDRESS_TYPE" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_BuildingNumberName" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__COUNTRY_CODE" is mandatory
    Then I enter value: "" to text field: "STREET"
    And I enter value: "" to text field: "POSTCODE"
    And I enter value: "" to text field: "BUILDINGNUMBERNAME"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below. CFG-10021 - Building Number or Name is mandatory. CFG-10021 - Street is mandatory. CFG-10021 - Post Code is mandatory."
    And I click button with label: "Cancel"
    Then I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on element with XPath: "//a[normalize-space()='VMNRUPGRX-975 San Diego AF ***VALIDATE***']"
    And I click element by id: "DISC_step2_EditAddressDetails__CURRENT_ADDRESS"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Y     | CURRENT_ADDRESS     |
      | N     | CURRENT_ADDRESS     |
      | U     | CURRENT_ADDRESS     |
    And I click element by id: "DISC_step2_EditAddressDetails__ADDRESS_TYPE"
    Then I see following values in dropdown field
      | VALUE         | DROPDOWN FIELD NAME |
      | Accommodation | ADDRESS_TYPE        |
      | Home          | ADDRESS_TYPE        |
      | Other         | ADDRESS_TYPE        |
      | Registered    | ADDRESS_TYPE        |
      | Trading       | ADDRESS_TYPE        |
      | Unknown       | ADDRESS_TYPE        |
    Then I enter value: "12345678901234567890123456789012345678901234567890" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań!" to text field: "TOWNCITY"
    And I enter value: "12345678901234567890" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456789" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań*" to text field: "TOWNCITY"
    And I enter value: "01234567890123456789" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456700" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "DISTRICT"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "STREET"
    And I enter value: "1Stolica Wielkiego Księstwa Poznańskiego to Poznań" to text field: "TOWNCITY"
    And I enter value: "01234567890123456780" to text field: "POSTCODE"
    And I click button with label: "Cancel"
    Then I should not see any error message
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I click button with label: "Add Additional Subjects"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Subjects"
    And I assert that I can see any element with text "Other Party ***VALIDATE***"
    And I click on element with XPath: "(//div[@id='treeDivId_3835']//a[normalize-space(text())='Addresses'])[2]"
    And I click on checkbox with name: "checkedRow3833"
    Then I assert that I can see any element with the following texts
      | BuildingNumber/Name |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | Town/City |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Postal Code |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Valid From |
    And I assert that I can see any element with the following texts
      | Valid To |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Select Checked Address |
    Then I click button with label: "Cancel"
    And I should not see any error message
    Then I click on element with XPath: "(//div[@id='treeDivId_3835']//a[normalize-space(text())='Addresses'])[2]"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    Then I click on element with XPath: "(//div[@id='treeDivId_3835']//a[normalize-space(text())='Addresses'])[2]"
    And I click on checkbox with name: "checkedRow3833"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Address"
    Then I should see message: "WRN5592 - Maximum of 10 addresses can be selected"
    Then I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click element by id: "EIM_buttonSection_14EIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0_spanicon"
    And I remember value at "//table[@id='DISC_VM_CaseDiscContent_listTable']//tr[1]/td[2]" and store it as "disclosureID"
    Then I click on element with XPath: "//a[normalize-space()='Edit']"
    And I click on element with XPath: "//a[normalize-space()='VMNRUPGRX-975 AF ***VALIDATE***']"
    Then I assert that I can see any element with the following texts
      | Address For |
    And I assert that I can see any element with the following texts
      | Current Address |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | Town or City |
    And I assert that I can see any element with the following texts
      | Address Type |
    And I assert that I can see any element with the following texts
      | Building Number or Name |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Validate and Save |
    Then I assert that field with id "DISC_step2_EditAddressDetails__CURRENT_ADDRESS" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_Street" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_PostCode" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__ADDRESS_TYPE" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_BuildingNumberName" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__COUNTRY_CODE" is mandatory
    Then I enter value: "" to text field: "STREET"
    And I enter value: "" to text field: "POSTCODE"
    And I enter value: "" to text field: "BUILDINGNUMBERNAME"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below. CFG-10021 - Building Number or Name is mandatory. CFG-10021 - Street is mandatory. CFG-10021 - Post Code is mandatory."
    And I click button with label: "Cancel"
    Then I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on element with XPath: "//a[normalize-space()='VMNRUPGRX-975 New York pAF ***VALIDATE***']"
    And I click element by id: "DISC_step2_EditAddressDetails__CURRENT_ADDRESS"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Y     | CURRENT_ADDRESS     |
      | N     | CURRENT_ADDRESS     |
      | U     | CURRENT_ADDRESS     |
    And I click element by id: "DISC_step2_EditAddressDetails__ADDRESS_TYPE"
    Then I see following values in dropdown field
      | VALUE         | DROPDOWN FIELD NAME |
      | Accommodation | ADDRESS_TYPE        |
      | Home          | ADDRESS_TYPE        |
      | Other         | ADDRESS_TYPE        |
      | Registered    | ADDRESS_TYPE        |
      | Trading       | ADDRESS_TYPE        |
      | Unknown       | ADDRESS_TYPE        |
    Then I enter value: "12345678901234567890123456789012345678901234567890" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań!" to text field: "TOWNCITY"
    And I enter value: "12345678901234567890" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456789" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań*" to text field: "TOWNCITY"
    And I enter value: "01234567890123456789" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456700" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "DISTRICT"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "STREET"
    And I enter value: "1Stolica Wielkiego Księstwa Poznańskiego to Poznań" to text field: "TOWNCITY"
    And I enter value: "01234567890123456780" to text field: "POSTCODE"
    And I click button with label: "Cancel"
    Then I should not see any error message
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "VMNRUPGRX-975" to text field: "CASE_NAME"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I click button with label: "Continue"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML__VM_AML_REPORTING_SEGMENT"
    And I enter value: "12/12/2035" to text field with Id: "VMAML__CreateCaseStep2_v32_DAML__AML__DueDate_Edit_v32_DAML"
    And I click button with label: "Save"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click button with label: "Link Customer To Case"
    And I enter value: "CUST-REF-JC-ID-20160412-C1" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click button with label: "Select Customer: Select:ARMED ISLAMIC GROUP"
    And I click element by id: "VMEIM_OtherAssociatedPartiestab"
    And I click button with label: "Link another Associated Party"
    And I enter value: "CORP%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click element by text: "Search"
    And I click button with label: "Select Associated Party: Select:corp AP"
    And I click button with label: "Name: corp AP"
    And I click element by id: "VMEIM_AssocInfo_TreeViewtab"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "New York" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click element by id: "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects_AssociatedCustomersEIM_CaseFraudSubjects0_spanicon"
    And I click button with label: "Name: ARMED ISLAMIC GROUP"
    And I click element by id: "VMEIM_AssocInfo_TreeViewtab"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click on element with XPath: "//a[normalize-space()='Add Item']"
    And I click element by id: "VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddAddressItemEIM_AssocInfo_AddInfoItem1"
    And I enter value: "VMNRUPGRX-975" to text field with Id: "EIM_NewAssociatedInformationAddress_2__EIM_AddAddress_line_8"
    And I enter value: "San Diego" to text field: "CITY"
    And I click element by id: "EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21"
    And I click element by id: "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_1687_button100"
    And I click button with label: "Case Details"
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select value: "ARMED ISLAMIC GROUP" from dropdown list with name: "MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I assert that I can see any element with text "Main Party ***VALIDATE***"
    And I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click on checkbox with name: "checkedRow3833"
    Then I assert that I can see any element with the following texts
      | BuildingNumber/Name |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | Town/City |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Postal Code |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Valid From |
    And I assert that I can see any element with the following texts
      | Valid To |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Select Checked Address |
    Then I click button with label: "Cancel"
    And I should not see any error message
    Then I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    Then I click on element with XPath: "//a[normalize-space()='Addresses']"
    And I click on checkbox with name: "checkedRow3833"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Address"
    Then I should see message: "WRN5592 - Maximum of 10 addresses can be selected"
    Then I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click element by id: "EIM_buttonSection_14EIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_spanicon"
    And I wait here for: "3" seconds
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0_spanicon"
    And I remember value at "//table[@id='DISC_VM_CaseDiscContent_listTable']//tr[1]/td[2]" and store it as "disclosureID"
    Then I click on element with XPath: "//a[normalize-space()='Edit']"
    And I click on element with XPath: "//a[normalize-space()='VMNRUPGRX-975 San Diego AF ***VALIDATE***']"
    Then I assert that I can see any element with the following texts
      | Address For |
    And I assert that I can see any element with the following texts
      | Current Address |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | Town or City |
    And I assert that I can see any element with the following texts
      | Address Type |
    And I assert that I can see any element with the following texts
      | Building Number or Name |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Validate and Save |
    Then I assert that field with id "DISC_step2_EditAddressDetails__CURRENT_ADDRESS" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_Street" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_PostCode" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__ADDRESS_TYPE" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_BuildingNumberName" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__COUNTRY_CODE" is mandatory
    Then I enter value: "" to text field: "STREET"
    And I enter value: "" to text field: "POSTCODE"
    And I enter value: "" to text field: "BUILDINGNUMBERNAME"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below. CFG-10021 - Building Number or Name is mandatory. CFG-10021 - Street is mandatory. CFG-10021 - Post Code is mandatory."
    And I click button with label: "Cancel"
    Then I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on element with XPath: "//a[normalize-space()='VMNRUPGRX-975 San Diego AF ***VALIDATE***']"
    And I click element by id: "DISC_step2_EditAddressDetails__CURRENT_ADDRESS"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Y     | CURRENT_ADDRESS     |
      | N     | CURRENT_ADDRESS     |
      | U     | CURRENT_ADDRESS     |
    And I click element by id: "DISC_step2_EditAddressDetails__ADDRESS_TYPE"
    Then I see following values in dropdown field
      | VALUE         | DROPDOWN FIELD NAME |
      | Accommodation | ADDRESS_TYPE        |
      | Home          | ADDRESS_TYPE        |
      | Other         | ADDRESS_TYPE        |
      | Registered    | ADDRESS_TYPE        |
      | Trading       | ADDRESS_TYPE        |
      | Unknown       | ADDRESS_TYPE        |
    Then I enter value: "12345678901234567890123456789012345678901234567890" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań!" to text field: "TOWNCITY"
    And I enter value: "12345678901234567890" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456789" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań*" to text field: "TOWNCITY"
    And I enter value: "01234567890123456789" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456700" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "DISTRICT"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "STREET"
    And I enter value: "1Stolica Wielkiego Księstwa Poznańskiego to Poznań" to text field: "TOWNCITY"
    And I enter value: "01234567890123456780" to text field: "POSTCODE"
    And I click button with label: "Cancel"
    Then I should not see any error message
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I click button with label: "Add Additional Subjects"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Subjects"
    And I assert that I can see any element with text "Other Party ***VALIDATE***"
    And I click on element with XPath: "(//div[@id='treeDivId_3835']//a[normalize-space(text())='Addresses'])[2]"
    And I click on checkbox with name: "checkedRow3833"
    Then I assert that I can see any element with the following texts
      | BuildingNumber/Name |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | Town/City |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Postal Code |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Valid From |
    And I assert that I can see any element with the following texts
      | Valid To |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Select Checked Address |
    Then I click button with label: "Cancel"
    And I should not see any error message
    Then I click on element with XPath: "(//div[@id='treeDivId_3835']//a[normalize-space(text())='Addresses'])[2]"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    Then I click on element with XPath: "(//div[@id='treeDivId_3835']//a[normalize-space(text())='Addresses'])[2]"
    And I click on checkbox with name: "checkedRow3833"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Select Checked Address"
    Then I should see message: "WRN5592 - Maximum of 10 addresses can be selected"
    Then I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click button with label: "Select Checked Address"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click element by id: "EIM_buttonSection_14EIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_spanicon"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0_spanicon"
    And I remember value at "//table[@id='DISC_VM_CaseDiscContent_listTable']//tr[1]/td[2]" and store it as "disclosureID"
    Then I click on element with XPath: "//a[normalize-space()='Edit']"
    And I click on element with XPath: "//a[normalize-space()='VMNRUPGRX-975 New York AF ***VALIDATE***']"
    Then I assert that I can see any element with the following texts
      | Address For |
    And I assert that I can see any element with the following texts
      | Current Address |
    And I assert that I can see any element with the following texts
      | Street |
    And I assert that I can see any element with the following texts
      | Town or City |
    And I assert that I can see any element with the following texts
      | Address Type |
    And I assert that I can see any element with the following texts
      | Building Number or Name |
    And I assert that I can see any element with the following texts
      | District |
    And I assert that I can see any element with the following texts
      | County |
    And I assert that I can see any element with the following texts
      | Country |
    And I assert that I can see any element with the following texts
      | Cancel |
    And I assert that I can see any element with the following texts
      | Validate and Save |
    Then I assert that field with id "DISC_step2_EditAddressDetails__CURRENT_ADDRESS" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_Street" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_PostCode" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__ADDRESS_TYPE" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__DISC_Disc_BuildingNumberName" is mandatory
    And I assert that field with id "DISC_step2_EditAddressDetails__COUNTRY_CODE" is mandatory
    Then I enter value: "" to text field: "STREET"
    And I enter value: "" to text field: "POSTCODE"
    And I enter value: "" to text field: "BUILDINGNUMBERNAME"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below. CFG-10021 - Building Number or Name is mandatory. CFG-10021 - Street is mandatory. CFG-10021 - Post Code is mandatory."
    And I click button with label: "Cancel"
    Then I click on element with XPath: "//a[normalize-space()='Addresses ***VALIDATE***']"
    And I click on element with XPath: "//a[normalize-space()='VMNRUPGRX-975 New York AF ***VALIDATE***']"
    And I click element by id: "DISC_step2_EditAddressDetails__CURRENT_ADDRESS"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Y     | CURRENT_ADDRESS     |
      | N     | CURRENT_ADDRESS     |
      | U     | CURRENT_ADDRESS     |
    And I click element by id: "DISC_step2_EditAddressDetails__ADDRESS_TYPE"
    Then I see following values in dropdown field
      | VALUE         | DROPDOWN FIELD NAME |
      | Accommodation | ADDRESS_TYPE        |
      | Home          | ADDRESS_TYPE        |
      | Other         | ADDRESS_TYPE        |
      | Registered    | ADDRESS_TYPE        |
      | Trading       | ADDRESS_TYPE        |
      | Unknown       | ADDRESS_TYPE        |
    Then I enter value: "12345678901234567890123456789012345678901234567890" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu!" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań!" to text field: "TOWNCITY"
    And I enter value: "12345678901234567890" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456789" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "DISTRICT"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "Wielkie Księstwo Poznańskie ze stolicą w Poznaniu*" to text field: "STREET"
    And I enter value: "Stolica Wielkiego Księstwa Poznańskiego to Poznań*" to text field: "TOWNCITY"
    And I enter value: "01234567890123456789" to text field: "POSTCODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I remember value at "//input[@name='BUILDINGNUMBERNAME']" and store it as "buildingNB"
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I remember value at "//input[@name='DISTRICT']" and store it as "districtName"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I remember value at "//input[@name='COUNTY']" and store it as "countyName"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I remember value at "//select[@name='COUNTRY_CODE']" and store it as "countryName"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I remember value at "//input[@name='STREET']" and store it as "streetName"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I remember value at "//input[@name='TOWNCITY']" and store it as "towncityName"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I remember value at "//input[@name='POSTCODE']" and store it as "postcodeNB"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I enter value: "01234567890123456789012345678901234567890123456700" to text field: "BUILDINGNUMBERNAME"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "DISTRICT"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "COUNTY"
    And I select a random value from the dropdown with id "DISC_step2_EditAddressDetails__COUNTRY_CODE"
    And I enter value: "1Wielkie Księstwo Poznańskie ze stolicą w Poznaniu" to text field: "STREET"
    And I enter value: "1Stolica Wielkiego Księstwa Poznańskiego to Poznań" to text field: "TOWNCITY"
    And I enter value: "01234567890123456780" to text field: "POSTCODE"
    And I click button with label: "Cancel"
    Then I should not see any error message
    And I assert that I cannot see any element with the following texts
      | VMNRUPGRX-975 AF ***VALIDATE*** |
    And I execute SQL with variables and store result in "BUILDINGNUMBERNAME"
      | SELECT BUILDINGNUMBERNAME FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "buildingNB" equals "BUILDINGNUMBERNAME"
    And I execute SQL with variables and store result in "DISTRICT"
      | SELECT DISTRICT FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "districtName" equals "DISTRICT"
    And I execute SQL with variables and store result in "COUNTY"
      | SELECT COUNTY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countyName" equals "COUNTY"
    And I execute SQL with variables and store result in "COUNTRY_CODE"
      | SELECT COUNTRY_CODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "countryName" equals "COUNTRY_CODE"
    And I execute SQL with variables and store result in "STREET"
      | SELECT STREET FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "streetName" equals "STREET"
    And I execute SQL with variables and store result in "TOWNCITY"
      | SELECT TOWNCITY FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "towncityName" equals "TOWNCITY"
    And I execute SQL with variables and store result in "POSTCODE"
      | SELECT POSTCODE FROM DISC_SUBJECT_ADDRESSES WHERE VERSION_KEY = {disclosureID} |
    Then I assert that "postcodeNB" equals "POSTCODE"
    And I execute SQL with variables and store result in "CUSTOMERS_IFS_1"
      | SELECT RUN_TIMESTAMP CUSTOMERS_IFS_1, CUSTOMER_SOURCE_UNIQUE_ID, ORGUNIT_CODE, CUSTOMER_SOURCE_REF_ID, PERSON_TITLE, FIRST_NAME, MIDDLE_NAMES, LAST_NAME, SUFFIX, CUSTOMER_NAME, COMPANY_NAME, COMPANY_FORM, REGISTERED_NUMBER, INCORPORATION_DATE, INCORPORATION_COUNTRY_CODE,BUSINESS_TYPE, BUSINESS_SEGMENT_1, BUSINESS_SEGMENT_2, INITIALS, DATE_OF_BIRTH, NAME_OF_BIRTH, ADDRESS, ZONE, CITY, POSTAL_CODE,COUNTRY_OF_RESIDENCE, COUNTRY_OF_ORIGIN, NATIONALITY_CODE, PLACE_OF_BIRTH, GENDER_CODE, PRIME_BRANCH_ID, RELATIONSHIP_MGR_ID, EMPLOYEE_FLAG, EMPLOYEE_NUMBER, MARITAL_STATUS, OCCUPATION, OCCUPATION, EMPLOYMENT_STATUS, ACQUISITION_DATE, CANCELLED_DATE, CUSTOMER_TYPE_CODE, CUSTOMER_STATUS_CODE,CUSTOMER_SEGMENT_1, CUSTOMER_SEGMENT_2, CUSTOMER_SEGMENT_3, RESIDENCE_FLAG, RESIDENCE_FLAG, DECEASED_FLAG, DORMANT_OVERRIDE_DATE, RISK_SCORE, BANKRUPT_FLAG, COMPENSATION_REQD_FLAG, CUSTOMER_COMPLAINT_FLAG, END_RELATIONSHIP_FLAG, MERCHANT_NUMBER, FACE_TO_FACE_FLAG, CHANNEL, AGE, NEAR_BORDER_FLAG, INTENDED_PRODUCT_USE, SOURCE_OF_FUNDS, COMPLEX_STRUCTURE, EXPECTED_ANNUAL_TURNOVER, TRADING_DURATION, BALANCE_SHEET_TOTAL, VAT_NUMBER, BROKER_CODE, BLACK_LISTED_FLAG,COMMENTS, PEP_FLAG_INGESTED, WIRE_IN_NUMBER, WIRE_OUT_NUMBER, WIRE_IN_VOLUME, WIRE_OUT_VOLUME, CASH_IN_VOLUME, CASH_OUT_VOLUME, CHECK_IN_VOLUME, CHECK_OUT_VOLUME, OVERALL_SCORE_ADJUSTMENT,TAX_NUMBER, TAX_NUMBER_ISSUED_BY, CUSTOMER_CATEGORY_CODE, OWN_AFFILIATE_FLAG, MARKETING_SERVICE_LEVEL, SANCTIONED_FLAG_INGESTED, PEP_TYPE_INGESTED, RCA_FLAG_INGESTED, ADDRESS_VALID_FROM, ADDRESS_VALID_TO, EMAIL, EMAIL_VALID_FROM, EMAIL_VALID_TO, PHONE_COUNTRY_CODE, PHONE_AREA_CODE, PHONE_NUMBER, PHONE_EXTENSION, PHONE_VALID_FROM, PHONE_VALID_TO, ALTERNATE_NAME, TAX_NUMBER_TYPE, BUSINESS_CLASSIFICATION_CODE,BUSINESS_CLASSIFICATION_SYSTEM, BUSINESS_CLASSIFICATION_SYSTEM, BUSINESS_CLASSIFICATION_SYSTEM, CUSTOMER_CHANNEL_REMOTE_FLAG,ADVERSE_MEDIA_FLAG_INGESTED, NCA_PHONE_NUMBER_TYPE, NCA_ADDRESS_TYPE , NCA_BUILDINGNUMBERNAME, NCA_STREET,NCA_TOWNCITY, NCA_DISTRICT, NCA_COUNTY, NCA_ADDRESSCOUNTRYCODE, NCA_NATIONALITY_CODE2 , NCA_NATIONALITY_CODE3 ,VM_INTERNATIONAL_PAYMENTS, VM_CASH_TURNOVER_PERCENT, VM_CASH_IN_NUMBER FROM CUSTOMERS ORDER BY 1 FETCH FIRST ROW ONLY |
    And I execute SQL with variables and store result in "CUSTOMERS_IFS_2"
      | SELECT RUN_TIMESTAMP CUSTOMERS_IFS_2, CUSTOMER_SOURCE_UNIQUE_ID, ORGUNIT_CODE , CUSTOMER_SOURCE_REF_ID , PERSON_TITLE , FIRST_NAME, MIDDLE_NAMES, LAST_NAME, SUFFIX , CUSTOMER_NAME, COMPANY_NAME , COMPANY_FORM , REGISTERED_NUMBER, INCORPORATION_DATE, INCORPORATION_COUNTRY_CODE,BUSINESS_TYPE, BUSINESS_SEGMENT_1, BUSINESS_SEGMENT_2, INITIALS , DATE_OF_BIRTH , NAME_OF_BIRTH, ADDRESS, ZONE, CITY, POSTAL_CODE,COUNTRY_OF_RESIDENCE , COUNTRY_OF_ORIGIN ,NATIONALITY_CODE , PLACE_OF_BIRTH,GENDER_CODE, PRIME_BRANCH_ID,RELATIONSHIP_MGR_ID , EMPLOYEE_FLAG , EMPLOYEE_NUMBER, MARITAL_STATUS , OCCUPATION,OCCUPATION,EMPLOYMENT_STATUS , ACQUISITION_DATE, CANCELLED_DATE, CUSTOMER_TYPE_CODE, CUSTOMER_STATUS_CODE,CUSTOMER_SEGMENT_1 , CUSTOMER_SEGMENT_2, CUSTOMER_SEGMENT_3 , RESIDENCE_FLAG , RESIDENCE_FLAG ,DECEASED_FLAG , DORMANT_OVERRIDE_DATE ,RISK_SCORE , BANKRUPT_FLAG , COMPENSATION_REQD_FLAG, CUSTOMER_COMPLAINT_FLAG, END_RELATIONSHIP_FLAG,MERCHANT_NUMBER, FACE_TO_FACE_FLAG, CHANNEL, AGE , NEAR_BORDER_FLAG, INTENDED_PRODUCT_USE ,SOURCE_OF_FUNDS,COMPLEX_STRUCTURE , EXPECTED_ANNUAL_TURNOVER, TRADING_DURATION, BALANCE_SHEET_TOTAL , VAT_NUMBER, BROKER_CODE, BLACK_LISTED_FLAG,COMMENTS, PEP_FLAG_INGESTED , WIRE_IN_NUMBER, WIRE_OUT_NUMBER, WIRE_IN_VOLUME ,WIRE_OUT_VOLUME, CASH_IN_VOLUME, CASH_OUT_VOLUME, CHECK_IN_VOLUME , CHECK_OUT_VOLUME, OVERALL_SCORE_ADJUSTMENT,TAX_NUMBER, TAX_NUMBER_ISSUED_BY, CUSTOMER_CATEGORY_CODE, OWN_AFFILIATE_FLAG , MARKETING_SERVICE_LEVEL , SANCTIONED_FLAG_INGESTED,PEP_TYPE_INGESTED,RCA_FLAG_INGESTED, ADDRESS_VALID_FROM,ADDRESS_VALID_TO , EMAIL,EMAIL_VALID_FROM , EMAIL_VALID_TO ,PHONE_COUNTRY_CODE ,PHONE_AREA_CODE, PHONE_NUMBER, PHONE_EXTENSION, PHONE_VALID_FROM , PHONE_VALID_TO, ALTERNATE_NAME, TAX_NUMBER_TYPE, BUSINESS_CLASSIFICATION_CODE,BUSINESS_CLASSIFICATION_SYSTEM, BUSINESS_CLASSIFICATION_SYSTEM, BUSINESS_CLASSIFICATION_SYSTEM, CUSTOMER_CHANNEL_REMOTE_FLAG,ADVERSE_MEDIA_FLAG_INGESTED, NCA_PHONE_NUMBER_TYPE, NCA_ADDRESS_TYPE , NCA_BUILDINGNUMBERNAME, NCA_STREET,NCA_TOWNCITY, NCA_DISTRICT, NCA_COUNTY, NCA_ADDRESSCOUNTRYCODE, NCA_NATIONALITY_CODE2 , NCA_NATIONALITY_CODE3 ,VM_INTERNATIONAL_PAYMENTS, VM_CASH_TURNOVER_PERCENT, VM_CASH_IN_NUMBER FROM CUSTOMERS ORDER BY 1 FETCH FIRST ROW ONLY |
    Then I assert that "CUSTOMERS_IFS_1" equals "CUSTOMERS_IFS_2"
    And I execute SQL with variables and store result in "CUSTOMER_ADDRESSES_IFS_1"
      | SELECT CUSTOMER_ID  CUSTOMER_ADDRESSES_IFS_1, ADDRESS_ID, ADDRESS, ZONE, POSTAL_CODE, CITY, COUNTRY_CODE, TIME_AT_ADDRESS, VALID_FROM, VALID_TO,  ADDRESS_TYPE, POSTAL_CODE_LONG, NCA_BUILDINGNUMBERNAME, NCA_STREET, NCA_TOWNCITY, NCA_DISTRICT, NCA_COUNTY, NCA_ADDRESSCOUNTRYCODE, NCA_ADDRESSTYPE FROM CUSTOMER_ADDRESSES ORDER BY 1 FETCH FIRST ROW ONLY |
    And I execute SQL with variables and store result in "CUSTOMER_ADDRESSES_IFS_2"
      | SELECT CUSTOMER_ID  CUSTOMER_ADDRESSES_IFS_2, ADDRESS_ID, ADDRESS, ZONE, POSTAL_CODE, CITY, COUNTRY_CODE, TIME_AT_ADDRESS, VALID_FROM, VALID_TO,  ADDRESS_TYPE, POSTAL_CODE_LONG, NCA_BUILDINGNUMBERNAME, NCA_STREET, NCA_TOWNCITY, NCA_DISTRICT, NCA_COUNTY, NCA_ADDRESSCOUNTRYCODE, NCA_ADDRESSTYPE FROM CUSTOMER_ADDRESSES ORDER BY 1 FETCH FIRST ROW ONLY |
    Then I assert that "CUSTOMER_ADDRESSES_IFS_1" equals "CUSTOMER_ADDRESSES_IFS_2"
    #And I execute SQL with variables and store result in "ASSOC_INFO_ADDRESSES"
     #| DELETE FROM ASSOC_INFO_ADDRESSES WHERE ADDRESS_LINE1 = 'VMNRUPGRX-975' |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
      | test_lpe_mgr    |
      | test_lpe_risksysmgr    |
      | test_lpe_supr |
      | test_lpe_snrinv |