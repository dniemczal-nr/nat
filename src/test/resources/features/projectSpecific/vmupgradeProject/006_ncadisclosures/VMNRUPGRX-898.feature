#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-898 -Dheadless=false

@VMNRUPGRX-898
@ncadisclosures_regression
@full_regression

@mk_testing
Feature: [VMNRUPGRX-898] - NCA Disclosure-DAML : Approved - Send File - Submitted

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on DAML Case with AML SA Alert is Linked
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    When I click on element with XPath: "//div[contains(@id,'RepDetailsAndReason')]//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(text(),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[contains(@id,'RepDetailsAndReason')]//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space()='Reasons']"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Defence') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - MK" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - MK" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - MK" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
      | test_lpe_risksysmgr |
      | test_lpe_risksysmgr |
      | test_lpe_risksysmgr |
      | test_lpe_risksysmgr |

#  Scenario Outline: Verify NCA workflow Action on "Send File" WFA button of Disclosure
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Disclosures"
#    And I am providing and submitting a search criteria on All Disclosures:
#      | field             | value      |
#      | Created Date From | 01/01/2015 |
#      | Disclosure Status | Approved   |
#    And I remember first disclosure on All Disclosures Page
#    Then I assert that remembered disclosure has status "Approved"
#    And I choose option Send File for remembered disclosure
#    And I am providing and submitting a search criteria on All Disclosures:
#      | field             | value      |
#      | Created Date From | 01/01/2015 |
#      | Disclosure Status | Submitted  |
#    And I assert that remembered disclosure has status "Submitted"
#    And I open audit log for remembered disclosure
#    And I enter value: "01/01/2015" to text field with Id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
#    And I click button with label: "Search"
#    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
#    And I extract and verify the presence of values in the table
#      | field       | value                |
#      | Action      | Send File            |
#      | From Status | Approved             |
#      | To Status   | Submitted            |
#      | Reason      | Disclosure Submitted |
#    And I logout
#
#    Examples:
#      | user         |
#      | test_lpe_inv |
#      | test_lpe_risksysmgr |
#      | test_lpe_snrinv     |
#      | test_live_supr      |
#      | test_live_mgr       |