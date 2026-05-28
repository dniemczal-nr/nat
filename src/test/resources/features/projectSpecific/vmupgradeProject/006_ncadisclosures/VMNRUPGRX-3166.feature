#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3166 -Dheadless=false

@VMNRUPGRX-3166
@ncadisclosures_regression
@ncadisclosures_regression_set_06
@full_regression

Feature: [VMNRUPGRX-3166] - Investigator role/Senior investigator role don’t have access to edit disclosure, when status is Rework Required

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create NCA Disclosures
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Rework Required"

    Examples:
      | user                |
      | test_lpe_supr       |

Scenario Outline: Check if user can click Edit option on All Disclosures page when status is Rework Required
    When I log into NetReveal as "<user>"
    #Status Rework Required
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Status | Rework Required |
    Then I assert that I can click Edit option on All Disclosures page
    Then I see success notification
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_risksysmgr |
      | test_lpe_snrinv     |
      | test_live_supr      |
      | test_live_mgr       |
