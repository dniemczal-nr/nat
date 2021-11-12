#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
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
    And I enter value: "%A%" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "WLMbatch Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign To Me"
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
    When I run test for following jira stories: "DNBPLATMIG-2998"
    And I click on tab with label: "Alert Management"
    And I do not see any value in field: "CLOSED_ON" in section name: "Alert Management"
    And I click WLM Key Action button with label: "Disprove"
    And I click button with label: "Save"
    And I see alert status: "Disproved"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I select value: "DATE_TIME" from "SELECT_CURRENT_DATE" where "1=1"
    And I see value: "[DATE_TIME]" in field: "CLOSED_ON"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I do not see any value in field: "CLOSED_ON" in section name: "Alert Management"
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
    When I run test for following jira stories: "DNBPLATMIG-1199"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2957
  @DNBPLATMIG-2712
  Scenario: Check all alerts search criteria
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I enter value: "%admin%" to text field: "ASSIGNED_TO"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I enter value: "%admin%" to text field: "ASSIGNED_BY"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I enter value: "01/09/2011" to text field: "CLOSED_ON_TIMESTAMP_FROM"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select current date for field: "Alert Closed Between To Calendar Control"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "%0%" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2407
  Scenario: WLM Payments messages when performing Assign to me and verifying the final status
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I run test for following jira stories: "DNBPLATMIG-2976"
    Then I click on tab with label: "WLM Payments"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Payments"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I see alert status: "New"
    And I click icon button with hint: "[Alt+B] Back"
    When I enter value: "New" to filter field: "Status"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click button with label: "Search"
    And I see value: "New" in field: " STATUS_NAME" in row: "1" in section name: "Matching WLM Alerts"
    And I clear step specific jiras
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "New"
    And I click button with label: "Audit"
    And I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2883
  Scenario: Check workflow actions for WLM - Employee
    Then I am on login page
    When I log into application by login: "wlm_no_batch" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
    And I logout from application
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
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    #    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "SOURCE_SYSTEM='WLM BATCH' AND WW_DOMAIN_CODE='WLM_PEP'"
    #    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "Matching WLM Alerts"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "WLMbatch Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I run test for following jira stories: "DNBPLATMIG-1916,DNBPLATMIG-2998"
    And I click on tab with label: "Alert Management"
    And I do not see any value in field: "CLOSED_ON" in section name: "Alert Management"
    And I click WLM Key Action button with label: "Disprove"
    And I click button with label: "Save"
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
    And I select value: "DATE_TIME" from "SELECT_CURRENT_DATE" where "1=1"
    And I see value: "[DATE_TIME]" in field: "CLOSED_ON"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I do not see any value in field: "CLOSED_ON" in section name: "Alert Management"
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
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  @DNBPLATMIG-2841
  Scenario: Check if assign to me/assign works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I click on tab with label: "Alert Management"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    #    And I click WLM Key Action button with label: "Assign To Me"
    #    And I clear step specific jiras
    #    And I see alert status: "Under Investigation"
    #    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION_AFTER_ASSIGN_TO.ACTIONS"
    #    And I see value: "aml analyst" in field: "ASSIGNED_TO_NAME"
    #    And I click WLM Key Action button with label: "Assign"
    #    And I enter value: "test 1" to text field: "USER_NAME"
    #    And I click button with label: "Search"
    #    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    #    And I click button with label: "Save"
    #    And I see alert status: "Under Investigation"
    #    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    #    And I click WLM Key Action button with label: "Assign To Me"
    #    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2139
  Scenario: Check if Block Requested works correctly
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "Block Requested" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I select value: "Request Transaction Information" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    When I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I see alert status: "Pending"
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
    And I select View with name: "Watch List Manager"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  @DNBPLATMIG-2147
  Scenario: Check if assign to me/assign works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    When I run test for following jira stories: "DNBPLATMIG-2679"
    And I do not see tab with label: "BO Relationship"
    And I clear step specific jiras
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-2455"
    And I click on tab with label: "UID"
    And I see any element with id: "DNB_WLM_AlertDetailsUID_listTable"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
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
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-2147"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click WLM Key Action button with label: "Information Received"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I clear step specific jiras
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
    And I click WLM Key Action button with label: "Link To New Case"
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
    And I click WLM Key Action button with label: "Link To Existing Case"
