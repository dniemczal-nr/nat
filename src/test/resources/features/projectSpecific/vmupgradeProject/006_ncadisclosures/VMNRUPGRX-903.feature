#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-903" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-903
@ncadisclosures_regression2
@ncadisclosures_regression_set_01
@full_regression

Feature: [VMNRUPGRX-903] - 2 New NCA Disclosure ->2.2.6 Edit Other Party Details(Legal Entity)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 2: Edit Other Party Details(Customer Legal Entity)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='C' ORDER BY CUSTOMER_SOURCE_REF_ID DESC |
    And I enter remembered customer id value into field with id "VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Cases"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20']"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='C' |
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Additional Subjects"
    And I ensure checkbox id "checkedRow3816_listrow0" is selected
    And I click button with label: "Select Checked Subjects"
    And I click the customer node for role "Other Party"
    Then I assert that I can see any element with the following texts
      | Main Party Name         |
      | Subject Type            |
      | Association Reason      |
      | Is Alias                |
      | Other Party Id          |
      | Status                  |
      | Name                    |
      | Registration Number     |
      | UK VAT Number           |
      | Non UK VAT Number       |
      | Country of Registration |
      | Type of Business        |
      | Date of Incorporation   |
      | Further Information     |
      | Cancel                  |
      | Validate and Save       |
    When I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectCorporate__STATUS"
    And I enter value: "" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_OtherPartyId"
    And I enter value: "" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyName"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Status is mandatory."
    And I should see message: "CFG-10021 - Other Party Id is mandatory."
    And I should see message: "CFG-10021 - Name is mandatory."
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Other Party')]"
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Accountant                | ASSOC_REASON        |
      | Beneficial Owner          | ASSOC_REASON        |
      | Board Member              | ASSOC_REASON        |
      | Business Associate        | ASSOC_REASON        |
      | Company Secretary         | ASSOC_REASON        |
      | Director                  | ASSOC_REASON        |
      | Employee                  | ASSOC_REASON        |
      | Employer                  | ASSOC_REASON        |
      | Financial Advisor         | ASSOC_REASON        |
      | Majority Shareholder      | ASSOC_REASON        |
      | Other                     | ASSOC_REASON        |
      | Parent Company            | ASSOC_REASON        |
      | Partner                   | ASSOC_REASON        |
      | Shareholder               | ASSOC_REASON        |
      | Sister Company            | ASSOC_REASON        |
      | Subsidiary                | ASSOC_REASON        |
      | Treasurer                 | ASSOC_REASON        |
      | Trustee                   | ASSOC_REASON        |
      | Ultimate Beneficial Owner | ASSOC_REASON        |
      | Suspect                   | STATUS              |
      | Victim                    | STATUS              |
      | Unknown                   | STATUS              |
    And I assert dropdown "DISC_Disc_EditOtherSubjectCorporate__REGISTRATION_COUNTRY" matches country names from the DB reference view
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Other Party')]"
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_OtherPartyId"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyNumber"
    And I enter value: "testtesttesttesttesttest22sttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_NonUKVATNumber"
    And I enter value: "testtesttesttesttesttest23sttesttesttesttesttesttetesttesttesttesttesttesttesttes3testtesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_BusinessType"
    And I enter value: "GB123456789" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_FurtherInformation"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectCorporate__REGISTRATION_COUNTRY"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectCorporate__STATUS"
    And I click button with label: "Validate and Save"
    And I enter value: "GB123456789GB123456789GB123456789" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber"
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyName" has "160" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_OtherPartyId" has "20" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyNumber" has "35" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber" has "20" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_NonUKVATNumber" has "20" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_BusinessType" has "50" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_FurtherInformation" has "200" characters
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Other Party') and contains(text(),'VALIDATE')]" is not present
    When I select date "2" days from now for field: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_DateOfIncorporation"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10052 - Date of Incorporation cannot be later than"
    And I should see message: "WRN5633 - Invalid UK VAT Number"
    When I select date "-2" days from now for field: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_DateOfIncorporation"
    And I enter value: "GB123456789" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Other Party') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify section and actions at Step 2: Edit Other Party Details(Associated Party Corporate)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I hover over element using xpath: "//*[@id='VMEIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_CreateAssociatedParty2']" and click element using xpath: "//*[@id='VMEIM_ListAssociatedPartiesMatchingVMEIM_AssociatedParty_AddCorporateEIM_AssociatedParty_CreateAssociatedParty2']"
    And I enter value: "AB - NAT - AssocParty3" to text field with Id: "VMEIM_AssociatedParty_CreateCorporate__EIM_CreateAssociatedParty_CompanyName"
    And I click element by id: "VMEIM_AssociatedParty_CreateCorporateEIM_AssociatedParties_CreateAP1"
    And I enter value: "AB - NAT - AssocParty3" to text field with Id: "VMEIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    And I select the first available Associated Party on Associated Parties Page
    And I hover over element using xpath: "//*[@id='VMEIM_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink1']" and click element using xpath: "//*[@id='VMEIM_AssociatedPartySummary_CasesAML_SA_AssociatedPartyCase_CreateCaseLinkOneClickEIM_AssociatedPartyCase_CreateCaseLink20']"
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I hover over element using xpath: "//*[@id='VMEIM_OtherAssociatedPartiesEIM_CaseAssocParties_LinkNewParty3']" and click element using xpath: "//*[@id='VMEIM_OtherAssociatedPartiesVMEIM_AssociatedParties_CreateCorporateEIM_CaseAssocParties_LinkNewParty2']"
    And I enter value: "AB - NAT - AssocParty4" to text field with Id: "VMEIM_AssociatedParty_CreateCorporateLinkCase__EIM_CreateAssociatedParty_CompanyName_1"
    And I click element by id: "VMEIM_AssociatedParty_CreateCorporateLinkCaseEIM_AssociatedParties_CreateAP_31"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Additional Subjects"
    And I ensure checkbox id "checkedRow3816_listrow0" is selected
    And I click button with label: "Select Checked Subjects"
    And I click the customer node for role "Other Party"
    Then I assert that I can see any element with the following texts
      | Main Party Name         |
      | Subject Type            |
      | Association Reason      |
      | Is Alias                |
      | Other Party Id          |
      | Status                  |
      | Name                    |
      | Registration Number     |
      | UK VAT Number           |
      | Non UK VAT Number       |
      | Country of Registration |
      | Type of Business        |
      | Date of Incorporation   |
      | Further Information     |
      | Cancel                  |
      | Validate and Save       |
    When I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectCorporate__STATUS"
    And I enter value: "" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_OtherPartyId"
    And I enter value: "" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyName"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Status is mandatory."
    And I should see message: "CFG-10021 - Other Party Id is mandatory."
    And I should see message: "CFG-10021 - Name is mandatory."
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Other Party')]"
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Accountant                | ASSOC_REASON        |
      | Beneficial Owner          | ASSOC_REASON        |
      | Board Member              | ASSOC_REASON        |
      | Business Associate        | ASSOC_REASON        |
      | Company Secretary         | ASSOC_REASON        |
      | Director                  | ASSOC_REASON        |
      | Employee                  | ASSOC_REASON        |
      | Employer                  | ASSOC_REASON        |
      | Financial Advisor         | ASSOC_REASON        |
      | Majority Shareholder      | ASSOC_REASON        |
      | Other                     | ASSOC_REASON        |
      | Parent Company            | ASSOC_REASON        |
      | Partner                   | ASSOC_REASON        |
      | Shareholder               | ASSOC_REASON        |
      | Sister Company            | ASSOC_REASON        |
      | Subsidiary                | ASSOC_REASON        |
      | Treasurer                 | ASSOC_REASON        |
      | Trustee                   | ASSOC_REASON        |
      | Ultimate Beneficial Owner | ASSOC_REASON        |
      | Suspect                   | STATUS              |
      | Victim                    | STATUS              |
      | Unknown                   | STATUS              |
    And I assert dropdown "DISC_Disc_EditOtherSubjectCorporate__REGISTRATION_COUNTRY" matches country names from the DB reference view
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Other Party')]"
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_OtherPartyId"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyNumber"
    And I enter value: "testtesttesttesttesttest22sttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_NonUKVATNumber"
    And I enter value: "testtesttesttesttesttest23sttesttesttesttesttesttetesttesttesttesttesttesttesttes3testtesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_BusinessType"
    And I enter value: "GB123456789" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_FurtherInformation"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectCorporate__REGISTRATION_COUNTRY"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectCorporate__STATUS"
    And I click button with label: "Validate and Save"
    And I enter value: "GB123456789GB123456789GB123456789" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber"
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyName" has "160" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_OtherPartyId" has "20" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_CompanyNumber" has "35" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber" has "20" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_NonUKVATNumber" has "20" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_BusinessType" has "50" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_FurtherInformation" has "200" characters
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Other Party') and contains(text(),'VALIDATE')]" is not present
    When I select date "2" days from now for field: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_DateOfIncorporation"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10052 - Date of Incorporation cannot be later than"
    And I should see message: "WRN5633 - Invalid UK VAT Number"
    When I select date "-2" days from now for field: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_DateOfIncorporation"
    And I enter value: "GB123456789" to text field with Id: "DISC_Disc_EditOtherSubjectCorporate__DISC_Disc_EditSubjectDetails_UKVATNumber"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Other Party') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
