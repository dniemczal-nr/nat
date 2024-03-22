@all
@cdd_odd
@P1
@CDDWorkflow_Case
Feature: [BASE][P1] CDD ODD - Case Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-3065
  Scenario: [AC S1][DNBPLATMIG-3065] Create Case: Narrative field should be pre-populated with comment from investigator (CDD)
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "Norway" to filter field: "Organization Unit"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "4" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Assign to dnb_norwegian_aml_investigator" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on tab with label: "Audit Log"
    Then I see value: "Assign to dnb_norwegian_aml_investigator" in field: "cell_EIM_AuditComment" in row: "1" in section: "Audit Log"
    When I logout from application
    And I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I click Key Action button with label: "Link To New Case"
    Then I see value: "Assign to dnb_norwegian_aml_investigator" in text field: "CASE_NARRATIVE"
    When I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    Then I see value: "Assign to dnb_norwegian_aml_investigator" in text field: "CASE_NARRATIVE"
    When I click icon button with hint: "Create New Case"
    Then I do not see value: "Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    And I logout from application

  @DNBPLATMIG-1849
  Scenario: Check if Close/report to regulator works correctly for CDD Cases
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click element by id: "EIM_SearchOtherAttributes"
    And I select current date to
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I enter value: "[CASE_NAME]" to text field: "NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I see case status: "Under Investigation"
    #    And I click Key Action button with label: "Report to Regulator"
    When I click Key Action button with label: "Close"
    And I run test for following jira stories: "DNBPLATMIG-2227"
    Then I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Not suspicious      | REASON_CODE         |
      | Other               | REASON_CODE         |
      | Previously reported | REASON_CODE         |
    When I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see case status: "Closed"
    When I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I click Key Action button with label: "Assign"
    And I enter value: "CDD DNB" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    Then I see following values in dropdown field
      | VALUE                            | DROPDOWN FIELD NAME |
      | Case Officer Absent              | REASON_CODE         |
      | Case Officer Left                | REASON_CODE         |
      | Case Officer return from absence | REASON_CODE         |
      | Change in responsibility         | REASON_CODE         |
    When I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-2138
  Scenario: [DNBPLATMIG-2138] Check if Link to New Case works correctly for CDD Cases
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "2" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I run test for following jira stories: "DNBPLATMIG-1852"
    And I select value: "Rolf Fred Hatledal, AB Number: BA86762" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    Then I see following values in field
      | VALUE       | FIELD NAME                                           |
      | BA86762     | pairRight fieldspan_DNB_AML_Case_ReportingEmployeeAB |
      | 000017      | pairRight fieldspan_DNB_AML_Case_ReportingBranch_ID  |
      | BRANCH 0017 | pairRight fieldspan_DNB_AML_Case_ReportingBranchName |
    When I clear step specific jiras
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I logout from application

  @DNBPLATMIG-2847
  Scenario: [DNBPLATMIG-2847] Check if Case permission only is able to see the Comments from previous Investigation tab
    When I log into application by login: "user_case_all_dom" and password: "Password1"
    And I create new Case with narrativeCase: "Test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I go to Case with id: "[CASE_NAME]"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    Then I do not see tab with label: "Comments from previous investigations"
    And I logout from application

  @DNBPLATMIG-3057
  Scenario Outline: [AC S1][DNBPLATMIG-3057] Check Case UI when open case from CDD/ODD Alert by click on Case name on Alert Management tab
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "<tab>"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "<tab>"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I click icon button with hint: "[Alt+B] Back"
    And I click on tab with label: "Alert Management"
    And I click element by text: "[CASE_NAME]"
    And I select first value from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I logout from application

    Examples:
      | tab        |
      | CDD Alerts |
      | ODD Alerts |