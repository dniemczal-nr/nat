#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-908" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-908
@aml_regression
@aml_regression_set_01
@jc_testing
@full_regression

Feature: [VMNRUPGRX-908] WFA AML SA - Case : Verify "Assign" Mass Action is available for any Active Status

  Background: Check if "Assign" Mass Action is available for any Active Status
    Given I open NetReveal Environment

  Scenario Outline: Check if "Assign" Mass Action is available for Under Investigation Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Under Investigation       |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Under Investigation                    |
      | To Status   | Under Investigation                    |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |

  Scenario Outline: Check if "Assign" Mass Action is available for Awaiting Information Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Awaiting Information      |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Awaiting Information                   |
      | To Status   | Awaiting Information                   |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |

  Scenario Outline: Check if "Assign" Mass Action is available for Referred Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Referred                  |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Referred                               |
      | To Status   | Referred                               |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |

  Scenario Outline: Check if "Assign" Mass Action is available for Disclosure in Progress Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Disclosure in progress    |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Disclosure in progress                 |
      | To Status   | Disclosure in progress                 |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |

  Scenario Outline: Check if 'Closed on' field is not updated in alert details screen - DAML Declined option
    When I wait here for: "3" seconds
    And I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click on checkbox with id: "checkbox_DISC_Disc_ReportDetails__DISC_Disc_DefenceRequested"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - TZ" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "180" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "10" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I wait here for: "10" seconds
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "5" seconds
    #And I click button with label: "Re-Send File Manually"
    #And I click on element with XPath: "//a[contains(@id,'VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually') or contains(normalize-space(.),'ReSend Disclosure Manually') or contains(normalize-space(.),'Re-Send File Manually')]"
    #And I wait here for: "5" seconds
    #And I click on element with XPath: "//a[normalize-space()='Update SAR Id' or contains(@id,'UpdateSAR')]"
    #And I click on element with XPath: "//*[self::a or self::button][contains(normalize-space(.),'Update SAR') or contains(@id,'UpdateSAR') or contains(@onclick,'UpdateSAR')]"
    #And I wait here for: "5" seconds
    #And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    #And I click button with label: "Save"
    #And I click element by id: "DISC_VM_UpdateSAR_ID_ManualDISC_AcknowledgeSave2"
    #Then I should see message: "CFG-20009 - Workflow action completed."
    #And I wait here for: "5" seconds
    #And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    #And I click on element with XPath: "//*[self::a or self::button][contains(normalize-space(.),'Update DAML Response') or contains(@id,'UpdateDAML') or contains(@onclick,'UpdateDAML')]"
    #And I wait here for: "5" seconds
    #And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    #And I enter value: "test_daml" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    #And I click button with label: "Save"
    #And I click on element with XPath: "//a[contains(@id,'VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2') or contains(normalize-space(.),'ReSend Disclosure Manually') or contains(normalize-space(.),'Re-Send File Manually')]"
    #And I click on element with XPath: "//*[self::a or self::button or self::input][contains(@id,'ReSendDisclosureManually') or contains(@value,'Re-Send File Manually') or contains(normalize-space(.),'Re-Send File Manually')]"
    And I click on element with XPath: "//a[@id='VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2']"
    #And I wait here for: "5" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    #And I click on element with XPath: "//*[self::a or self::button][contains(normalize-space(.),'Update SAR') or contains(@id,'UpdateSAR') or contains(@onclick,'UpdateSAR')]"
    #And I wait here for: "5" seconds
    #And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSAR_ID_Manual__DISC_Acknowledge_SARID_1"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click element by id: "DISC_VM_UpdateSARID_DAMLDISC_AcknowledgeSave2"
    #And I click element by id: "DISC_VM_UpdateSAR_ID_ManualDISC_AcknowledgeSave2"
    #And I wait here for: "5" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    #And I click on element with XPath: "//*[self::a or self::button][contains(normalize-space(.),'Update DAML Response') or contains(@id,'UpdateDAML') or contains(@onclick,'UpdateDAML')]"
    #And I wait here for: "5" seconds
    #And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Declined" from dropdown list with name: "DISC_UpdateDAML__DISC_DAML_Response"
    And I enter value: "test_daml" to text field with Id: "DISC_UpdateDAML__DISC_DAML_Comments"
    And I click button with label: "Save"

    Examples:
      | user            |
      | admin           |

  Scenario Outline: Check if "Assign" Mass Action is available for Disclosure in DAML Declined Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | DAML Declined             |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | DAML Declined                          |
      | To Status   | DAML Declined                          |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |

  Scenario Outline: Check if "Assign" Mass Action is available for Disclosure in DAML Declined Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Moratorium                |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Moratorium                             |
      | To Status   | Moratorium                             |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |

  Scenario Outline: Check if "Assign" Mass Action is available for Under Investigation Status, AML - DAML Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | AML - DAML          |
      | Status        | Under Investigation |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Under Investigation                    |
      | To Status   | Under Investigation                    |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |

  Scenario Outline: Check if "Assign" Mass Action is available for Under Investigation Status, AML - Legal Order Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | AML - Legal Order   |
      | Status        | Under Investigation |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Under Investigation                    |
      | To Status   | Under Investigation                    |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |

  Scenario Outline: Check if "Assign" Mass Action is available for Under Investigation Status, AML - Manual SAR Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | AML - Manual SAR    |
      | Status        | Under Investigation |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Under Investigation                    |
      | To Status   | Under Investigation                    |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
