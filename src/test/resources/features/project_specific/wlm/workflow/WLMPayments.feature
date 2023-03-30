#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@ignore
@REVIEW_ME
@wlm_batch
@P2
@WLMWorkflowAction
Feature: [WLM_TRA][P2] WLM Payments Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-2407
  @DNBPLATMIG-3060
  Scenario: [AC S2] WLM Payments messages when performing Assign to me and verifying the final status
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    Then I click element with label: "WLM Payments"
    When I run test for following jira stories: "DNBPLATMIG-3060"
    And I enter value: "Single Lookup" to filter field: "Source"
    And I see text: "No records found" in section: "WLM Payments"
    And I clear filters on interactive section
    And I run test for following jira stories: "DNBPLATMIG-2976"
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I click element with label: "Alert Details"
    And I store value in field: "ALERT_IDENTIFIER"
    And I see alert status: "New"
    And I clear step specific jiras
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I see value: "New" in field: "STATUS_NAME" in row: "1" in section name: "Matching WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click WLM Payments Key Action button with label: "Assign To Me"
    And I see alert status: "New"
    And I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I go to Home Page
    And I click element with label: "WLM Payments"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Payments"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2976
    @DNBPLATMIG-3139
  Scenario: [HotFix][AC S3] Home page requirements for Phase 1 Payments (Status: Block Requested)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click element with label: "WLM Payments"
    And I click radio button with label: "Unassigned"
    And I click button with label: "Search"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I click element with label: "Alert Details"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Payments Key Action button with label: "Request Block"
    And I see alert status: "Block Requested"
    And I go to Home Page
    And I click element with label: "WLM Payments"
    And I clear filters on interactive section
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I see at least: "1" rows in section name: "WLM Payments"
#    And I see text: "No records found" in section: "WLM Payments"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I click WLM Payments Key Action button with label: "Assign To Me"
    And I go to Home Page
    And I click radio button with label: "All"
    And I click button with label: "Search"
    And I click element with label: "WLM Payments"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "Block Requested" in field: "STATUS_NAME" in row: "1" in section name: "WLM Payments"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2976
  Scenario: HotFix - Home page requirements for Phase 1 Payments (Status: New)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click element with label: "WLM Payments"
    And I click radio button with label: "Unassigned"
    And I click button with label: "Search"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I click element with label: "Alert Details"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Payments Key Action button with label: "Assign To Me"
    And I go to Home Page
    And I click radio button with label: "All"
    And I click button with label: "Search"
    And I click element with label: "WLM Payments"
    And I clear filters on interactive section
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "New" in field: "STATUS_NAME" in row: "1" in section name: "WLM Payments"
    And I logout from application
    Then I am on login page


#  @DNBPLATMIG-2976
#  Scenario: HotFix - Home page requirements for Phase 1 Payments (Status: Reassign for Dual Control)
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Watch List Manager"
#    And I click button with label: "Clear"
#    And I select current date to
#    And I open section with text: "Supplementary Attributes" if it is not opened
#    And I select value: "DS_NO" from dropdown list with name: "AT_DATASOURCE_ID"
#    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
#    And I click button with label: "Search"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Payments"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
#    And I click WLM Payments Key Action button with label: "Assign To Me"
#    And I click WLM Payments Key Action button with label: "Reassign for Dual Control"
#    And I enter value: "DNB WLM Investigator" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "cell_DNB_WLM_AlertUserNameResults" in section name: "Matching Users"
#    And I see alert status: "Reassigned for Dual Control"
#    And I go to Home Page
#    And I click radio button with label: "All"
#    And I click button with label: "Search"
#    And I click element with label: "WLM Payments"
#    And I clear filters on interactive section
#    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
#    And I see text: "No records found" in section: "WLM Payments"
#    And I go to Alert with id: "[ALERT_IDENTIFIER]"
#    And I click WLM Payments Key Action button with label: "Assign To Me"
#    And I go to Home Page
#    And I click radio button with label: "All"
#    And I click button with label: "Search"
#    And I click element with label: "WLM Payments"
#    And I clear filters on interactive section
#    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
#    And I see value: "Assign To Me" in row: "1" in field with header: "Last action" in section name: "WLM Payments"
#    And I see value: "Reassigned for Dual Control" in row: "1" in field with header: "Status" in section name: "WLM Payments"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-2139
  Scenario: Check if Block Requested works correctly
    Then I am on login page
    When I log into application by login: "dnb_wlm_investigator" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I click WLM Payments Key Action button with label: "Request Block"
    And I see success containing message: "Workflow action completed."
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
    And I see success containing message: "Workflow action completed."
    And I see page with title: "Home Page"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I see alert status: "Pending"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2141
  Scenario: Check Reassign for investigation by a WLM user - Reassign for Investigation
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select current date to
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I run action: "Reassign for Investigation", status in: "New", status out: "New", reason: "", assign to: "admin lastname"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I see screen ID: "DNB_GenericHomePage"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-2142
#  Scenario: Check Dual Control by a WLM user
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    When I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Watch List Manager"
#    And I click button with label: "Clear"
#    And I open section with text: "Supplementary Attributes" if it is not opened
#    And I select current date to
#    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
#    And I select value: "DS_DE" from dropdown list with name: "AT_DATASOURCE_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
#    And I run action: "Reassign for Dual Control", status in: "New", status out: "New", reason: "", assign to: "admin lastname"
#    And I see success containing message: "CFG-20009 - Workflow action completed."
#    And I see screen ID: "DNB_GenericHomePage"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-2298
  Scenario: Check Reassign for investigation by a WLM user - Request Block
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select current date to
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I run action: "Request Block", status in: "New", status out: "Block Requested", reason: "", assign to: "admin lastname"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I run action: "Block", status in: "Block Requested", status out: "Blocked", reason: "", assign to: "admin lastname"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2948
  Scenario: Workflow actions with WLM RT payments permissions
    Then I am on login page
    When I log into application by login: "dnb_wlm_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click element with label: "Alert Details"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Payments Key Action button with label: "Assign To Me"
    And I see alert status: "New"
    And I click WLM Payments Key Action button with label: "Assign"
    And I enter value: "DNB WLM Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_DNB_WLM_AlertUserNameResults" in section name: "Matching Users"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I see alert status: "New"
    And I click WLM Payments Key Action button with label: "Reassign for Investigation"
    And I enter value: "DNB WLM Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_DNB_WLM_AlertUserNameResults" in section name: "Matching Users"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I see alert status: "New"
    And I run test for following jira stories: "DNBPLATMIG-2975"
    And I click element by id: "dd-trigger"
    And I see any element with id: "home.page"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

