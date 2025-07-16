#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-3773" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3773
@aml_regression
@full_regression
@tz_testing

Feature: [VMNRUPGRX-3773]  [NU-2570] For Linked - Reported and Closed status Alert, 'Assigned By' is updated to system user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if 'Closed on' field is not updated in alert details screen - DAML Assumed option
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
    #And I select the first available Customer on Customers Page
    And I click on element with XPath: "//tbody/tr/td[2]/a"
    And I click button with label: "AML__uLinkAlertToNewCase"
    And I select value: "Alert must be Reported" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit_GetNextAlert_LinkAlToCase__EIM_Comment"
    And I click on element with XPath: "//td[.//label[text()='Action on Save']]//span[contains(@class,'pairRight')]//label[text()='Go to case details']"
    And I click button with label: "Save"
    And I generate random value with prefix: "tz-" and enter it to the field with id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM" and store as variable: "caseName"
    #And I enter value: "tz case 3773" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "tz case 3773" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Virgin Money AMLA" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I enter date value with offset 5 days to text field with id: "VMAML__CreateCaseStep2_v32_SA__VMAML__DueDate_Edit_v32_SA"
    And I click button with label: "Save"
    #Then I should see message: "CFG-20009 - Workflow action completed."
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
    ###
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "202" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    Then I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    And I logout
    And I log into NetReveal as "<user2>"




    Examples:
      | user         | user2               |
      | test_lpe_inv | test_lpe_risksysmgr |





