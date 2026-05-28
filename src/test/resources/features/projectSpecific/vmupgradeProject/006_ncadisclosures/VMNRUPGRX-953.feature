#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-953" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-953
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-953] 6. Defence Requested

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create and checking NCA Disclosure behaviour with Defence Requested
    When I log into NetReveal as "<user>"
    And I wait here for: "3" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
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
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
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
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID" is mandatory
    And I assert that field with id "DISC_VM_UpdateSARID_DAML__DISC_DAMLExpectedDate" is mandatory
    When I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                |
      | Disclosure ID     | {disclosureID}       |
      | Created By        | VM LPE Manager Test  |
      | Last Updated By   | VM LPE Manager Test  |
      | Disclosure Status | Awaiting DAML        |
      | Assigned To       | VM LPE Manager Test  |
      | Filing Type       | DAML                 |
      | Disclosure Type   | PoCA                 |
      | View-Preview      | View                 |
      | Action            | Update DAML Response |
    When I click button with label: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_UpdateDAML__DAML_RESPONSE        |
      | DISC_UpdateDAML__DISC_DAML_Comments   |
      | null_spanicon                         |
      | DISC_UpdateDAMLDISC_DAMLResponseSave1 |
    #5
    When I click button with label: "Save"
    Then I should see message: "WRN5699 - DAML Response is Mandatory"
    And I assert that field with id "DISC_UpdateDAML__DAML_RESPONSE" is mandatory
    When I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Granted" from dropdown list with name: "DAML_RESPONSE"
    #7
    When I select a random value from the dropdown with id "DISC_UpdateDAML__DAML_RESPONSE"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab      |
      | hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0 |
    #8
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value        |
      | Disclosure Status | DAML Assumed |
    And I assert that Case status is "DAML Assumed" on Case Details Page
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user         |
      | test_lpe_mgr |

  Scenario Outline: Create and checking NCA Disclosure behaviour with Defence Requested - Update Moratorium Response - DAML Assumed
    When I log into NetReveal as "<user>"
    And I wait here for: "3" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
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
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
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
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID" is mandatory
    And I assert that field with id "DISC_VM_UpdateSARID_DAML__DISC_DAMLExpectedDate" is mandatory
    When I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                |
      | Disclosure ID     | {disclosureID}       |
      | Created By        | VM LPE Manager Test  |
      | Last Updated By   | VM LPE Manager Test  |
      | Disclosure Status | Awaiting DAML        |
      | Assigned To       | VM LPE Manager Test  |
      | Filing Type       | DAML                 |
      | Disclosure Type   | PoCA                 |
      | View-Preview      | View                 |
      | Action            | Update DAML Response |
    When I click button with label: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_UpdateDAML__DAML_RESPONSE        |
      | DISC_UpdateDAML__DISC_DAML_Comments   |
      | null_spanicon                         |
      | DISC_UpdateDAMLDISC_DAMLResponseSave1 |
    #5
    When I click button with label: "Save"
    Then I should see message: "WRN5699 - DAML Response is Mandatory"
    And I assert that field with id "DISC_UpdateDAML__DAML_RESPONSE" is mandatory
    When I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Granted" from dropdown list with name: "DAML_RESPONSE"
    #7
    When I select a random value from the dropdown with id "DISC_UpdateDAML__DAML_RESPONSE"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab      |
      | hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0 |
    #8
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value         |
      | Disclosure Status | DAML Declined |
    And I assert that Case status is "DAML Declined" on Case Details Page
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_EnteringMoratorium__DISC_Moratorium_Due_Date        |
      | DISC_EnteringMoratorium__DISC_Moratorium_Comments        |
      | null_spanicon                                            |
      | DISC_EnteringMoratoriumDISC_EnterMoratoriumResponseSave1 |
    #11
    And I assert that field with id "DISC_EnteringMoratorium__DISC_Moratorium_Due_Date" is mandatory
    When I click button with label: "Save"
    #12
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value                      |
      | Action | Update Moratorium Response |
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_UpdateMoratoriumResponse__MORATORIUM_RESPONSE        |
      | null_spanicon                                             |
      | DISC_UpdateMoratoriumResponseDISC_MoratoriumResponseSave1 |
    And I assert that value at "//*[@id='sectionContent-section4000']/form/table/tbody/tr/td[2]/span[1]/label" equals "Date"
    And I assert that field with id "DISC_UpdateMoratoriumResponse__MORATORIUM_RESPONSE" is mandatory
    When I click button with label: "Save"
    Then I should see message: "WRN5698 - Moratorium Response is Mandatory"
    When I select value: "DAML Assumed" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I select value: "DAML Declined" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I select value: "DAML Granted" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab      |
      | hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0 |
    #15
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value        |
      | Disclosure Status | DAML Assumed |
    And I assert that Case status is "DAML Assumed" on Case Details Page
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user         |
      | test_lpe_mgr |

  Scenario Outline: Create and checking NCA Disclosure behaviour with Defence Requested - Update Moratorium Response - DAML Granted
    When I log into NetReveal as "<user>"
    And I wait here for: "3" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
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
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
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
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID" is mandatory
    And I assert that field with id "DISC_VM_UpdateSARID_DAML__DISC_DAMLExpectedDate" is mandatory
    When I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                |
      | Disclosure ID     | {disclosureID}       |
      | Created By        | VM LPE Manager Test  |
      | Last Updated By   | VM LPE Manager Test  |
      | Disclosure Status | Awaiting DAML        |
      | Assigned To       | VM LPE Manager Test  |
      | Filing Type       | DAML                 |
      | Disclosure Type   | PoCA                 |
      | View-Preview      | View                 |
      | Action            | Update DAML Response |
    When I click button with label: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_UpdateDAML__DAML_RESPONSE        |
      | DISC_UpdateDAML__DISC_DAML_Comments   |
      | null_spanicon                         |
      | DISC_UpdateDAMLDISC_DAMLResponseSave1 |
    #5
    When I click button with label: "Save"
    Then I should see message: "WRN5699 - DAML Response is Mandatory"
    And I assert that field with id "DISC_UpdateDAML__DAML_RESPONSE" is mandatory
    When I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Granted" from dropdown list with name: "DAML_RESPONSE"
    #7
    When I select a random value from the dropdown with id "DISC_UpdateDAML__DAML_RESPONSE"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab      |
      | hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0 |
    #8
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value         |
      | Disclosure Status | DAML Declined |
    And I assert that Case status is "DAML Declined" on Case Details Page
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_EnteringMoratorium__DISC_Moratorium_Due_Date        |
      | DISC_EnteringMoratorium__DISC_Moratorium_Comments        |
      | null_spanicon                                            |
      | DISC_EnteringMoratoriumDISC_EnterMoratoriumResponseSave1 |
    #11
    And I assert that field with id "DISC_EnteringMoratorium__DISC_Moratorium_Due_Date" is mandatory
    When I click button with label: "Save"
    #12
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value                      |
      | Action | Update Moratorium Response |
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_UpdateMoratoriumResponse__MORATORIUM_RESPONSE        |
      | null_spanicon                                             |
      | DISC_UpdateMoratoriumResponseDISC_MoratoriumResponseSave1 |
    And I assert that value at "//*[@id='sectionContent-section4000']/form/table/tbody/tr/td[2]/span[1]/label" equals "Date"
    And I assert that field with id "DISC_UpdateMoratoriumResponse__MORATORIUM_RESPONSE" is mandatory
    When I click button with label: "Save"
    Then I should see message: "WRN5698 - Moratorium Response is Mandatory"
    When I select value: "DAML Assumed" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I select value: "DAML Declined" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I select value: "DAML Granted" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab      |
      | hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0 |
    #15
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Granted" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value        |
      | Disclosure Status | DAML Granted |
    And I assert that Case status is "DAML Granted" on Case Details Page
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user         |
      | test_lpe_mgr |

  Scenario Outline: Create and checking NCA Disclosure behaviour with Defence Requested - Update Moratorium Response - DAML Declined
    When I log into NetReveal as "<user>"
    And I wait here for: "3" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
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
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - TZ" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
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
    When I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID" is mandatory
    And I assert that field with id "DISC_VM_UpdateSARID_DAML__DISC_DAMLExpectedDate" is mandatory
    When I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                |
      | Disclosure ID     | {disclosureID}       |
      | Created By        | VM LPE Manager Test  |
      | Last Updated By   | VM LPE Manager Test  |
      | Disclosure Status | Awaiting DAML        |
      | Assigned To       | VM LPE Manager Test  |
      | Filing Type       | DAML                 |
      | Disclosure Type   | PoCA                 |
      | View-Preview      | View                 |
      | Action            | Update DAML Response |
    When I click button with label: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_UpdateDAML__DAML_RESPONSE        |
      | DISC_UpdateDAML__DISC_DAML_Comments   |
      | null_spanicon                         |
      | DISC_UpdateDAMLDISC_DAMLResponseSave1 |
    #5
    When I click button with label: "Save"
    Then I should see message: "WRN5699 - DAML Response is Mandatory"
    And I assert that field with id "DISC_UpdateDAML__DAML_RESPONSE" is mandatory
    When I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I select value: "DAML Granted" from dropdown list with name: "DAML_RESPONSE"
    #7
    When I select a random value from the dropdown with id "DISC_UpdateDAML__DAML_RESPONSE"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab      |
      | hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0 |
    #8
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value         |
      | Disclosure Status | DAML Declined |
    And I assert that Case status is "DAML Declined" on Case Details Page
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_EnteringMoratorium__DISC_Moratorium_Due_Date        |
      | DISC_EnteringMoratorium__DISC_Moratorium_Comments        |
      | null_spanicon                                            |
      | DISC_EnteringMoratoriumDISC_EnterMoratoriumResponseSave1 |
    #11
    And I assert that field with id "DISC_EnteringMoratorium__DISC_Moratorium_Due_Date" is mandatory
    When I click button with label: "Save"
    #12
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value                      |
      | Action | Update Moratorium Response |
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with the following ids
      | DISC_UpdateMoratoriumResponse__MORATORIUM_RESPONSE        |
      | null_spanicon                                             |
      | DISC_UpdateMoratoriumResponseDISC_MoratoriumResponseSave1 |
    And I assert that value at "//*[@id='sectionContent-section4000']/form/table/tbody/tr/td[2]/span[1]/label" equals "Date"
    And I assert that field with id "DISC_UpdateMoratoriumResponse__MORATORIUM_RESPONSE" is mandatory
    When I click button with label: "Save"
    Then I should see message: "WRN5698 - Moratorium Response is Mandatory"
    When I select value: "DAML Assumed" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I select value: "DAML Declined" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I select value: "DAML Granted" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab      |
      | hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0 |
    #15
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value        |
      | Disclosure Status | DAML Declined - Asset Restriction |
    And I assert that Case status is "DAML Declined - Asset Restriction" on Case Details Page
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user         |
      | test_lpe_mgr |
