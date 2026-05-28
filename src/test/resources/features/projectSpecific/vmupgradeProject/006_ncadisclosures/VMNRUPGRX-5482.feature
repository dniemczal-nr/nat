#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-5482 -Dheadless=false

@VMNRUPGRX-5482
@ncadisclosures_regression
@ncadisclosures_regression_set_07
@full_regression

Feature: [VMNRUPGRX-5482] - Disclosures: Move Disclosure into Disclosure Deleted status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Move Disclosure into Disclosure Deleted status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "VMEIM_CustAccountCasesPersonaltab"
    And I hove over element with title: "Create a new case on customer"
    And I click button with label: "VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "DISC_LeftHeaderDISC_ReportDelete1"
    Then I assert that I can see any element with the following ids
      | DISC_ConfirmDeleteDisclosuretab     |
      | DISC_Left_Headertab                 |
      | DISC_ValidatingAndSubmittingFormtab |
    When I click button with label: "DISC_ConfirmDeleteDisclosureDISC_CancelDelete2"
    And I click button with label: "DISC_LeftHeaderDISC_ReportDelete1"
    And I click button with label: "DISC_ConfirmDeleteDisclosureDISC_DeleteDisclosureWF1"
    Then I assert that Case status is "Under Investigation" on Case Details Page
    When I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value                    |
      | Disclosure Status | Disclosure Deleted       |
      | Created By        | VM LPE Investigator Test |
      | Last Updated By   | VM LPE Investigator Test |
      | Assigned To       | VM LPE Investigator Test |
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0"
    Then I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_SA" is expanded
    And I assert that value at "//label[normalize-space(text())='Assigned To']/ancestor::span[contains(@class,'pairLeft')]/following-sibling::span[contains(@class,'pairRight')]/span[contains(@class,'ab-value')]" equals "VM LPE Investigator Test"
    And I assert that value at "//label[normalize-space(text())='Assigned By']/ancestor::span[contains(@class,'pairLeft')]/following-sibling::span[contains(@class,'pairRight')]/span[contains(@class,'ab-value')]" equals "VM LPE Investigator Test"
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                    |
      | Action       | Delete Disclosure        |
      | Performed By | VM LPE Investigator Test |
      | From Status  | Disclosure in progress   |
      | To Status    | Under Investigation      |
    When I hove over element with title: "Documentary evidence associated with the case: files, notes, emails, and so on."
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0"
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I click on element with XPath: "//a[span[normalize-space(text())='Audit Log']]"
    And I enter current date value to text field with id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field        | value                    |
      | Action       | Delete Disclosure        |
      | Performed By | VM LPE Investigator Test |
      | From Status  | New                      |
      | To Status    | Disclosure Deleted       |
      | Reason       | Disclosure not required  |



    Examples:
      | user         |
      | test_lpe_inv |
