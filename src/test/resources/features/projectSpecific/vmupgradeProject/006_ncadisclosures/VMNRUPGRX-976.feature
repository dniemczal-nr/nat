#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-976 -Dheadless=false

@VMNRUPGRX-976
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-976] - 5.Acknowledgements->5.2.NCA Submission Fails

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create NCA Disclosures
    #Create disclosure as test_lpe_inv user and check if Assigned To column is updated with the user who sent the disclosure for approval
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value       |
      | Created Date From | 01/01/2015  |
      | Disclosure Type   | PoCA        |
      | Disclosure Status | NCA Failure |
    And I select the first available case on All Disclosures Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Cancel']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Re-Send File Manually']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Re-Send File']]"
    And I click button with label: "Re-Send File"
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value     |
      | Status | Submitted |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click button with label: "Clear"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case to see audit log on All Disclosures Page
    And I click element by id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__TO"
    And I enter value: "01/01/2015" to text field with Id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value        |
      | Action    | Re-Send File |
      | To Status | Submitted    |
    #Step 6 and later
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click button with label: "Clear"
    And I am searching for remembered disclosure on All Disclosures Page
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
    #Step 7
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value       |
      | Created Date From | 01/01/2015  |
      | Disclosure Type   | PoCA        |
      | Disclosure Status | NCA Failure |
    And I select the first available case on All Disclosures Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Cancel']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Re-Send File Manually']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Re-Send File']]"
    And I click button with label: "Cancel"
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value       |
      | Created Date From | 01/01/2015  |
      | Disclosure Type   | PoCA        |
      | Disclosure Status | NCA Failure |
    And I select the first available case on All Disclosures Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Cancel']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Re-Send File Manually']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Re-Send File']]"
    And I click button with label: "Re-Send File Manually"
    And I remember value at "//*[@id='DISC_VM_CaseDiscContentrow0']/td[2]/span" and store it as "disclosureID"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value     |
      | Status | Submitted |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click button with label: "Clear"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case to see audit log on All Disclosures Page
    And I click element by id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__TO"
    And I enter value: "01/01/2015" to text field with Id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                            |
      | Action    | Re-Send File Manually            |
      | To Status | Submitted                        |
      | Reason    | Disclosure Re-Submitted Manually |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click button with label: "Clear"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case on All Disclosures Page
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    When I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                            |
      | Action      | Re-Send File Manually            |
      | From Status | Disclosure in progress           |
      | To Status   | Disclosure in progress           |
      | Reason      | Disclosure Re-Submitted Manually |
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am searching for remembered disclosure on All Disclosures Page
    And I select the first available case on All Disclosures Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "2" seconds
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Cancel']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='Save']]"
    And I assert that I can see any button with the following XPath "//a[@role='button' and contains(@class, 'textbutton') and .//span[normalize-space()='< Previous']]"
    And I see field with label: "Disclosure Id" in section: ""
    And I see field with label: "Subject" in section: ""
    And I see field with label: "Date Filed" in section: ""
    And I see field with label: "SAR ID" in section: ""
    And I see field with label: "Comment" in section: ""
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I enter value: "!" to text field with Id: "DISC_VM_UpdateSARID_DAML__DISC_Acknowledge_SARID"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
