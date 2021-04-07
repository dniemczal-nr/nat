@REVIEW_ME
@all
@wlm
@P3
@HomePage
Feature: [WLM][P3] Home page configuration

  Background:
    Given I open environment

#  @DNBPLATMIG-198,DNBPLATMIG-653,DNBPLATMIG-627,DNBPLATMIG-626
#  Scenario:  Creating user for testing scenarios: "Attaching new note to the selected alert(s)" and "Creating new task and associating it with selected alert(s)"
#    When I log into application by login: "wlminvestigatorHPC" and password: "Password1"
#    And I select menu option: "Home Page" to call screen
#    And I maximise section: "Search for Alerts"
#    And I enter value: "01/22/2020" to text field: "CREATION_TIMESTAMP_FROM"
#    And I select current date to
#    And I click section with label: "Supplementary Attributes"
#    And I select value: "DS_DE" from dropdown list with name: "AT_DATASOURCE_ID"
#    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
#    And I click button with label: "Search"
#    And I see value: "DS_DE" in field: " AT_DATASOURCE_ID" in row: "1" in section name: "Matching Alerts"
##    DNBPLATMIG-627 Change the order in the dropdown when releasing a WLM alert
#    And I click button with label: "Clear"
#    And I enter value: "WDR%" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
#    And I wait here for: "4" seconds
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
#    And I select value: "Release" from dropdown list with name: "workflowActionId"
#    And I see following values in dropdown field
#      | VALUE                          | DROPDOWN FIELD NAME |
#      | Irrelevant alert, bad hit      | workflowReasonCode  |
#      | False match, but potential hit | workflowReasonCode  |
#      | Real hit                       | workflowReasonCode  |
##    DNBPLATMIG-626 Add "Add Comment" to Select Workflow Action
##    And I select value: "Add comment" from dropdown list with name: "workflowActionId"
##    And I see value: "Not mentioned" in field: "workflowReasonCode"
##    And I enter value: "TEST" to text field: "workflowAuditComment"
##    And I click button with label: "Perform"
##    And I see following values in table
##     | VALUE          | FIELD NAME               | ROW NUMBER | SECTION NAME |
##     | Test           | cell_EIM_AuditComment    |     1      |    Audit log |
##     | Add comment    | cell_EIM_AuditToStatus   |     1      |    Audit log |
##     | Not mentioned  | cell_EIM_AuditReason     |     1      |    Audit log |
#    When I run test for following jira stories: "DNBPLATMIG-637"
##    And I see following values in specific table without header
##      | VALUE                | FIELD NAME   | ROW NUMBER | SECTION NAME  |
##      | 0041000010006        | acctno       | 1          | Parsed Fields |
##      | Detica PLC's Address | addr         | 1          | Parsed Fields |
##      | 0041000010006        | amount       | 1          | Parsed Fields |
##      | 1000000              | baseamount   | 1          | Parsed Fields |
##      | USD                  | basecurrency | 1          | Parsed Fields |
##      | LIBERIA              | country      | 1          | Parsed Fields |
##      | DNSG/100000077       | custno       | 1          | Parsed Fields |
##      | 2010-01-01 16.00.01  | cutofftime   | 1          | Parsed Fields |
##      | O                    | dir          | 1          | Parsed Fields |
##      | AlAbbas PLC          | name         | 1          | Parsed Fields |
##      | DNSG                 | orgunit      | 1          | Parsed Fields |
##      | CHASUS66XXX          | otherbankbic | 1          | Parsed Fields |
##      | 17 NOVEMBER REV      | othername    | 1          | Parsed Fields |
#    And I select menu option: "Logout" to call screen
#    And I am on login page
#
#  @DNBPLATMIG-198
#  Scenario:  Attaching new note to the selected alert(s)
#    When I log into application by login: "wlminvestigatorHPC" and password: "Password1"
#    And I select menu option: "Home Page" to call screen
#    And I maximise section: "Search for Alerts"
#    And I click section with label: "Linked To"
#    And I wait here for: "1" seconds
#    And I enter value: "AT#T#2019#MASS#WF_USD03666" to text field with Id: "DNB_WLM_HomeAlertsSearch__WLM_AlertsSearch_MessageID"
#    And I click button with label: "Search"
#    And I see at least: "1" rows in section name: "Matching Alerts"
#    And I click on select check box in row: "1" in section name: "Matching Alerts"
#    And I click icon button with hint: "Attach new Note to selected alert(s)"
#    And I enter value: "test note added during performing automated tests" to text field: "COMMENT_TEXT"
#    And I click button with label: "Save" in popup section name: "Add Note"
#    And I go to alert details related to message "AT#T#2019#MASS#WF_USD03666" and store alert ID in ALERT_IDENTIFIER
#    And I wait here for: "5" seconds
#    And I click element with label: "Notes"
#    And I see value: "test note added during performing automated tests" in field: "cell_EIM_AlertNote" in row: "1" in section name: "Notes"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
#  @DNBPLATMIG-198
#  Scenario:  Creating new task and associating it with selected alert(s)
#    When I log into application by login: "wlminvestigatorHPC" and password: "Password1"
#    And I maximise section: "Search for Alerts"
#    And I click section with label: "Linked To"
#    And I wait here for: "1" seconds
#    And I enter value: "AT#T#2019#MASS#WF_USD03668" to text field with Id: "DNB_WLM_HomeAlertsSearch__WLM_AlertsSearch_MessageID"
#    And I click button with label: "Search"
#    And I see at least: "1" rows in section name: "Matching Alerts"
#    And I click on select check box in row: "1" in section name: "Matching Alerts"
#    And I click icon button with hint: "Create new task and associate with selected alert(s)"
#    And I enter value: "test task created during performing automated tests" to text field: "DESCRIPTION"
#    And I enter value: "01/04/2050" to text field: "DUEDATE"
#    And I click button with label: "Save"
#    And I click on link with text: "My Tasks"
#    And I enter value: "01/04/2050" to text field: "DUE_DATE_CALENDAR"
#    And I click button with label: "Show Selected Day"
#    And I see value: "test task created during performing automated tests" in field: "cell_EIM_TaskDaily_urlLink" in row: "1" in section id: "EIM_ListTask"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
#  @DNBPLATMIG-198
#  Scenario:  Sending notification to chosen user
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Watch List Manager"
#    And I maximise section: "Search for Alerts"
#    And I click section with label: "Linked To"
#    And I wait here for: "1" seconds
#    And I enter value: "AT#T#2019#MASS#WF_USD03667" to text field with Id: "WLM_AlertsSearch__WLM_AlertsSearch_MessageID"
#    And I click button with label: "Search"
#    And I see at least: "1" rows in section name: "Matching Alerts"
#    And I click on select check box in row: "1" in section name: "Matching Alerts"
#    And I click icon button with hint: "Send notification"
#    And I see page with title: "Search EIM User"
#    And I enter value: "AT-wlmSN AT-investigatorSN" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link with text: "AT-wlmSN AT-investigatorSN"
#    And I enter value: "test notification added during performing automated tests" to text field: "NOTIFICATION"
#    And I click button with label: "Send"
#    And I select menu option: "Logout" to call screen
#    And I am on login page
#    And I log into application by login: "wlminvestigatorSN" and password: "Password1"
#    And I click button with label: "My Notifications *"
##    And I see value: "test notification added during performing automated tests" in cell: "3" in row: "1" in section id: "EIM_ListNotificationMyNotifNotificationsInbox"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
#  @DNBPLATMIG-198
#  Scenario:  Assigning alerts to user
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Watch List Manager"
#    And I maximise section: "Search for Alerts"
#    And I click section with label: "Linked To"
#    And I wait here for: "1" seconds
#    And I enter value: "AT#T#2019#MASS#WF_USD03669" to text field with Id: "WLM_AlertsSearch__WLM_AlertsSearch_MessageID"
#    And I click button with label: "Search"
#    And I see at least: "1" rows in section name: "Matching Alerts"
#    And I click on select check box in row: "1" in section name: "Matching Alerts"
#    And I click icon button with hint: "Assign"
#    And I see page with title: "Search EIM User"
#    And I enter value: "AT-wlmAA AT-investigatorAA" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link with text: "AT-wlmAA AT-investigatorAA"
#    And I enter value: "assignment done during performing automated tests" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see value: "AT-wlmAA AT-investigatorAA" in field: "ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page

  @DNBPLATMIG-316
  Scenario:  Blocked alerts should not be shown on the homepage
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#HomePage_BlockedAlert"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run Request Block action
#    And I run Block action with reason ""
    # Moved to the home page, search for alert
