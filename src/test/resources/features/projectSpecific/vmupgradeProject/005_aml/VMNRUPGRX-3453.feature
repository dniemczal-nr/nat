#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3453" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3453
@aml_regression
@full_regression

Feature: [VMNRUPGRX-3453] - In Open AML Alert section, able to see the active alert itself which is in linked status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that alert with status "Linked - DAML Assumed" is not displayed in Open AML Alert section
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
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Assumed" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "Current Alerts"
    And I remember Alert Identifier from first row in Current Alerts tab on Case Details Page
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked-DAML Assumed"
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And I get table with name "EIM_HomePageMyOpenAlerts_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field            | value    |
      | Alert Identifier | $alertId |

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |

  Scenario Outline: Verify that alert with status "Linked - DAML Granted" is not displayed in Open AML Alert section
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
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Granted" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "Current Alerts"
    And I remember Alert Identifier from first row in Current Alerts tab on Case Details Page
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked-DAML Granted"
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And I get table with name "EIM_HomePageMyOpenAlerts_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field            | value    |
      | Alert Identifier | $alertId |

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |

  Scenario Outline: Verify that alert with status "Linked - DAML Declined" is not displayed in Open AML Alert section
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
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "Current Alerts"
    And I remember Alert Identifier from first row in Current Alerts tab on Case Details Page
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked-DAML Declined"
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And I get table with name "EIM_HomePageMyOpenAlerts_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field            | value    |
      | Alert Identifier | $alertId |

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |

  Scenario Outline: Verify that alert with status "Linked - Moratorium" is not displayed in Open AML Alert section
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
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Save"
    And I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "Current Alerts"
    And I remember Alert Identifier from first row in Current Alerts tab on Case Details Page
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked-Moratorium"
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And I get table with name "EIM_HomePageMyOpenAlerts_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field            | value    |
      | Alert Identifier | $alertId |

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |

  Scenario Outline: Verify that alert with status "Linked - DAML Declined - Asset Restriction" is not displayed in Open AML Alert section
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
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - AB" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "DISC_step5_Property__DISC_PropertyDesc"
    And I enter value: "123" to text field with Id: "DISC_step5_Property__DISC_PropertyValue"
    And I select a random value from the dropdown with id "DISC_step5_Property__DISC_CURRENCY"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Description" is selected
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Description') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - AB" to text field with Id: "VMDISC_step5_LocationDescription__VMDISC_LocationDesc"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    Then I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Re-Send File Manually"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "DAML_RESPONSE"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Save"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I select value: "DAML Declined" from dropdown list with name: "MORATORIUM_RESPONSE"
    And I click button with label: "Save"
    And I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "Current Alerts"
    And I remember Alert Identifier from first row in Current Alerts tab on Case Details Page
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked-DAML Declined - Asset Restriction"
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And I get table with name "EIM_HomePageMyOpenAlerts_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field            | value    |
      | Alert Identifier | $alertId |

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |