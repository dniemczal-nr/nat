#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-901 -Dheadless=false

@VMNRUPGRX-901
@ncadisclosures_regression2
@ncadisclosures_regression_set_01
@full_regression

Feature: [VMNRUPGRX-901] NCA Disclosure-DAML : NCA Failure- Re-Send - Submitted

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check NCA Disclosure - Re-Send - Submitted is working correctly
    #Creating case and linking customer and account
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value       |
      | Created Date From | 01/01/2015  |
      | Type / Sub Type   | AML - DAML  |
      | Disclosure Status | NCA Failure |
    And I remember first disclosure on All Disclosures Page
    And I click on element with XPath: "//*[normalize-space(text())='Review NCA Errors']"
    Then I assert that I can see any element with the following texts
      | NCA Error Report |
      | Response Code    |
      | Error Message    |
    And I assert that I can see any button with the following XPath "//*[@id='cancel']"
    And I assert that I can see any button with the following XPath "//*[@id='VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosureManually2']"
    And I assert that I can see any button with the following XPath "//*[@id='VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosure0']"
    And I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "VMDISC_ReviewNCAErrorsVMDISC_ReSendDisclosure0"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered disclosure id into field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1"
    And I ensure that dropdown list with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__STATUS_ID" has no value select
    And I click button with label: "Search"
    And I click on element with XPath: "//*[normalize-space(text())='Audit Log']"
    And I enter current date value to text field with id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                   |
      | Action      | Re-Send File            |
      | From Status | NCA Failure             |
      | To Status   | Submitted               |
      | Reason      | Disclosure Re-Submitted |
    When I click on element with XPath: "//a[@title='[Alt+B] Back']"
    And I enter remembered disclosure id into field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1"
    And I ensure that dropdown list with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__STATUS_ID" has no value select
    And I click button with label: "Search"
    And I select the first available case on All Disclosures Page
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                   |
      | Action      | Re-Send File            |
      | From Status | Disclosure in progress  |
      | To Status   | Disclosure in progress  |
      | Reason      | Disclosure Re-Submitted |
    When I hove over element with title: "Alerts, Cases, Accounts and Transactions"
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CurrentAlertsEIM_btnEntities10"
    And I select the first available alert on Case Details Page
    And I click button with label: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I enter current date value to text field with id: "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field  | value              |
      | Action | Re-Send Disclosure |
    And I logout

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_mgr    |
      | test_lpe_snrinv |
      | test_lpe_supr   |