#    And I click button with label: "Save"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I see part of value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-1257
  @DNBPLATMIG-2690
  @DNBPLATMIG-2828
  @DNBPLATMIG-2733
  @DNBPLATMIG-2410
  Scenario: Check Mass close WLM Action on Homepage
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    And I do not see tab with label: "Best Matches"
    When I enter value: "New" to filter field: "Status"
    When I enter value: "Contact Person" to filter field: "Customer Category"
    And I see value: "Contact Person" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "WLM Batch Alerts"
    When I enter value: "Third Party" to filter field: "Customer Category"
    And I see value: "Third Party" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "WLM Batch Alerts"
    When I enter value: "C" to filter field: "Customer Category"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I store value in field: "CUSTOMER_ID" in row: "1" in section name: "WLM Batch Alerts"
    And I store value in field: "CREATION_TIMESTAMP" in row: "1" in section name: "WLM Batch Alerts"
    And I store value in field: "ASSIGNED_TO" in row: "1" in section name: "WLM Batch Alerts"
    And I store value in field: "STATUS_NAME " in row: "1" in section name: "WLM Batch Alerts"
    And I store value in field: "ORG_UNIT" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see part of value: "[ALERT_IDENTIFIER]" in field: "main-content"
    And I see value: "[CUSTOMER_ID]" in field: "CUSTOMER_ID"
    And I click on tab with label: "Alert Management"
    And I see value: "[CREATION_TIMESTAMP]" in field: "CREATION_TIMESTAMP"
    And I see value: "[ASSIGNED_TO]" in field: "ASSIGNED_TO_NAME"
    And I see value: "[STATUS_NAME]" in field: "STATUS_NAME"
    And I see value: "[ORG_UNIT]" in field: "ORGANIZATION_NAME"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click icon button with hint: "Home"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "WLM - Batch Mass Action"
    And I select value: "Close" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save" in popup section
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I run test for following jira stories: "DNBPLATMIG-1814"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I clear step specific jiras
    And I see alert status: "Closed"
    And I run test for following jira stories: "DNBPLATMIG-2733"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Contact Person" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click button with label: "Search"
    And I see value: "Contact Person" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Customers"
    And I see value: "Contact Person" in field: "CUSTOMER_CATEGORY_DESC"
    And I see value: "Contact Person" in field: "CUSTOMER_CATEGORY"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
    And I select value: "Third Party" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click button with label: "Search"
    And I see value: "Third Party" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
    And I select value: "Contact Person" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click button with label: "Search"
    And I see value: "Contact Person" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
    And I select value: "Third Party" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click button with label: "Search"
    And I see value: "Third Party" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
    And I select View with name: "Watch List Manager"
    And I clear step specific jiras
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
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I enter value: "BA86762" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "Internal" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click WLM Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I see value: "aml controller" in field: "ASSIGNED_TO"
    And I click WLM Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I click WLM Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I click WLM Key Action button with label: "Assign To Me"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2819
  Scenario: Test for blank option available under Case reason dropdown
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "%0%" to text field: "CASE_IDENTIFIER"
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I see screen ID: "DNB_WLM__SelectReasonCommentFlags"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I see screen ID: "DNB_WLM__SelectReasonCommentFlags"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."


  @DNBPLATMIG-1651
  Scenario: Altinn Attach big file
    # First Search
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    # AML Employee
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     #  AML - External
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "AML - External" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # AML - External Employee
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "AML - External Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # AML - Manual
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # AML - Suspicious Activity
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # CDD - Customer Acceptance
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # CDD - Employee
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "CDD - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # CDD - ODD
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # ODD - Employee
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "ODD - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # WLM - Employee
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "WLM - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # WLM - Filtering Transactions
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Setup for next domain
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
     # WLM - Sanctions & PEP
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "BigFile.txt"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    # Logout
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2820
  Scenario: Case linking when selected the Link to Existing case key action on a WLM alert
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Link to Existing Case"
#    And I click button with label: "Save"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I see section with name: "Case Details"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2167
  Scenario: Check comments in Audit Logs for WLM Batch alert
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on tab with label: "Audit Logs"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see value: "Assign To Me" in field: "cell_WLM_actionDescription_New_47" in row: "1" in section name: "Audit Logs"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see value: "Assign" in field: "cell_WLM_actionDescription_New_47" in row: "1" in section name: "Audit Logs"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2387
  Scenario: Check Excluding only one Match in alert with matches with different UID
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Alerts CDD/ODD"
    # WCR211018000000004203, WCR211018000000004204, WCR211018000000004205, WCR211018000000004206
    When I enter value: "WCR211018000000004204" to filter field: "Alert Identifier"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see value: "3969" in field: "cell_DNB_WLM_UID_1" in row: "1" in section name: "Sanction Matches (8)"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I see value: "Test1234" in field: "cell_DNB_WLM_ExcludeList_comment_RealTime_1" in row: "1" in section name: "Sanction Matches (8)"
    And I see value: "Test1234" in field: "cell_DNB_WLM_ExcludeList_comment_RealTime_1" in row: "2" in section name: "Sanction Matches (8)"
    And I see value: "Test1234" in field: "cell_DNB_WLM_ExcludeList_comment_RealTime_1" in row: "3" in section name: "Sanction Matches (8)"
    And I see value: "Test1234" in field: "cell_DNB_WLM_ExcludeList_comment_RealTime_1" in row: "4" in section name: "Sanction Matches (8)"
    And I do not see any value in row: "5" in field with header: "Comment" in section name: "Sanction Matches (8)"
    And I do not see any value in row: "6" in field with header: "Comment" in section name: "Sanction Matches (8)"
    And I do not see any value in row: "7" in field with header: "Comment" in section name: "Sanction Matches (8)"
    And I do not see any value in row: "8" in field with header: "Comment" in section name: "Sanction Matches (8)"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2998
  Scenario: Missing Closed on date for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on tab with label: "Alert Management"
    And I see field with label: "Closed On" in section: "Alert Management"
    And I do not see any value in field: "CLOSED_ON" in section name: "Alert Management"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see alert status: "Closed"
    And I select value: "DATE_TIME" from "SELECT_CURRENT_DATE" where "1=1"
    And I see value: "[DATE_TIME]" in field: "CLOSED_ON"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I do not see any value in field: "CLOSED_ON" in section name: "Alert Management"
    And I logout from application

  @DNBPLATMIG-3065
  Scenario: Create Case: Narrative field should be pre-populated with comment from investigator (WLM)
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
    And I select values: "Norway PB" from multi-choice list with name: "Norway PB"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign"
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
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    Then I see value: "Assigned to Aml Investigator. Comment: Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    And I click icon button with hint: "Create New Case"
    Then I do not see any value in field: "CASE_NARRATIVE" in section name: "Create Case"
    Then I logout from application
