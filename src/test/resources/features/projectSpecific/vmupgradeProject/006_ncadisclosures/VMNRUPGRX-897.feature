#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-897" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-897
@ncadisclosures_regression2
@ncadisclosures_regression_set_01
@full_regression

Feature: [VMNRUPGRX-897] - 2 New NCA Disclosure ->2.2.4 Edit Other Party Details(person).

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 2: Edit Other Party Details(Customer Personal)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='P' AND length(NATIONALITY_CODE)<3 AND length(NCA_NATIONALITY_CODE2)<3 AND length(NCA_NATIONALITY_CODE3)<3 ORDER BY CUSTOMER_SOURCE_REF_ID DESC |
    And I enter remembered customer id value into field with id "VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Cases"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20']"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='P' AND length(NATIONALITY_CODE)<3 AND length(NCA_NATIONALITY_CODE2)<3 AND length(NCA_NATIONALITY_CODE3)<3 |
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
      | Main Party Name          |
      | Subject Type             |
      | Association Reason       |
      | Is Alias                 |
      | Other Party Id           |
      | Is PEP                   |
      | PEP UK or Overseas       |
      | Status                   |
      | Title                    |
      | First Name               |
      | Middlename1              |
      | Middlename2              |
      | Middlename3              |
      | Middlename4              |
      | Surname                  |
      | Former Name              |
      | DOB                      |
      | Gender                   |
      | Country of Nationality 1 |
      | Country of Nationality 2 |
      | Country of Nationality 3 |
      | Further Information      |
      | Cancel                   |
      | Validate and Save        |
    When I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__PEPUKOROVERSEAS"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5640 - Is PEP checkbox is mandatory for PEP UK or Overseas"
    When I click button with label: "Cancel"
    And I click the customer node for role "Other Party"
    And I ensure checkbox id "checkbox_DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_IsPEP" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5638 - PEP UK or Overseas is Mandatory if Main Party Is PEP"
    When I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__PEPUKOROVERSEAS"
    And I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectPersonal__STATUS"
    And I enter value: "" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName"
    And I enter value: "" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Status is mandatory."
    And I should see message: "CFG-10021 - First Name is mandatory."
    And I should see message: "CFG-10021 - Surname is mandatory."
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Other Party')]"
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_OtherPartyId"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Title"
    And I enter value: "testtesttesttesttesttest22sttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename1"
    And I enter value: "testtesttesttesttesttest23sttesttesttesttesttesttetesttesttesttesttesttesttesttes3testtesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename2"
    And I enter value: "testtesttesttesttesttest24sttesttesttesttesttesttetesttesttesttesttesttesttesttes4testtesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename3"
    And I enter value: "testtesttesttesttesttest25sttesttesttesttesttesttetesttesttesttesttesttesttesttes5testtesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename4"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FormerName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FurtherInformation"
    And I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY1"
    And I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY2"
    And I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY3"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__STATUS"
    And I ensure checkbox id "checkbox_DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_IsAlias" is selected
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__ASSOC_REASON"
    And I click button with label: "Validate and Save"
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_OtherPartyId" has "20" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Title" has "35" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename1" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename2" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename3" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename4" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FormerName" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FurtherInformation" has "200" characters
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Other Party') and contains(text(),'VALIDATE')]" is not present
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | Area        | ASSOC_REASON        |
      | Brother     | ASSOC_REASON        |
      | Co-habits   | ASSOC_REASON        |
      | Daughter    | ASSOC_REASON        |
      | Divorced    | ASSOC_REASON        |
      | Father      | ASSOC_REASON        |
      | Married     | ASSOC_REASON        |
      | Mother      | ASSOC_REASON        |
      | Operational | ASSOC_REASON        |
      | Owns        | ASSOC_REASON        |
      | Rents       | ASSOC_REASON        |
      | Separated   | ASSOC_REASON        |
      | Shares      | ASSOC_REASON        |
      | Sister      | ASSOC_REASON        |
      | Son         | ASSOC_REASON        |
      | UK          | PEPUKOROVERSEAS     |
      | Overseas    | PEPUKOROVERSEAS     |
      | Suspect     | STATUS              |
      | Victim      | STATUS              |
      | Unknown     | STATUS              |
      | Male        | GENDER              |
      | Female      | GENDER              |
      | Transgender | GENDER              |
    And I assert dropdown "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY1" matches country names from the DB reference view
    And I assert dropdown "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY2" matches country names from the DB reference view
    And I assert dropdown "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY3" matches country names from the DB reference view
    When I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY1"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY2"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY3"
    And I ensure checkbox id "checkbox_DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_IsPEP" is selected
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Other Party') and contains(text(),'VALIDATE')]" is not present
    When I select date "2" days from now for field: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_dob"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10052 - DOB cannot be later than"
    When I select date "-2" days from now for field: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_dob"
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

  Scenario Outline: Verify section and actions at Step 2: Edit Other Party Details(Associated Party Personal)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I hover over element using xpath: "//*[@id='VMEIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_CreateAssociatedParty2']" and click element using xpath: "//*[@id='VMEIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_AddPersonalEIM_AssociatedParty_CreateAssociatedParty1']"
    And I enter value: "AB - NAT - AssocParty1" to text field with Id: "EIM_AssociatedParty_CreatePersonal__EIM_CreateAssociatedParty_LastName"
    And I click element by id: "EIM_AssociatedParty_CreatePersonalEIM_AssociatedParties_CreateAP1"
    And I enter value: "AB - NAT - AssocParty1" to text field with Id: "VMEIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    And I select the first available Associated Party on Associated Parties Page
    And I hover over element using xpath: "//*[@id='VMEIM_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink1']" and click element using xpath: "//*[@id='VMEIM_AssociatedPartySummary_CasesAML_SA_AssociatedPartyCase_CreateCaseLinkOneClickEIM_AssociatedPartyCase_CreateCaseLink20']"
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I hover over element using xpath: "//*[@id='VMEIM_OtherAssociatedPartiesEIM_CaseAssocParties_LinkNewParty3']" and click element using xpath: "//*[@id='VMEIM_OtherAssociatedPartiesEIM_AssociatedParties_CreatePersonalEIM_CaseAssocParties_LinkNewParty1']"
    And I enter value: "AB - NAT - AssocParty2" to text field with Id: "EIM_AssociatedParty_CreatePersonalLinkCase__EIM_CreateAssociatedParty_LastName_1"
    And I click element by id: "EIM_AssociatedParty_CreatePersonalLinkCaseEIM_AssociatedParties_CreateAP_41"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Additional Subjects"
    And I ensure checkbox id "checkedRow3816_listrow0" is selected
    And I click button with label: "Select Checked Subjects"
    And I click the customer node for role "Other Party"
    Then I assert that I can see any element with the following texts
      | Main Party Name          |
      | Subject Type             |
      | Association Reason       |
      | Is Alias                 |
      | Other Party Id           |
      | Is PEP                   |
      | PEP UK or Overseas       |
      | Status                   |
      | Title                    |
      | First Name               |
      | Middlename1              |
      | Middlename2              |
      | Middlename3              |
      | Middlename4              |
      | Surname                  |
      | Former Name              |
      | DOB                      |
      | Gender                   |
      | Country of Nationality 1 |
      | Country of Nationality 2 |
      | Country of Nationality 3 |
      | Further Information      |
      | Cancel                   |
      | Validate and Save        |
    When I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__PEPUKOROVERSEAS"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5640 - Is PEP checkbox is mandatory for PEP UK or Overseas"
    When I click button with label: "Cancel"
    And I click the customer node for role "Other Party"
    And I ensure checkbox id "checkbox_DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_IsPEP" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5638 - PEP UK or Overseas is Mandatory if Main Party Is PEP"
    When I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__PEPUKOROVERSEAS"
    And I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectPersonal__STATUS"
    And I enter value: "" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName"
    And I enter value: "" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Status is mandatory."
    And I should see message: "CFG-10021 - First Name is mandatory."
    And I should see message: "CFG-10021 - Surname is mandatory."
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Other Party')]"
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_OtherPartyId"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Title"
    And I enter value: "testtesttesttesttesttest22sttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename1"
    And I enter value: "testtesttesttesttesttest23sttesttesttesttesttesttetesttesttesttesttesttesttesttes3testtesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename2"
    And I enter value: "testtesttesttesttesttest24sttesttesttesttesttesttetesttesttesttesttesttesttesttes4testtesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename3"
    And I enter value: "testtesttesttesttesttest25sttesttesttesttesttesttetesttesttesttesttesttesttesttes5testtesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename4"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FormerName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FurtherInformation"
    And I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY1"
    And I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY2"
    And I select first value from dropdown list with id: "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY3"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__STATUS"
    And I ensure checkbox id "checkbox_DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_IsAlias" is selected
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__ASSOC_REASON"
    And I click button with label: "Validate and Save"
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_OtherPartyId" has "20" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Title" has "35" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename1" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename2" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename3" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename4" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FormerName" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_FurtherInformation" has "200" characters
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Other Party') and contains(text(),'VALIDATE')]" is not present
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | Area        | ASSOC_REASON        |
      | Brother     | ASSOC_REASON        |
      | Co-habits   | ASSOC_REASON        |
      | Daughter    | ASSOC_REASON        |
      | Divorced    | ASSOC_REASON        |
      | Father      | ASSOC_REASON        |
      | Married     | ASSOC_REASON        |
      | Mother      | ASSOC_REASON        |
      | Operational | ASSOC_REASON        |
      | Owns        | ASSOC_REASON        |
      | Rents       | ASSOC_REASON        |
      | Separated   | ASSOC_REASON        |
      | Shares      | ASSOC_REASON        |
      | Sister      | ASSOC_REASON        |
      | Son         | ASSOC_REASON        |
      | UK          | PEPUKOROVERSEAS     |
      | Overseas    | PEPUKOROVERSEAS     |
      | Suspect     | STATUS              |
      | Victim      | STATUS              |
      | Unknown     | STATUS              |
      | Male        | GENDER              |
      | Female      | GENDER              |
      | Transgender | GENDER              |
    And I assert dropdown "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY1" matches country names from the DB reference view
    And I assert dropdown "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY2" matches country names from the DB reference view
    And I assert dropdown "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY3" matches country names from the DB reference view
    When I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY1"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY2"
    And I select a random value from the dropdown with id "DISC_Disc_EditOtherSubjectPersonal__NATIONALITY3"
    And I ensure checkbox id "checkbox_DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_IsPEP" is selected
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Other Party') and contains(text(),'VALIDATE')]" is not present
    When I select date "2" days from now for field: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_dob"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10052 - DOB cannot be later than"
    When I select date "-2" days from now for field: "DISC_Disc_EditOtherSubjectPersonal__DISC_Disc_EditSubjectDetails_dob"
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
