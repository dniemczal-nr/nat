@all
@common
@P2
@ChangesOnAlert
Feature: [AML][P2] Processing - Changes on Alert

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario:  Changes on Alert
    When I run test for following jira stories: "DNBPLATMIG-529"
    And I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "Test request information", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    When I run test for following jira stories: "DNBPLATMIG-789"
    And I see value: "admin lastname" in field: "LAST_UPDATED_BY"
    When I run test for following jira stories: "DNBPLATMIG-758"
    #    And I click Key Action button with label: "Assign To Me"
    And I wait here for: "3" seconds
    And I see value: "Triage" in field: "STATUS_RESOURCE_KEY"
    When I run test for following jira stories: "DNBPLATMIG-406"
    And I click AML Key Action button with label: "Request for Information"
    And I select value: "Further Information Required from BU" from dropdown list with name: "REASON_CODE"
    And I enter value: "Change status test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see value: "Awaiting Information" in field: "STATUS_RESOURCE_KEY"
    When I run test for following jira stories: "DNBPLATMIG-1703"
    And I click button with label: "Information Received"
    And I clear step specific jiras
    And I select value: "Further Information Received from BU" from dropdown list with name: "REASON_CODE"
    And I enter value: "Change status Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see value: "Triage" in field: "STATUS_RESOURCE_KEY"
    When I run test for following jira stories: "DNBPLATMIG-478,DNBPLATMIG-407,DNBPLATMIG-405,DNBPLATMIG-409"
    And I click AML Key Action button with label: "Close"
    And I see following values in dropdown field
      | VALUE                                                          | DROPDOWN FIELD NAME |
      | Customer behavior appears normal.                              | REASON_CODE         |
      | Suspicious activity. Sent to AMLU for further investigation.   | REASON_CODE         |
      | Previously MT-reported. Awaiting submitting additional report. | REASON_CODE         |
      | High-risk customer that warrants close follow-up.              | REASON_CODE         |
      | Customer behavior appears normal.                              | REASON_CODE         |
    And I select value: "Customer behavior appears normal." from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    When I run test for following jira stories: "DNBPLATMIG-540,DNBPLATMIG-478,DNBPLATMIG-407,DNBPLATMIG-676"
    And I see selected value: "N" in radio button with name: "DNB_ERROR_IN_CUST_DATA"
    And I click button with label: "Save"
    And I see value: "Closed" in field: "STATUS_RESOURCE_KEY"
    When I run test for following jira stories: "DNBPLATMIG-1063"
    And I hove over element with title: "Alert Details"
    And I click on link with text: "Audit"
    And I select value: "Close" from dropdown list with name: "DNB_ACTION"
    And I click button with label: "Search"
    And I see value: "Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I see part of value: "Comments Entered: Test, Inspection reveal erroneous customer data: No" in field: "cell_EIM_AuditComment" in row: "1" in section: "Audit Log"
    When I run test for following jira stories: "DNBPLATMIG-540,DNBPLATMIG-478,DNBPLATMIG-407,DNBPLATMIG-676"
    And I click button with label: "Reopen"
    And I select value: "Justification Received" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test reopen" to text field: "COMMENT"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-737,DNBPLATMIG-738"
    And I click AML Key Action button with label: "Link To New Case"
    And I enter value: "Test Case" to text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-738,DNBPLATMIG-801"
    And I see value: "Norway Eiendom" in dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-760"
    And I create new Alert with alertDescription: "testAMLAlerts1", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I create new Alert with alertDescription: "testAMLAlerts2", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I create new Alert with alertDescription: "testAMLAlerts3", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerId: "10801050000"
    And I click element with label: "Alert Details"
    And I store value in field: "ALERT_IDENTIFIER"
    And I wait here for: "4" seconds
    And I see at least: "1" rows in section name: "Open AML Alerts"
    When I run test for following jira stories: "DNBPLATMIG-548,DNBPLATMIG-717,DNBPLATMIG-577,DNBPLATMIG-791,DNBPLATMIG-834,DNBPLATMIG-878"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    When I run test for following jira stories: "DNBPLATMIG-548,DNBPLATMIG-717,DNBPLATMIG-577,DNBPLATMIG-791,DNBPLATMIG-834,DNBPLATMIG-878,DNBPLATMIG-938"
    And I see following values in dropdown field
      | VALUE                       | DROPDOWN FIELD NAME |
      | Awaiting Information        | STATUS_RESOURCE_KEY |
      | Block Requested             | STATUS_RESOURCE_KEY |
      | Information Received        | STATUS_RESOURCE_KEY |
      | Linked                      | STATUS_RESOURCE_KEY |
      | New                         | STATUS_RESOURCE_KEY |
      | Pending                     | STATUS_RESOURCE_KEY |
      | Reassigned for Dual Control | STATUS_RESOURCE_KEY |
      | Recommend to Accept         | STATUS_RESOURCE_KEY |
      | Recommend to Reject         | STATUS_RESOURCE_KEY |
      | Referred                    | STATUS_RESOURCE_KEY |
      | Reopened                    | STATUS_RESOURCE_KEY |
      | Review Completed            | STATUS_RESOURCE_KEY |
      | Review Requested            | STATUS_RESOURCE_KEY |
      | Suspected                   | STATUS_RESOURCE_KEY |
      | Triage                      | STATUS_RESOURCE_KEY |
      | Under Investigation         | STATUS_RESOURCE_KEY |
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Blocked                   | STATUS_RESOURCE_KEY |
      | Blocked - Not Reported    | STATUS_RESOURCE_KEY |
      | Closed - Accepted         | STATUS_RESOURCE_KEY |
      | Closed - Rejected         | STATUS_RESOURCE_KEY |
      | Closed by System          | STATUS_RESOURCE_KEY |
      | Confirmed                 | STATUS_RESOURCE_KEY |
      | Disproved                 | STATUS_RESOURCE_KEY |
      | Linked - Reported         | STATUS_RESOURCE_KEY |
      | Linked - Reported/Closed  | STATUS_RESOURCE_KEY |
      | Linked Closed             | STATUS_RESOURCE_KEY |
      | Linked Confirmed          | STATUS_RESOURCE_KEY |
      | Linked-Reported to Altinn | STATUS_RESOURCE_KEY |
      | Released                  | STATUS_RESOURCE_KEY |
      | Unlinked                  | STATUS_RESOURCE_KEY |
    And I click button with label: "Clear"
    When I run test for following jira stories: "DNBPLATMIG-416"
    And I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Agreement Banks      | ORGUNIT_ID          |
      | Bank                 | ORGUNIT_ID          |
      | DNB Asset Management | ORGUNIT_ID          |
      | Norway Eiendom       | ORGUNIT_ID          |
      | DNB Fremtind         | ORGUNIT_ID          |
      | DNB Group            | ORGUNIT_ID          |
      | DNB Livsforsikring   | ORGUNIT_ID          |
      | SME Singapore        | ORGUNIT_ID          |
      | SME Sweden           | ORGUNIT_ID          |
      | WLM Singapore        | ORGUNIT_ID          |
    When I run test for following jira stories: "DNBPLATMIG-787,DNBPLATMIG-778"
    And I click button with label: "Clear"
    And I enter value: "19/11/2000" to text field: "CREATION_TIMESTAMP_FROM"
    And I select current date to
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I click on link with text: "Assign To Me"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I run test for following jira stories: "DNBPLATMIG- 878,DNBPLATMIG-787,DNBPLATMIG-778"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click on tab with label: "Alert Management"
    And I see value: "admin lastname" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Request for Information"
    And I select value: "Further Information Required from BU" from dropdown list with name: "REASON_CODE"
    And I enter value: "Change status Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see value: "Awaiting Information" in field: "STATUS_RESOURCE_KEY"
    And I click on link with text: "My Alerts"
##    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "EIM_InvestigatAlertsMyAlerts_AlertId_filterCell_0"
##    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section name: "My Alerts"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    When I run test for following jira stories: "DNBPLATMIG-778"
#    And I select View with name: "Watch List Manager"
#    And I click button with label: "Clear"
#    And I select current date to
#    And I click section with label: "Supplementary Attributes"
#    And I select value: "EXTERNAL" from dropdown list with name: "SOURCE_SYSTEM"
#    And I click button with label: "Search"
#    When I run test for following jira stories: "DNBPLATMIG-778"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section: "outerSectionEIM_AlertsSearchResults"
#    And I store value in field: "ORGUNIT_CODE"
#    And I click on link with text: "221064313"
#    And I see page with title: "EIM: Customer"
#    And I click icon button with hint: "[Alt+B] Back"
#    And I click on link with text: "20806017"
#    And I see page with title: "EIM: Account: Viking Assistance A/S"
#    And I click icon button with hint: "[Alt+B] Back"
#    And I click on link with text: "00020806017000013842621"
#    And I see page with title: "EIM: Transaction:"
#    And I click icon button with hint: "[Alt+B] Back"
#    And I click Key Action button with label: "Link To New Case"
#    And I enter value: "tester" to text field: "CASE_NARRATIVE"
#    And I click button with label: "Save"
#    And I see value: "WLM Denmark" in dropdown list with name: "ORGANIZATION_UNIT"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-417
  @DNBPLATMIG-853
  Scenario:  Changes on Alert - Find Alert by Scenario
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "01/01/2000" to text field: "CREATION_TIMESTAMP_FROM"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "BEDRIFT UTLAND" from dropdown list with name: "CUSTOMER_SEGMENT_2"
    And I click element with label: "Search"
    And I see following columns in section
      | COLUMN NAME      | SECTION NAME    |
      | SFO-code         | Matching Alerts |
      | Customer Segment | Matching Alerts |
    And I click button with label: "Clear"
    And I enter value: "01/01/2000" to text field: "CREATION_TIMESTAMP_FROM"
    And I enter value: "SME" to text field: "CUSTOMER_SEGMENT"
    And I click element with label: "Search"
    When I run test for following jira stories: "DNBPLATMIG-929"
    And I create new Alert with alertDescription: "Test", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "HABIB AL-LOUBIRI HABIB"
    And I link Case to Alert
    And I see value: "HABIB AL-LOUBIRI HABIB" in field: "CASE_NAME"
    And I create new Alert with alertDescription: "Test1", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "AMOS MIDZI BERNARD"
    And I click on link with text: "Alert Details"
    And I click Key Action button with label: "Link To New Case"
    And I see value: "MIDZI BERNARD (MUGENVA) AMOS, AMOS" in field: "CASE_NAME"
    And I enter value: "Test2" to text field: "CASE_NARRATIVE"
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I see value: "MIDZI BERNARD (MUGENVA) AMOS, AMOS" in field: "CASE_NAME"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1116
  @DNBPLATMIG-1327
  Scenario: Changes on Alert - PEP RCA Sanction status On other watch list is editable for all the users on any alert
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "SM" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I do not see icon button with hint: "SUBJECT_ON_WATCH_LIST_DESC"
    And I logout from application
    Then I am on login page
