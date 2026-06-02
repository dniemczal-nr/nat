#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-962" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-962
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-962] - 5.Acknowledgements->5.1.NCA Submission Rejected

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 6: Exception List
    When I log into NetReveal as "<user>"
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
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "400" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "200" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "Success" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    And I click button with label: "Validate All"
    And I click button with label: "Send for Approval"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I click button with label: "Approve"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    And I wait here for: "60" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click element by id: "hrefDISC_VM_CaseDiscContent__DISC_Disc_Action_1__0"
    Then I assert that I can see any element with text "Exception List:" at XPath "//div[@class='node']//a[@class='node']"
    When I click on element with XPath: "//*[@class='node' and contains(.,'Exception List') and contains(.,'VALIDATE')]"
    And I assert that I can see any element with the following texts
      | Exception List  |
      | Cancel          |
      | Acknowledgement |
    And I click button with label: "Cancel"
    And I scroll to element with id: "sectionContent-section4004"
    And I expand section with id: "outerSectionVMDISC_ExceptionList"
    And I click on element with XPath: "//*[@class='node' and contains(.,'Exception List') and contains(.,'VALIDATE')]"
    And I click button with label: "Acknowledgement"
    And I assert that I cannot see any element with the following texts
      | VALIDATE |
    And I click element by id: "EIM_buttonSection_14EIM_Toolbar_Item_1687_button100"
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    When I click on Audit button on Case Details Page
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                  |
      | Action      | NCA Rework             |
      | From Status | Disclosure in progress |
      | To Status   | Disclosure in progress |
    When I hover over element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4']" and click element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsDFRM_btnContent_DisclosuresEIM_btnContent0']"
    And I remember value at "//tr[@id='DISC_VM_CaseDiscContentrow0']/td[contains(@class, 'DISC_DisclosureID')]/span" and store it as "disclosureID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter remembered disclosure id into field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1"
    And I click button with label: "Search"
    Then I see value: "NCA Rework Required" in element with xpath: "//td[contains(@class,'cell_DISC_Search_MatchingSTATUS_NAME')]/span"
    When I click on element with XPath: "//td[contains(@class,'cell_DISC_Search_Matching_AuditView')]/a[span[normalize-space(text())='Audit Log']]"
    And I click element by id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__TO"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value               |
      | Action      | NCA Rework          |
      | From Status | Submitted           |
      | To Status   | NCA Rework Required |

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |
