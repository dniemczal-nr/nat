#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@ignore
@REVIEW_ME

@wlm_batch
@P1
@WLMBatch_SingleAlert
Feature: [WLM_BATCH][P1] WLM Batch Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  Scenario: Check workflow actions
    Then I am on login page
    When I log into application by login: "wlm_batch" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1620"
    When I enter value: "New" to filter field: "Status"
    And I clear step specific jiras
    And I enter value: "CHARLES TAYLOR" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "WLMbatch Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I run test for following jira stories: "DNBPLATMIG-1916"
    And I click WLM Key Action button with label: "Disprove"
    And I clear step specific jiras
    Then I see warning containing message: "Could not execute Disprove workflow action. All hits shoud be excluded as Not PEP/Not Self PEP/Not Sanctioned/More Information needed list."
    And I select value: "Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Same person" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 1" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click button with label: "Disprove"
    And I click button with label: "Save"
    And I see alert status: "Disproved"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    When I run test for following jira stories: "DNBPLATMIG-2273"
    Then I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Confirmed"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  Scenario: Check workflow actions for WLM - Employee
    Then I am on login page
    When I log into application by login: "wlm_batch" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "SOURCE_SYSTEM='WLM BATCH' AND WW_DOMAIN_CODE='WLM_PEP'"
    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "Search for WLM Alerts"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "WLMbatch Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I run test for following jira stories: "DNBPLATMIG-1916"
    And I click WLM Key Action button with label: "Disprove"
    And I clear step specific jiras
    Then I see warning containing message: "Could not execute Disprove workflow action. All hits shoud be excluded as Not PEP/Not Self PEP/Not Sanctioned/More Information needed list."
    And I select value: "Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Same person" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 1" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click button with label: "Disprove"
    And I click button with label: "Save"
    And I see alert status: "Disproved"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    When I run test for following jira stories: "DNBPLATMIG-2273"
    Then I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Confirmed"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  Scenario: Check if assign to me/assign works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "test 1" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I click on tab with label: "Alert Management"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION_AFTER_ASSIGN_TO.ACTIONS"
    And I see value: "aml analyst" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "test 1" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2215
  @DNBPLATMIG-1878
  Scenario: Check if assign to me mass action works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I go to Home Page
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I click on select check box in row: "2" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "Assign To Me"
    And I click element by id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails_1110"
    And I see alert status: "Under Investigation"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: Check if assign to me/assign works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "test 1" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I see value: "aml analyst" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "test 1" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Request info"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  Scenario: Check if Link To New/Link to Existing case works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Link to New Case"
    And I click button with label: "Save"
    And I enter value: "test 1234" to text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-1850"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I see value: "WLM" in field: "DOMAIN_CODE"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1985"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.CASE.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I clear step specific jiras
    And I see part of value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Link to Existing Case"
    And I click button with label: "Save"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I see part of value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-1257
  @DNBPLATMIG-2690
  Scenario: Check Mass close WLM Action on Homepage
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click icon button with hint: "Home"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "WLM - Batch Mass Action"
    And I select value: "Close" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save" in popup section
    When I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I run test for following jira stories: "DNBPLATMIG-1814"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I clear step specific jiras
    And I see alert status: "Closed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2290
  Scenario: Check if Link to Link to New Case works correctly for WLM Cases for Controller user
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see case status: "Under Investigation"
    And I click WLM Key Action button with label: "Link to New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I enter value: "BA86762" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "Internal" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click WLM Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I see value: "Aml Investigator" in field: "ASSIGNED_TO"
    And I click WLM Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I click WLM Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I click WLM Key Action button with label: "Assign To Me"
    And I logout from application
    Then I am on login page