#    And I maximise section: "Search for Alerts"
#    And I wait here for: "2" seconds
#    And I click section with label: "Linked To"
#    And I enter value: "[MESSAGE_ID]" to text field: "AT_MESSAGE_IDENTIFIER"
#    And I click button with label: "Search"
#    And I see no rows in section name: "Matching Alerts"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-316
  Scenario:  Released alerts should not be shown on the homepage
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#HomePage_ReleasedAlert"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run Release action with reason ""
    # Moved to the home page, search for alert
#    And I maximise section: "Search for Alerts"
#    And I wait here for: "2" seconds
#    And I click section with label: "Linked To"
#    And I enter value: "[MESSAGE_ID]" to text field: "AT_MESSAGE_IDENTIFIER"
#    And I click button with label: "Search"
#    And I see no rows in section name: "Matching Alerts"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-355
  Scenario:  Alerts highlighting based on the cutoff time. Time crossed.
    When I log into application by login: "homepage_highlighting" and password: "Password1"
    And I search for alert on home page related message: "AT#T#2019#FOT_DS_DNBPLATMIG355_GREENALERT_01"
    And I see no warning background in row: "1" for field: "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-355
  Scenario:  Alerts highlighting based on the cutoff time. Time crossed.
    When I log into application by login: "homepage_highlighting" and password: "Password1"
    Then I search for alert on home page related message: "AT#T#2019#FOT_DS_DNBPLATMIG355_REDALERT_01"
    And I see warning background in row: "1" for field: "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select menu option: "Logout" to call screen
    Then I am on login page
