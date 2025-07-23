#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3165" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3165
@aml_regression
@full_regression

Feature: [VMNRUPGRX-3165] - Disclosure status with Reported and closed -> Alert linked with disclosure is updating to Linked reported and closed but it is not updating in the alert's and case audit log

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that alert and case audit log are updated with closed dates
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click element by id: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM CUSTOMERS c LEFT JOIN CUSTOMER_DYNAMIC cd ON c.CUSTOMER_ID = cd.CUSTOMER_ID WHERE (c.CUSTOMER_TYPE_CODE = 'P' AND cd.PEP_FLAG IS NULL) OR (c.CUSTOMER_TYPE_CODE = 'C' AND c.COMPANY_NAME IS NOT NULL) |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"]"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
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
    And I wait here for: "2" seconds
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSAR_ID_Manual__DISC_Acknowledge_SARID_1"
    And I click button with label: "Save"
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value               |
      | Action    | Update SAR Id       |
      | To Status | Reported and Closed |
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "Current Alerts"
    And I remember Alert Identifier from first row in Current Alerts tab on Case Details Page
    And I select the first available alert on Case Details Page
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                      |
      | Action    | Update SAR Id              |
      | To Status | Linked-Reported and Closed |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click button with label: "Search"
    And I click on element with XPath: "//table[@id='DISC_VM_SearchDisclosuresSearchDisclosuresMatching_1_listTable']//tr[@id='DISC_VM_SearchDisclosuresSearchDisclosuresMatching_1row0']//td[contains(@class, 'cell_DISC_Search_Matching_AuditView_1_1')]/a[span[text()='Audit Log']]"
    And I click element by id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__TO"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value               |
      | Action    | Update SAR Id       |
      | To Status | Reported and Closed |

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |
