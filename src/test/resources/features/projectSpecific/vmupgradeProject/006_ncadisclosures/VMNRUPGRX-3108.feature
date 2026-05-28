#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3108 -Dheadless=false

@VMNRUPGRX-3108
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-3108] - Group Work >> All Disclosures >> Under View >> Click on Audit log -> For DAML Declined, DAML Assumed, DAML Granted disclosure, Comment is not capturing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if comment is capturing for DAML Declined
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
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Defence') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "120" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "5" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I enter value: "test-tz-comment" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                          |
      | Action  | Update DAML Response           |
      | Comment | DAML Declined. test-tz-comment |

    Examples:
      | user          |
      | test_lpe_supr |

  Scenario Outline: Check if comment is capturing for  DAML Assumed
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
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Defence') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "120" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "5" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I enter value: "test-tz-comment-assumed" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                 |
      | Action  | Update DAML Response                  |
      | Comment | DAML Assumed. test-tz-comment-assumed |

    Examples:
      | user          |
      | test_lpe_supr |

  Scenario Outline: Check if comment is capturing for  DAML Granted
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
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Defence') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(@class,'node') and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "120" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "5" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Granted" from dropdown list with name: "DAML_RESPONSE"
    And I enter value: "test-tz-comment-Granted" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                 |
      | Action  | Update DAML Response                  |
      | Comment | DAML Granted. test-tz-comment-Granted |

    Examples:
      | user          |
      | test_lpe_supr |
