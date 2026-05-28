#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-968" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-968
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-968] - 2 New NCA Disclosure ->2.2.3 Edit Main Party Details(Person)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 2: Edit Main Party Details(Customer Personal)
    When I log into NetReveal as "<user>"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS WHERE CUSTOMER_TYPE_CODE='P' |
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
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
    And I click the customer node for role "Main Party"
    Then I assert that I can see any element with the following texts
      | Main Party Name          |
      | Subject Type             |
      | Known LEA Interest       |
      | LEA Interest Location    |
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
    When I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__LEAINTEREST_LOCATION"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5639 - Known LEA Interest checkbox is mandatory for LEA Interest Location"
    When I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__PEPUKOROVERSEAS"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5640 - Is PEP checkbox is mandatory for PEP UK or Overseas"
    When I click button with label: "Cancel"
    And I click the customer node for role "Main Party"
    And I ensure checkbox id "checkbox_DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_KnownLEAInteres" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5637 - LEA Interest Location is Mandatory if Known LEA Interest is checked"
    When I ensure checkbox id "checkbox_DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_IsPEP" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5638 - PEP UK or Overseas is Mandatory if Main Party Is PEP"
    When I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__LEAINTEREST_LOCATION"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__PEPUKOROVERSEAS"
    And I select first value from dropdown list with id: "DISC_Disc_EditMainSubjectPersonal__STATUS"
    And I enter value: "" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName"
    And I enter value: "" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Status is mandatory."
    And I should see message: "CFG-10021 - First Name is mandatory."
    And I should see message: "CFG-10021 - Surname is mandatory."
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Main Party')]"
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Title"
    And I enter value: "testtesttesttesttesttest22sttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename1"
    And I enter value: "testtesttesttesttesttest23sttesttesttesttesttesttetesttesttesttesttesttesttesttes3testtesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename2"
    And I enter value: "testtesttesttesttesttest24sttesttesttesttesttesttetesttesttesttesttesttesttesttes4testtesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename3"
    And I enter value: "testtesttesttesttesttest25sttesttesttesttesttesttetesttesttesttesttesttesttesttes5testtesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename4"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FormerName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FurtherInformation"
    And I select first value from dropdown list with id: "DISC_Disc_EditMainSubjectPersonal__NATIONALITY1"
    And I select first value from dropdown list with id: "DISC_Disc_EditMainSubjectPersonal__NATIONALITY2"
    And I select first value from dropdown list with id: "DISC_Disc_EditMainSubjectPersonal__NATIONALITY3"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__STATUS"
    And I click button with label: "Validate and Save"
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Title" has "35" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename1" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename2" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename3" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename4" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FormerName" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FurtherInformation" has "200" characters
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]" is not present
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME  |
      | GBNI        | LEAINTEREST_LOCATION |
      | Overseas    | LEAINTEREST_LOCATION |
      | UK          | PEPUKOROVERSEAS      |
      | Overseas    | PEPUKOROVERSEAS      |
      | Suspect     | STATUS               |
      | Victim      | STATUS               |
      | Unknown     | STATUS               |
      | Male        | GENDER               |
      | Female      | GENDER               |
      | Transgender | GENDER               |
    And I assert dropdown "DISC_Disc_EditMainSubjectPersonal__NATIONALITY1" matches country names from the DB reference view
    And I assert dropdown "DISC_Disc_EditMainSubjectPersonal__NATIONALITY2" matches country names from the DB reference view
    And I assert dropdown "DISC_Disc_EditMainSubjectPersonal__NATIONALITY3" matches country names from the DB reference view
    When I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__NATIONALITY1"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__NATIONALITY2"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__NATIONALITY3"
    And I ensure checkbox id "checkbox_DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_KnownLEAInteres" is selected
    And I ensure checkbox id "checkbox_DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_IsPEP" is selected
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]" is not present
    When I select date "2" days from now for field: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_dob"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10052 - DOB cannot be later than"
    When I select date "-2" days from now for field: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_dob"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify section and actions at Step 2: Edit Main Party Details(Associated Party Personal)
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
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click the customer node for role "Main Party"
    Then I assert that I can see any element with the following texts
      | Main Party Name          |
      | Subject Type             |
      | Known LEA Interest       |
      | LEA Interest Location    |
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
    When I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__LEAINTEREST_LOCATION"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5639 - Known LEA Interest checkbox is mandatory for LEA Interest Location"
    When I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__PEPUKOROVERSEAS"
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5640 - Is PEP checkbox is mandatory for PEP UK or Overseas"
    When I click button with label: "Cancel"
    And I click the customer node for role "Main Party"
    And I ensure checkbox id "checkbox_DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_KnownLEAInteres" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5637 - LEA Interest Location is Mandatory if Known LEA Interest is checked"
    When I ensure checkbox id "checkbox_DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_IsPEP" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "WRN5638 - PEP UK or Overseas is Mandatory if Main Party Is PEP"
    When I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__LEAINTEREST_LOCATION"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__PEPUKOROVERSEAS"
    And I select first value from dropdown list with id: "DISC_Disc_EditMainSubjectPersonal__STATUS"
    And I enter value: "" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName"
    And I enter value: "" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Status is mandatory."
    And I should see message: "CFG-10021 - First Name is mandatory."
    And I should see message: "CFG-10021 - Surname is mandatory."
    And I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node selected' and contains(text(),'Main Party')]"
    When I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Title"
    And I enter value: "testtesttesttesttesttest22sttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename1"
    And I enter value: "testtesttesttesttesttest23sttesttesttesttesttesttetesttesttesttesttesttesttesttes3testtesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename2"
    And I enter value: "testtesttesttesttesttest24sttesttesttesttesttesttetesttesttesttesttesttesttesttes4testtesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename3"
    And I enter value: "testtesttesttesttesttest25sttesttesttesttesttesttetesttesttesttesttesttesttesttes5testtesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename4"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FormerName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FurtherInformation"
    And I select first value from dropdown list with id: "DISC_Disc_EditMainSubjectPersonal__NATIONALITY1"
    And I select first value from dropdown list with id: "DISC_Disc_EditMainSubjectPersonal__NATIONALITY2"
    And I select first value from dropdown list with id: "DISC_Disc_EditMainSubjectPersonal__NATIONALITY3"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__STATUS"
    And I click button with label: "Validate and Save"
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FirstName" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Title" has "35" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename1" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename2" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename3" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Middlename4" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_Surname" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FormerName" has "80" characters
    And I check that text field with Id: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_FurtherInformation" has "200" characters
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]" is not present
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME  |
      | GBNI        | LEAINTEREST_LOCATION |
      | Overseas    | LEAINTEREST_LOCATION |
      | UK          | PEPUKOROVERSEAS      |
      | Overseas    | PEPUKOROVERSEAS      |
      | Suspect     | STATUS               |
      | Victim      | STATUS               |
      | Unknown     | STATUS               |
      | Male        | GENDER               |
      | Female      | GENDER               |
      | Transgender | GENDER               |
    And I assert dropdown "DISC_Disc_EditMainSubjectPersonal__NATIONALITY1" matches country names from the DB reference view
    And I assert dropdown "DISC_Disc_EditMainSubjectPersonal__NATIONALITY2" matches country names from the DB reference view
    And I assert dropdown "DISC_Disc_EditMainSubjectPersonal__NATIONALITY3" matches country names from the DB reference view
    When I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__NATIONALITY1"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__NATIONALITY2"
    And I select a random value from the dropdown with id "DISC_Disc_EditMainSubjectPersonal__NATIONALITY3"
    And I ensure checkbox id "checkbox_DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_KnownLEAInteres" is selected
    And I ensure checkbox id "checkbox_DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_IsPEP" is selected
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]" is not present
    When I select date "2" days from now for field: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_dob"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10052 - DOB cannot be later than"
    When I select date "-2" days from now for field: "DISC_Disc_EditMainSubjectPersonal__DISC_Disc_EditSubjectDetails_dob"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
