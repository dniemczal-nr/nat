#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-983 -Dheadless=false

@VMNRUPGRX-983
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-983] - 7.Disclosure Search->7.2 Matching Results

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking Matching Results in Disclosure Search
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I click button with label: "Search"
    And I wait for end of the processing
    Then I see following headers in table in section
      | HEADER NAME              | SECTION NAME         |
      | Disclosure ID            | Matching Disclosures |
      | Date Created             | Matching Disclosures |
      | Created By               | Matching Disclosures |
      | Date Last Updated        | Matching Disclosures |
      | Last Updated By          | Matching Disclosures |
      | Case ID                  | Matching Disclosures |
      | Case Name                | Matching Disclosures |
      | Disclosure Status        | Matching Disclosures |
      | SAR ID                   | Matching Disclosures |
      | Assigned To              | Matching Disclosures |
      | Filing Type              | Matching Disclosures |
      | Disclosure Type          | Matching Disclosures |
      | Action                   | Matching Disclosures |
      | View                     | Matching Disclosures |
      | View                     | Matching Disclosures |
      | Defence Due Date         | Matching Disclosures |
      | DAML Response            | Matching Disclosures |
      | DAML Received Date       | Matching Disclosures |
      | Moratorium Due Date      | Matching Disclosures |
      | Moratorium Response      | Matching Disclosures |
      | Moratorium Received Date | Matching Disclosures |
    And I assert that link "//a[span[normalize-space(text())='New Case']]" is present
    And I assert that link "Edit" is present
    And I assert that link "//a[span[normalize-space(text())='Audit Log']]" is present
    And I assert that link "View" is present
    And I assert that I can see any button with the following XPath "//*[@id='sort4028_SortButton']"
    When I click link with title: "Case Name: New Case"
    Then I assert that I can see any element with the following texts
      | Assemble and View Case Information |
      | Case Details                       |
    When I click on element with XPath: "//a[@title='[Alt+B] Back']"
    Then I assert that I can see any element with the following texts
      | Search for Disclosures |
      | Matching Disclosures   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Edit"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #rework required
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "Rework Required" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Edit"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #NCA rework required
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "NCA Rework Required" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Edit"
    Then I should see message: "CFG-20009 - Workflow action completed."
     #Pending Approval
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "Pending Approval" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Edit"
    Then I should see message: "CFG-20009 - Workflow action completed."
    # Approved
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "Approved" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Send File"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #Disclosure in status Submitted
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "Submitted" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Update SAR Id"
    Then I assert that I can see any element with the following texts
      | Acknowledge Disclosure |
    And I click button with label: "Cancel"
    #Update DAML Response
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "Awaiting DAML" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Update DAML Response"
    Then I assert that I can see any element with the following texts
      | Update DAML Response |
    And I click button with label: "Cancel"
    #DAML Declined
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "DAML Declined" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Enter Moratorium Period"
    Then I assert that I can see any element with the following texts
      | Entering Moratorium |
    And I click button with label: "Cancel"
    #Moratorium
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "Moratorium" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Update Moratorium Response"
    Then I assert that I can see any element with the following texts
      | Update Moratorium Response |
    And I click button with label: "Cancel"
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter value: "01/01/2015" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__FROM"
    And I assert that field "DISC_SearchDiscSupplementaryRegion_1" is expanded
    And I select value: "Pending Approval" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link with text: "Audit Log"
    Then I assert that I can see any element with the following texts
      | Search Audit Log |
    And I click button with label: "DISC_AuditLogSearchDISC_CancelAuditLog1"
    And I logout

    Examples:
      | user  |
      | admin |
