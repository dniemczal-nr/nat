#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-964 -Dheadless=false

@VMNRUPGRX-964
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-964] - 9.Disclosures in Associated Party Details screen->9.1	Overview: Disclosures

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed and not displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I click the column with class "ASSOC_NAME_ID" in table "VMEIM_ListAssociatedPartiesMatching_interactiveListTable" and ensure it is sorted in descending order
    And I select the first available Associated Party on Associated Parties Page
    And I click element by id: "VMEIM_AssociatedPartySummary_Casestab"
    And I hover over element using xpath: "//*[@id='VMEIM_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink1']" and click element using xpath: "//*[@id='VMEIM_AssociatedPartySummary_CasesAML_SA_AssociatedPartyCase_CreateCaseLinkOneClickEIM_AssociatedPartyCase_CreateCaseLink20']"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[@title='[Alt+B] Back']"
    And I click on element with XPath: "//a[@title='[Alt+B] Back']"
    And I click element by id: "DISC__AssocPartyDisclosures_1tab"
    And I click element by id: "DISC__AssocPartyDisclosures_1_sort0"
    And I remember value at "//table[@id='DISC__AssocPartyDisclosures_1_listTable']//tr[@id='DISC__AssocPartyDisclosures_1row0']/td[contains(@class, 'cell_DISC_DisclosureID')]/span" and store it as "disclosureID"
    Then I get table with name "DISC__AssocPartyDisclosures_1_listTable" and check if provided columns exists
      | Disclosure ID     |
      | Date Created      |
      | Created By        |
      | Date Last Updated |
      | Last Updated By   |
      | Disclosure Status |
      | SAR ID            |
      | Assigned To       |
      | Filing Type       |
      | Disclosure Type   |
    And I get table with name "DISC__AssocPartyDisclosures_1_listTable" and store in TABLE_CONTENT
    And I extract and verify the presence of values in the table
      | field             | value         |
      | Disclosure Status | New           |
      | Disclosure ID     | $disclosureID |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter remembered disclosure id into field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1"
    And I click button with label: "Search"
    And I click on element with XPath: "//td[@class='cell_DISC_Search_Matching_ActionCode_1_1']/a[contains(text(),'Edit')]"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I click the column with class "ASSOC_NAME_ID" in table "VMEIM_ListAssociatedPartiesMatching_interactiveListTable" and ensure it is sorted in descending order
    And I select the first available Associated Party on Associated Parties Page
    And I click element by id: "DISC__AssocPartyDisclosures_1tab"
    And I get table with name "DISC__AssocPartyDisclosures_1_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value         |
      | Disclosure Status | New           |
      | Disclosure ID     | $disclosureID |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
