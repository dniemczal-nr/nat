#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1732" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1732
@wlm_regression
@full_regression
@wlm_regression_set_01

Feature: [VMNRUPGRX-1732] - Adding of any documents in WLM alerts screen in documents tab it is not showing any action in Audit log

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I wait for end of the processing
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I wait for end of the processing
    And I select the first not locked alert on All Alerts Page
    And I click element by id: "VMWLM_ArchivedDocuments_New_EimInt_v47tab"
    And I click element by id: "VMWLM_ArchivedDocuments_New_EimInt_v47VMWLM_ArchivedDocument_Add_EimInt_v4710"
    And I attach document on Alert Details Page
    And I go to the the Audit Log on Alert Details Page
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value        |
      | Action | Add Document |
    When I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value        |
      | Action | Add Document |
    And I logout
    And I wait for end of the processing
    And I log into NetReveal as "<user>"
    And I wait for end of the processing
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Inactive   |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "VMWLM_ArchivedDocuments_New_EimInt_v47tab"
    And I click element by id: "VMWLM_ArchivedDocuments_New_EimInt_v47VMWLM_ArchivedDocument_Add_EimInt_v4710"
    And I attach document on Alert Details Page
    And I click on tab with label: "Audit Logs"
    And I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value        |
      | Action | Add Document |
    When I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value        |
      | Action | Add Document |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |