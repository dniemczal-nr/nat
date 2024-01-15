@all
@screen
@wlm_batch
@P2
@WLMCaseDetails
Feature: [Case][P2] Screen WLM - Case Details

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3057
  Scenario: [AC S1][DNBPLATMIG-3057] Check Case UI when open case from WLM Alert by click on Case name on Alert Management tab
    When I go to any active Alert with status: "New", type: "WLM - Sanctions & PEP" and with main customer name: "* "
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

  @DNBPLATMIG-3065
  Scenario Outline: [AC S1][DNBPLATMIG-3065] Create Case: Narrative field should be pre-populated with comment from investigator (WLM) - Assigning Alert
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "Norway PB" to filter field: "Organization Unit"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I am getting Alert ID from main content on Alert Details Page
    And I click WLM Key Action button with label: "Assign"
    # Search EIM User Page
    And I enter value: "<userName>" to text field: "USER_NAME"
    # It returns a few Alm Investigator users, so choose any Norway group to distinguish the proper one
    And I select value: "Prg-NR_Norway_LC_Altinn_Case-DNB" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Assign to <userLogin>" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on tab with label: "Audit Logs"
    Then I see following values in table
      | VALUE                 | FIELD NAME                    | ROW NUMBER | SECTION NAME |
      | <userName>            | cell_DNB_AuditAlertAssignedTo | 1          | Audit Logs   |
      | Assign to <userLogin> | cell_WLM_comment_New_v47      | 1          | Audit Logs   |
    When I logout from application

    Examples:
      | userLogin                      | userName         |
      | dnb_norwegian_aml_investigator | Aml Investigator |

  @DNBPLATMIG-3065
  Scenario Outline: [AC S1][DNBPLATMIG-3065] Create Case: Narrative field should be pre-populated with comment from investigator (WLM) - Validating from <userLogin>
    When I log into application by login: "<userLogin>" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Link To New Case"
    Then I see value: "Assigned to <userName>. Comment: Assign to <userLogin>" in text field: "CASE_NARRATIVE"
    When I click button with label: "Save"
    Then I see value: "Assigned to <userName>. Comment: Assign to <userLogin>" in text field: "CASE_NARRATIVE"
    When I click icon button with hint: "Create New Case"
    Then I do not see value: "Assigned to <userName>. Comment: Assign to <userLogin>" in field: "CASE_NARRATIVE"
    And I logout from application

    Examples:
      | userLogin                      | userName         |
      | dnb_norwegian_aml_investigator | Aml Investigator |
