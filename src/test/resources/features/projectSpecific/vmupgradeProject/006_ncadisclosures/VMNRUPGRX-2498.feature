#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2498 -Dheadless=false

@VMNRUPGRX-2498
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-2498] Disclosure >> Subjects >> Click Add Additional Subjects - Checkboxes are unchecked for the Subjects which have been added as Other party customers from multiple pages

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Checkboxes are not unchecked for the Subjects which have been added as Other party customers from multiple pages
    When I log into NetReveal as "<user>"
    And I hove over element with title: "Create New Case"
    And I click element by id: "EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over element with title: "People and businesses related to the case"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsVMEIM_CaseFraudSubjects_OtherAssociatedPartiesEIM_CaseFraudSubjects30"
    #1
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "1" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #2
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "2" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #3
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "3" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #4
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "4" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #5
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "5" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #6
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "6" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #7
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "7" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #8
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "8" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #9
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "9" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #10
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "10" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #11
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "11" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #12
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "12" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #13
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "13" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #14
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "14" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #15
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "15" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #16
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "16" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #17
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "17" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #18
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "18" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #19
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "19" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #20
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "20" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #21
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "21" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #22
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "22" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    #23
    And I click button with label: "VMEIM_OtherAssociatedPartiesVMEIM_CaseSubjects_LinkAssociatedParty2"
    And I enter value: "%a%" to text field with Id: "EIM__SearchAssocParty_Search__EIM__SearchAssocParty_AssocPartyName"
    And I click button with label: "Search"
    And I click on select link in row: "23" in table id: "EIM__SearchAssocParty_SearchResult_Generic_interactiveListTable"
    And I hove over Key Actions button
    And I click button with label: "DISC__uCreateDisclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__DISC_TYPE_DESCRIPTION"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click button with label: "DISC_Disc_RepSubjectsDISC_Disc_AddAdditionalSubject1"
    And I get table with name "DISC_AddAdditionalSubjects_1_listTable" and store in TABLE_CONTENT
    Then I assert that TABLE_CONTENT contains "22" rows
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
