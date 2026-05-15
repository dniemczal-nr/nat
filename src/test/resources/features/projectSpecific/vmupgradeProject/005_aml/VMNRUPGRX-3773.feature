#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-3773" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3773
@aml_regression
@aml_regression_set_03
@jc_testing
@full_regression

Feature: [VMNRUPGRX-3773]  [NU-2570] For Linked - Reported and Closed status Alert, 'Assigned By' is updated to system user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if For Linked - Reported and Closed status Alert, 'Assigned By' is updated to system user
    When I log into NetReveal as "<user>"
    And I hove over element with title: "Create New Alert"
    And I click element by id: "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20"
    And I enter value: "tz test 3773" to text field with Id: "VMAML__ManualAlertDetails_v32__AML__AlertDescription_Edit_v32"
    And I click button with label: "Save"
    And I hove over element with title: "People and businesses related to the alert"
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedCustomersEIM_AlertDetailsAssembleViewCaseInformation_Subjects0"
    And I click button with label: "EIM_AlertCustomersEIM_AlertSubjects_LinkCustomer2"
    And I enter value: "%c%" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on element with XPath: "//tbody/tr/td[2]/a"
    And I click button with label: "AML__uLinkAlertToNewCase"
    And I select value: "Alert must be Reported" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit_GetNextAlert_LinkAlToCase__EIM_Comment"
    And I click on element with XPath: "//td[.//label[text()='Action on Save']]//span[contains(@class,'pairRight')]//label[text()='Go to case details']"
    And I click button with label: "Save"
    And I generate random value with prefix: "tz-" and enter it to the field with id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM" and store as variable: "caseName"
    And I enter value: "tz case 3773" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Virgin Money AMLA" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I enter date value with offset 5 days to text field with id: "VMAML__CreateCaseStep2_v32_SA__VMAML__DueDate_Edit_v32_SA"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over element with title: "People and businesses related to the case"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects_AssociatedCustomersEIM_CaseFraudSubjects0"
    And I click button with label: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I enter value: "%c%" to text field with Id: "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on element with XPath: "//tbody/tr/td[2]/a"
    And I hove over Key Actions button
    And I click button with label: "DISC__uCreateDisclosure"
    And I select first value from dropdown list with name: "MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I wait here for: "3" seconds
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I click on element with XPath: "//div[@id='outerSectionDISC_ReportingSource']//span[contains(@class,'collapsed')]"
    And I wait here for: "5" seconds
    And I click on element with XPath: "(//div[@id='DISC_ReportingSource']//a[contains(@href,'screen/view.do')])[1]"
    And I wait here for: "5" seconds
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Main Party') and contains(text(),'VALIDATE')]"
    And I wait here for: "5" seconds
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'collapsed')]"
    And I wait here for: "5" seconds
    And I click on element with XPath: "(//div[@id='DISC_RepDetailsAndReason']//a[contains(@href,'screen/view.do')])[1]"
    And I wait here for: "5" seconds
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'collapsed')]"
    And I wait here for: "5" seconds
    #And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I click on element with XPath: "(//div[@id='DISC_RepDetailsAndReason']//a[contains(@href,'screen/view.do')])[2]"
    And I wait here for: "5" seconds
    And I click on element with XPath: "//textarea[@id='DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "test" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    When I click button with label: "Send for Approval"
    And I logout
    And I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value from variable: "caseName" into the field with id: "VMEIM_SearchCase__VMEIM_SearchCaseNameIncludes"
    And I click button with label: "Search"
    And I select the first available case on All Cases Page
    And I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    #And I click button with label: "DISC_LeftHeaderDISC_ApproveDisclosure5"
	And I wait here for: "5" seconds
	And I click on element with XPath: "//a[contains(@id,'DISC_LeftHeaderDISC_ApproveDisclosure') or contains(@title,'Approve') or .//span[contains(normalize-space(.),'Approve')]]"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    When I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    When I wait here for: "120" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I enter a valid unique SAR ID into the field with id "DISC_VM_UpdateSAR_ID_Manual__DISC_Acknowledge_SARID_1"
    And I click button with label: "Save"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                            |
      | Last Updated By | VM LPE Risk Systems Manager Test |
      | Assigned To     | VM LPE Investigator Test         |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    And I click on element with XPath: "//*[@id='VMAML__CaseDetails_CaseManagement_RO_v32_SA']"
    Then I see text: "VM LPE Investigator Test" in element with XPath: "//div[@id='VMAML_CaseDetails_SA__VMAML__CaseDetails_CaseManagement_RO_v32_SA']//label[text()='Assigned To']/ancestor::span/following-sibling::span//span[contains(@class,'ab-value')]"
    And I see text: "VM LPE Investigator Test" in element with XPath: "//div[@id='VMAML_CaseDetails_SA__VMAML__CaseDetails_CaseManagement_RO_v32_SA']//label[text()='Assigned By']/ancestor::span/following-sibling::span//span[contains(@class, 'ab-value')]"
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I click on element with XPath: "//table//tr/td[3]/a"
    And I click on element with XPath: "//*[@id='AML__PeopleAndDates_RO_v32']"
    Then I see text: "VM LPE Investigator Test" in element with XPath: "//table//label[text()='Assigned To']/ancestor::span[contains(@class,'pairLeft')]/following-sibling::span[contains(@class,'pairRight')]//span[contains(@class,'ab-value')]"
    And I see text: "VM LPE Risk Systems Manager Test" in element with XPath: "//table//label[text()='Last Updated By']/ancestor::span[contains(@class,'pairLeft')]/following-sibling::span[contains(@class,'pairRight')]//span[contains(@class,'ab-value')]"
    And I see text: "VM LPE Investigator Test" in element with XPath: "//table//label[text()='Assigned By']/ancestor::span[contains(@class,'pairLeft')]/following-sibling::span[contains(@class,'pairRight')]//span[contains(@class,'ab-value')]"
    And I logout

    Examples:
      | user         | user2               |
      | test_lpe_inv | test_lpe_risksysmgr |





