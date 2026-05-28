#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3114 -Dheadless=false

@VMNRUPGRX-3114
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-3114] For Disclosures in Report Details Section Name field is not editable.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Name field is  editable in Report Details Section of NCA Disclosure - non DAML
    #Creating case and linking customer and account
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20_spanicon']"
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
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Report Details']"
    Then I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_Disc_Name" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsStreet" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsCity" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsPostcode" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_Disc_NCAStorApplicationReferenceNumber" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsBuildingNumberName" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsDistrict" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsCounty" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_Disc_NCAAlertCode" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_Disc_NCACifasCaseNumber" is empty
    When I enter value: "test" to text field with Id: "DISC_Disc_ReportDetails__DISC_Disc_Name"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "WRN5653 - Building Number or Name is mandatory"
    And I should see message: "WRN5678 - Street is mandatory"
    And I should see message: "WRN5679 - Post Code is mandatory"
    When  I click on element with XPath: "//div[@id='outerSectionDISC_ReportingSource']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reporting Source']"
    And I select a random value from the dropdown with id "DISC_VM_Step1_SearchRepSrc_1__BRANCH_ID"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Report Details']"
    And I enter value: "test1" to text field with Id: "DISC_Disc_ReportDetails__DISC_Disc_Name"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I enter value: "test street" to text field with Id: "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsStreet"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[normalize-space(text())='Reporting Source']"
    Then I ensure that dropdown list with id "DISC_VM_Step1_SearchRepSrc_1__BRANCH_ID" has no value select
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[normalize-space(text())='Report Details']"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I enter value: "test street" to text field with Id: "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsStreet"
    And I enter value: "test2" to text field with Id: "DISC_Disc_ReportDetails__DISC_Disc_Name"
    And I enter value: "test3" to text field with Id: "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsBuildingNumberName"
    And I enter value: "123" to text field with Id: "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsPostcode"
    And I select a random value from the dropdown with id "DISC_Disc_ReportDetails__COUNTRY_CODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if Name field is  editable in Report Details Section of NCA Disclosure - DAML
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
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Report Details']"
    Then I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_Name_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_Street_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_TownCity_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_PostCode_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_NCAStorApplicationReferenceNumber_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_BuildingNumberName_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_District_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_County_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_NCAAlertCode_1" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails_DAML__DISC_Disc_NCACifasCaseNumber_1" is empty
    When I enter value: "test" to text field with Id: "DISC_Disc_ReportDetails_DAML__DISC_Disc_Name_1"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "WRN5653 - Building Number or Name is mandatory"
    And I should see message: "WRN5678 - Street is mandatory"
    And I should see message: "WRN5679 - Post Code is mandatory"
    When  I click on element with XPath: "//div[@id='outerSectionDISC_ReportingSource']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reporting Source']"
    And I select a random value from the dropdown with id "DISC_VM_Step1_SearchRepSrc_1__BRANCH_ID"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Report Details']"
    And I enter value: "test1" to text field with Id: "DISC_Disc_ReportDetails_DAML__DISC_Disc_Name_1"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I enter value: "test street" to text field with Id: "DISC_Disc_ReportDetails_DAML__DISC_Disc_Street_1"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[normalize-space(text())='Reporting Source']"
    Then I ensure that dropdown list with id "DISC_VM_Step1_SearchRepSrc_1__BRANCH_ID" has no value select
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[normalize-space(text())='Report Details']"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I enter value: "test street" to text field with Id: "DISC_Disc_ReportDetails_DAML__DISC_Disc_Street_1"
    And I enter value: "test2" to text field with Id: "DISC_Disc_ReportDetails_DAML__DISC_Disc_Name_1"
    And I enter value: "test3" to text field with Id: "DISC_Disc_ReportDetails_DAML__DISC_Disc_BuildingNumberName_1"
    And I enter value: "123" to text field with Id: "DISC_Disc_ReportDetails_DAML__DISC_Disc_PostCode_1"
    And I select a random value from the dropdown with id "DISC_Disc_ReportDetails_DAML__COUNTRY_CODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |
