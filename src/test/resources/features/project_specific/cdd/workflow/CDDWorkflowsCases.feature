@ignore
@REVIEW_ME

@common
@P1
@CDDWorkflow_Case
Feature: [BASE][P1] CDD Workflow

  Background:
    Given I open environment


  @DNBPLATMIG-1254
  Scenario: Check if assign to me/reassign works correctly for CDD Cases
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    When I select menu option: "Group Work->All Cases" to call screen
    And I click element by id: "EIM_SearchOtherAttributes"
    And I click on link with text: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I click Key Action button with label: "Assign to me"
    And I see case status: "Under Investigation"
    And I see value: "aml analyst" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Assign"
    And I enter value: "test 1" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Request Info"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I click Key Action button with label: "Assign to me"
    And I see case status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1849
  Scenario: Check if Close/report to regulator works correctly for CDD Cases
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    Then I click on tab with label: "CDD Alerts"
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link to New CDD Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    When I select menu option: "Group Work->All Cases" to call screen
    And I click element by id: "EIM_SearchOtherAttributes"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I enter value: "[CASE_NAME]" to text field: "NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I see case status: "Under Investigation"
    And I click Key Action button with label: "Report to Regulator"
    And I click Key Action button with label: "Close"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1708
  Scenario: Check if Link to Existing Case/Link to New Case works correctly for CDD Cases
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    Then I click on tab with label: "CDD Alerts"
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link to New CDD Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I go to Home Page
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link to Current Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I go to Home Page
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link to Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_NAME"
    And I click on link in row: "1" in field " SELECT_CASE" in section name: "Matching Cases"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I go to Home Page
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Recommend to Reject"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link to Current Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I go to Home Page
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Recommend to Reject"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link to Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_NAME"
    And I click on link in row: "1" in field " SELECT_CASE" in section name: "Matching Cases"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I go to Home Page
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Recommend to Accept"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link to Current Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I go to Home Page
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Recommend to Accept"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link to Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_NAME"
    And I click on link in row: "1" in field " SELECT_CASE" in section name: "Matching Cases"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I go to Home Page
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2138
  Scenario: Check if Link to Existing Case/Link to New Case works correctly for CDD Cases
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    Then I click on tab with label: "CDD Alerts"
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Recommend to Reject"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link to New CDD Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-1851"
    And I select value: "Suspicious Presentation" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I select value: "Suspicious behaviour" from dropdown list with name: "DOM_REP_REASON_CODE"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1852"
    And I enter value: "BA86762" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "000017" to text field: "DNB_REPORTING_BRANCH"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I see following values in field
      | VALUE       | FIELD NAME                |
      | BA86763     | DNB_REPORTING_EMPLOYEE    |
      | 000018      | DNB_REPORTING_BRANCH      |
      | BRANCH 0018 | DNB_REPORTING_BRANCH_NAME |
    And I clear step specific jiras
    And I click button with label: "Save"
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-2290
  Scenario: Check if Link to Link to New Case works correctly for CDD Cases for Controller user
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "CDD Alerts"
    When I enter value: "New" to filter field: "DNB_AML_HMPG_CDDAlerts_interactiveListTable_DNB_AML_HMPG_CDD_StatusName_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click Key Action button with label: "Link to New CDD Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I enter value: "BA86762" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "Internal" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I see value: "aml controller" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I click Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I click Key Action button with label: "Assign To Me"
    And I logout from application
    Then I am on login page
