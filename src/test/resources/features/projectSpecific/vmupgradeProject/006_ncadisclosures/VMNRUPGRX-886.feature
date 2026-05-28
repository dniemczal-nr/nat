#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-886 -Dheadless=false

@VMNRUPGRX-886
@ncadisclosures_regression2
@ncadisclosures_regression_set_01
@full_regression

Feature: [VMNRUPGRX-886] - NCA Submission Successful

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on SA Case
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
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
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |

  Scenario Outline: Approve disclosure
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[contains(@id,'DISC_KEY')]"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
    And I select the first available case to edit on All Disclosures Page
    And I click button with label: "Approve"
    And I logout

    Examples:
      | user          |
      | test_lpe_supr |

  Scenario Outline: Send file for disclosure
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
    And I choose option Send File for remembered disclosure
    And I wait here for: "60" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[contains(@id,'DISC_KEY')]"
    And I click button with label: "Search"
    And I open audit log for remembered disclosure
    And I enter value: "01/01/2015" to text field with Id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    And I extract and verify the presence of values in the table
      | field       | value               |
      | Action      | Update SAR Id       |
      | From Status | Submitted           |
      | To Status   | Reported and Closed |
      | Reason      | SAR ID Received     |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
    And I select the first available case on All Disclosures Page
    And I click on Audit button on Case Details Page
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    And I extract and verify the presence of values in the table
      | field       | value                  |
      | Action      | Update SAR Id          |
      | From Status | Disclosure in progress |
      | To Status   | Reported and Closed    |
      | Reason      | SAR ID Received        |
    Examples:
      | user         |
      | test_lpe_inv |

  Scenario Outline: Create Disclosure on DAML Case
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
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
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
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
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |

  Scenario Outline: Approve disclosure
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[contains(@id,'DISC_KEY')]"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
    And I select the first available case to edit on All Disclosures Page
    And I click button with label: "Approve"
    And I logout

    Examples:
      | user          |
      | test_lpe_supr |

  Scenario Outline: Send file for disclosure
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
    And I choose option Send File for remembered disclosure
    And I wait here for: "80" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I put value from "disclosureID" into field at "//*[contains(@id,'DISC_KEY')]"
    And I click button with label: "Search"
    And I open audit log for remembered disclosure
    And I enter value: "01/01/2015" to text field with Id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    And I extract and verify the presence of values in the table
      | field       | value           |
      | Action      | Update SAR Id   |
      | From Status | Submitted       |
      | To Status   | Awaiting DAML   |
      | Reason      | SAR ID Received |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
    And I select the first available case on All Disclosures Page
    And I click on Audit button on Case Details Page
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    And I extract and verify the presence of values in the table
      | field       | value                  |
      | Action      | Update SAR Id          |
      | From Status | Disclosure In Progress |
      | To Status   | Disclosure In Progress |
      | Reason      | SAR ID Received        |
    Examples:
      | user         |
      | test_lpe_inv |
