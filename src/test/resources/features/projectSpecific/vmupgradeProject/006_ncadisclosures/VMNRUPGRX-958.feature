#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-958" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-958
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-958] - 2 New NCA Disclosure ->2.2.8.6.Supervisory Body

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 2: Supervisory Body
    When I log into NetReveal as "<user>"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='P' |
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter remembered customer id value into field with id "VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Associated Information"
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddSupervisoryBodyEIM_AssocInfo_AddInfoItem22']"
    And I enter value: "SB - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddSupervisoryBody__VMEIM_InfoTypeSuperBody"
    And I enter value: "SB - Reg1 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddSupervisoryBody__EIM_AssociatedInformationSuperBodyValue"
    And I click element by id: "VMEIM_AssocInfo_AddSupervisoryBodyVMEIM_CreateAssociatedInfoStep2_Save1"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddSupervisoryBodyEIM_AssocInfo_AddInfoItem22']"
    And I enter value: "SB - AB - NAT Testing1" to text field with Id: "VMEIM_AssocInfo_AddSupervisoryBody__VMEIM_InfoTypeSuperBody"
    And I enter value: "SB - Reg2 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddSupervisoryBody__EIM_AssociatedInformationSuperBodyValue"
    And I click element by id: "VMEIM_AssocInfo_AddSupervisoryBodyVMEIM_CreateAssociatedInfoStep2_Save1"
    And I click on tab with label: "Cases"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[normalize-space(text())='Add Supervisory Body']"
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
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Supervisory Body') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Supervisory Body']"
    And I click button with label: "Select Checked Records"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Supervisory Body') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Supervisory Body']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow0']"
    And I click button with label: "Select Checked Records"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Supervisory Body')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Supervisory Body']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow1']"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Supervisory Body')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Supervisory Body']"
    And I ensure the checkbox with id "checkedRow3834_listrow0" is deselected
    And I click button with label: "Select Checked Records"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Supervisory Body') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Supervisory Body']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow0']"
    And I click button with label: "Select Checked Records"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Supervisory Body')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Supervisory Body']"
    And I click on element with XPath: "//label[@for='allboxId_DISC_VM_Step2_partyinfo']"
    And I click button with label: "Select Checked Records"
    Then I see warning containing message: "Maximum of 1 Supervisory Body Permitted"
    When I click on element with XPath: "//a[@class='node' and contains(text(),'Supervisory Body:') and contains(text(),'VALIDATE')]"
    Then I assert that I can see any element with the following texts
      | Other Info For:   |
      | Information Type  |
      | Name              |
      | Registration ID   |
      | Cancel            |
      | Validate and Save |
    And I assert that field with id "DISC_Disc_EditSupervisoryBody__DISC_Disc_SupervisoryBody" is mandatory
    And I assert that field with id "DISC_Disc_EditSupervisoryBody__DISC_Disc_RegistrationID" is mandatory
    When I enter value: "" to text field with Id: "DISC_Disc_EditSupervisoryBody__DISC_Disc_SupervisoryBody"
    And I enter value: "" to text field with Id: "DISC_Disc_EditSupervisoryBody__DISC_Disc_RegistrationID"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Registration ID is mandatory."
    And I should see message: "CFG-10021 - Name is mandatory."
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "DISC_Disc_EditSupervisoryBody__DISC_Disc_SupervisoryBody"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "DISC_Disc_EditSupervisoryBody__DISC_Disc_RegistrationID"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10027 - Registration ID exceeds maximum length of 50."
    And I should see message: "CFG-10027 - Name exceeds maximum length of 100."
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttestte" to text field with Id: "DISC_Disc_EditSupervisoryBody__DISC_Disc_SupervisoryBody"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttestte" to text field with Id: "DISC_Disc_EditSupervisoryBody__DISC_Disc_RegistrationID"
    And I click button with label: "Validate and Save"
    And I check that text field with Id: "DISC_Disc_EditSupervisoryBody__DISC_Disc_RegistrationID" has "50" characters
    And I check that text field with Id: "DISC_Disc_EditSupervisoryBody__DISC_Disc_SupervisoryBody" has "100" characters
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Supervisory Body') and contains(text(),'VALIDATE')]" is not present
    And I assert that I can see any element with text "Supervisory Body:" at XPath "//a[@class='node selected' and contains(text(),'Supervisory Body')]"
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
