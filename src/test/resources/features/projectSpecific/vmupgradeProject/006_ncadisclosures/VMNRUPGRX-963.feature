#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-963" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-963
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-963] - 2 New NCA Disclosure ->2.2.8.4.Passes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 2: Passes
    When I log into NetReveal as "<user>"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='P' |
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter remembered customer id value into field with id "VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Associated Information"
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing1" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer1 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing2" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer2 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing3" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer3 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing4" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer4 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing5" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer5 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing6" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer6 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing7" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer7 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing8" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer8 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing9" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer9 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I hover over element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem1']" and click element using xpath: "//*[@id='VMEIM_AssocInfo_TreeViewVMEIM_AssocInfo_AddPassesEIM_AssocInfo_AddInfoItem24']"
    And I enter value: "Pass - AB - NAT Testing10" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_InfoTypePasses"
    And I enter value: "Pass - PassIssuer10 - AB - NAT Testing" to text field with Id: "VMEIM_AssocInfo_AddPasses__VMEIM_AssociatedInformationPassesIssuer"
    And I click element by id: "VMEIM_AssocInfo_AddPassesEIM_CreateAssociatedInfoStep2_18_21"
    And I wait for end of the processing
    And I click on tab with label: "Cases"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20']"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[normalize-space(text())='Add Pass']"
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
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Pass:') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Pass']"
    And I click button with label: "Select Checked Records"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Pass:') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Pass']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow0']"
    And I click button with label: "Select Checked Records"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Pass:')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Pass']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow1']"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Pass:')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Pass']"
    And I ensure the checkbox with id "checkedRow3834_listrow0" is deselected
    And I click button with label: "Select Checked Records"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Pass:') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//a[normalize-space(text())='Add Pass']"
    And I click on element with XPath: "//label[@for='checkedRow3834_listrow0']"
    And I click button with label: "Select Checked Records"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Pass:')]"
    When I click on element with XPath: "//a[normalize-space(text())='Add Pass']"
    And I click on element with XPath: "//label[@for='allboxId_DISC_VM_Step2_partyinfo']"
    And I click button with label: "Select Checked Records"
    Then I see warning containing message: "WRN5618 - Maximum of 10 Passes Permitted"
    When I click on element with XPath: "//a[@class='node' and contains(text(),'Pass:') and contains(text(),'VALIDATE')]"
    Then I assert that I can see any element with the following texts
      | Other Info For:     |
      | Information Type    |
      | Pass ID             |
      | Issuer              |
      | Further Information |
      | Cancel              |
      | Validate and Save   |
    And I assert that field with id "DISC_Disc_EditPasses__DISC_Disc_PassID" is mandatory
    And I assert that field with id "DISC_Disc_EditPasses__DISC_Disc_Issuer" is mandatory
    When I enter value: "" to text field with Id: "DISC_Disc_EditPasses__DISC_Disc_PassID"
    And I enter value: "" to text field with Id: "DISC_Disc_EditPasses__DISC_Disc_Issuer"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Pass ID is mandatory."
    And I should see message: "CFG-10021 - Issuer is mandatory."
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "DISC_Disc_EditPasses__DISC_Disc_PassID"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "DISC_Disc_EditPasses__DISC_Disc_Issuer"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "DISC_Disc_EditPasses__DISC_Disc_Further_Info"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10027 - Pass ID exceeds maximum length of 50."
    And I should see message: "CFG-10027 - Further Information exceeds maximum length of 200."
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttet123" to text field with Id: "DISC_Disc_EditPasses__DISC_Disc_PassID"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttet123testtesttesttesttesttesttesttesttesttesttesttet123testtesttesttesttesttesttesttesttesttesttesttet123testtesttesttesttesttesttesttesttesttesttesttet123" to text field with Id: "DISC_Disc_EditPasses__DISC_Disc_Further_Info"
    And I click button with label: "Validate and Save"
    And I check that text field with Id: "DISC_Disc_EditPasses__DISC_Disc_PassID" has "50" characters
    And I check that text field with Id: "DISC_Disc_EditPasses__DISC_Disc_Issuer" has "200" characters
    And I check that text field with Id: "DISC_Disc_EditPasses__DISC_Disc_Further_Info" has "200" characters
    Then I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Pass:') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
