@all
@wlm_batch
@P2
@WLMCaseDetails
Feature: [Case][P2] WLM Case Details

  Background:
    Given I open environment


  @DNBPLATMIG-3057
  Scenario: [AC S1] Check Case UI when open case from WLM Alert by click on Case name on Alert Management tab
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I go to any active Alert with status: "New", type: "WLM - Sanctions & PEP" and with main customer name: "* "
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I click icon button with hint: "[Alt+B] Back"
    And I click on tab with label: "Alert Management"
    And I click element by text: "[CASE_NAME]"
    And I see any element with id: "AML_CaseDetails_v32__DOM_REP_REASON_CODE_PARENT"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3065
  Scenario: [AC S1] Create Case: Narrative field should be pre-populated with comment from investigator (WLM)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "Norway" to filter field: "Organization Unit"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "4" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Assign to dnb_norwegian_aml_investigator" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on tab with label: "Audit Logs"
    And I see value: "Assigned to Aml Investigator. Comment: Assign to dnb_norwegian_aml_investigator" in field: "cell_WLM_comment_New_v47" in row: "1" in section: "Audit Logs"
    And I logout from application
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I click WLM Key Action button with label: "Link To New Case"
    Then I see value: "Assigned to Aml Investigator. Comment: Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    Then I see value: "Assigned to Aml Investigator. Comment: Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    And I click icon button with hint: "Create New Case"
    And I do not see value: "Assigned to Aml Investigator. Comment: Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    Then I logout from application
