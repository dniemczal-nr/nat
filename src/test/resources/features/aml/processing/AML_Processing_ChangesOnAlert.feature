@all
@aml
@P2
@ChangesOnAlert
Feature: [AML][P2] Processing - Changes on Alert

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-548
  @DNBPLATMIG-717
  @DNBPLATMIG-577
  @DNBPLATMIG-791
  @DNBPLATMIG-834
  @DNBPLATMIG-878
  @DNBPLATMIG-938
  Scenario: [DNBPLATMIG-548][DNBPLATMIG-717][DNBPLATMIG-577][DNBPLATMIG-791][DNBPLATMIG-834][DNBPLATMIG-878][DNBPLATMIG-938] Dropdown validation for active statuses on All Alerts Page
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
      | VALUE                       | DROPDOWN FIELD NAME |
      | Awaiting Information        | STATUS_RESOURCE_KEY |
      | Block Requested             | STATUS_RESOURCE_KEY |
      | Information Received        | STATUS_RESOURCE_KEY |
      | Linked                      | STATUS_RESOURCE_KEY |
      | New                         | STATUS_RESOURCE_KEY |
      | Pending                     | STATUS_RESOURCE_KEY |
      | Reassigned for Dual Control | STATUS_RESOURCE_KEY |
      | Recommend To Accept         | STATUS_RESOURCE_KEY |
      | Recommend To Reject         | STATUS_RESOURCE_KEY |
      | Referred                    | STATUS_RESOURCE_KEY |
      | Reopened                    | STATUS_RESOURCE_KEY |
      | Review Completed            | STATUS_RESOURCE_KEY |
      | Review Requested            | STATUS_RESOURCE_KEY |
      | Triage                      | STATUS_RESOURCE_KEY |
      | Under Investigation         | STATUS_RESOURCE_KEY |
    And I logout from application

  @DNBPLATMIG-548
  @DNBPLATMIG-717
  @DNBPLATMIG-577
  @DNBPLATMIG-791
  @DNBPLATMIG-834
  @DNBPLATMIG-878
  @DNBPLATMIG-938
  Scenario: [DNBPLATMIG-548][DNBPLATMIG-717][DNBPLATMIG-577][DNBPLATMIG-791][DNBPLATMIG-834][DNBPLATMIG-878][DNBPLATMIG-938] Dropdown validation for inactive statuses on All Alerts Page
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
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
    And I logout from application

  @DNBPLATMIG-416
  Scenario: [DNBPLATMIG-416] Dropdown validation for orgunits on All Alerts Page
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME |
      | USA LC                  | ORGUNIT_ID          |
      | Denmark LC              | ORGUNIT_ID          |
      | Norway Asset Management | ORGUNIT_ID          |
      | Norway Eiendom          | ORGUNIT_ID          |
      | Norway Livsforsikring   | ORGUNIT_ID          |
      | Singapore SME           | ORGUNIT_ID          |
      | WLM Denmark             | ORGUNIT_ID          |
    And I logout from application

  @DNBPLATMIG-34
  @DNBPLATMIG-529
  @DNBPLATMIG-789
  Scenario: [DNBPLATMIG-34][DNBPLATMIG-529][DNBPLATMIG-789] Changes on Alert - preparing data
    When I create new Alert with alertDescription: "Test request information", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I am getting Alert ID from main content on Alert Details Page
    Then I see following values in field
      | VALUE          | FIELD NAME                                  |
      | admin lastname | pairRight fieldspan_AML__AlertLastUpdatedBy |
      | Triage         | pairRight fieldspan_AML__Status             |
    And I logout from application

  @DNBPLATMIG-34
    @DNBPLATMIG-529
    @DNBPLATMIG-789
    @DNBPLATMIG-406
    @DNBPLATMIG-1703
  Scenario Outline: [DNBPLATMIG-34][DNBPLATMIG-529][DNBPLATMIG-789][DNBPLATMIG-406][DNBPLATMIG-1703] Changes on Alert - <keyAction>
    When I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "<keyAction>"
    And I select value: "Further Information <value> from BU" from dropdown list with name: "REASON_CODE"
    And I enter value: "Change status test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see value: "<status>" in field: "pairRight fieldspan_AML__Status"
    And I logout from application

    Examples:
      | keyAction               | status               | value    |
      | Request for Information | Awaiting Information | Required |
      | Information Received    | Triage               | Received |

  @DNBPLATMIG-478
  @DNBPLATMIG-407
  @DNBPLATMIG-405
  @DNBPLATMIG-409
  Scenario: [DNBPLATMIG-478][DNBPLATMIG-407][DNBPLATMIG-405][DNBPLATMIG-409] Changes on Alert - Key action Close validation
    When I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Close"
    Then I see following values in dropdown field
      | VALUE                                                          | DROPDOWN FIELD NAME |
      | Activity that warrants close follow-up.                        | REASON_CODE         |
      | Awaiting further activity.                                     | REASON_CODE         |
      | Customer behavior appears normal.                              | REASON_CODE         |
      | Previously MT-reported. Awaiting submitting additional report. | REASON_CODE         |
      | Sent BU - unrelated to scenario triggers.                      | REASON_CODE         |
      | Suspicious activity. Sent to AMLU for further investigation.   | REASON_CODE         |
    And I see selected value: "N" in radio button with name: "DNB_ERROR_IN_CUST_DATA"
    When I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-540
  @DNBPLATMIG-478
  @DNBPLATMIG-407
  @DNBPLATMIG-676
  Scenario: [DNBPLATMIG-540][DNBPLATMIG-478][DNBPLATMIG-407][DNBPLATMIG-676] Changes on Alert - Key action close
    When I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Close"
    And I select value: "Customer behavior appears normal." from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see value: "Closed" in field: "pairRight fieldspan_AML__Status"
    And I logout from application

  @DNBPLATMIG-1063
  Scenario: [DNBPLATMIG-1063] Changes on Alert - Audit Log validation after close
    When I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Close" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see value: "Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I see value: "Comments Entered: Test, Inspection reveal erroneous customer data: No" in text field: "COMMENT_TEXT"
    And I logout from application

  @DNBPLATMIG-540
  @DNBPLATMIG-478
  @DNBPLATMIG-407
  @DNBPLATMIG-676
  Scenario: [DNBPLATMIG-540][DNBPLATMIG-478][DNBPLATMIG-407][DNBPLATMIG-676] Changes on Alert - Reopen
    When I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Reopen"
    And I select value: "Justification Received" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test reopen" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see value: "Triage" in field: "pairRight fieldspan_AML__Status"
    And I logout from application

  @DNBPLATMIG-737
  @DNBPLATMIG-738
  @DNBPLATMIG-801
  Scenario: [DNBPLATMIG-737][DNBPLATMIG-738][DNBPLATMIG-801] Changes on Alert - Link To New Case
    When I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To New Case"
    And I enter value: "Test Case" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    Then I see value: "Linked" in field: " STATUS_RESOURCE_KEY" in the table
    And I logout from application

  @DNBPLATMIG-760
  Scenario Outline: [DNBPLATMIG-760] Changes on Alert - Preparing alerts
    When I create new Alert with alertDescription: "<description>", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I am getting Alert ID from main content on Alert Details Page
    And I link Alert to New Customer as Main Subject with customerId: "<custID>"
    And I logout from application

    Examples:
      | description    | custID      |
      | testAMLAlerts1 | 10801050000 |
      | testAMLAlerts2 | 10801050000 |
      | testAMLAlerts3 | 10801050000 |

  @DNBPLATMIG-787
  @DNBPLATMIG-778
  @DNBPLATMIG-878
  Scenario: [DNBPLATMIG-787][DNBPLATMIG-778][DNBPLATMIG-878] Changes on Alert - Open AML Alerts tab validation
    When I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Details"
    Then I see at least: "1" rows in section name: "Open AML Alerts"
    And I logout from application

  @DNBPLATMIG-787
  @DNBPLATMIG-778
  @DNBPLATMIG-878
  Scenario: [DNBPLATMIG-787][DNBPLATMIG-778][DNBPLATMIG-878] Changes on Alert - Awaiting Information
    When I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "19/11/2000" to text field: "CREATION_TIMESTAMP_FROM"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I click icon button with hint: "Assign To Me"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I store value in field: "ALERT_IDENTIFIER"
    Then I see value: "admin lastname" in field: "pairRight fieldspan_AML__AssignedTo"
    When I click Key Action button with label: "Request for Information"
    And I select value: "Further Information Required from BU" from dropdown list with name: "REASON_CODE"
    And I enter value: "Change status Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see value: "Awaiting Information" in field: "pairRight fieldspan_AML__Status"
    When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section name: "My Alerts"
    And I logout from application

  @DNBPLATMIG-417
  @DNBPLATMIG-853
  Scenario: [DNBPLATMIG-417][DNBPLATMIG-853] Find Alert by Scenario
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "01/01/2000" to text field: "CREATION_TIMESTAMP_FROM"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I click element with label: "Search"
    Then I see following columns in section
      | COLUMN NAME      | SECTION NAME    |
      | SFO-code         | Matching Alerts |
      | Customer Segment | Matching Alerts |
    When I click button with label: "Clear"
    And I enter value: "01/01/2000" to text field: "CREATION_TIMESTAMP_FROM"
    And I enter value: "PERS" to text field: "CUSTOMER_SEGMENT"
    And I click element with label: "Search"
    And I run test for following jira stories: "DNBPLATMIG-929"
    And I create new Alert with alertDescription: "Test", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "HABIB AL-LOUBIRI HABIB"
    And I link Case to Alert
    Then I see value: "AL-LOUBIRI HABIB, HABIB" in field: "pairRight fieldspan_AML__CaseName"
    When I create new Alert with alertDescription: "Test1", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "AMOS MIDZI BERNARD"
    And I click on link with text: "Alert Details"
    And I click AML Key Action button with label: "Link To New Case"
    Then I see value: "MIDZI BERNARD (MUGENVA) AMOS, AMOS" in field: "pairRight fieldspan_DNB_AML__CaseName_Edit"
    When I enter value: "Test2" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    Then I see value: "MIDZI BERNARD (MUGENVA) AMOS, AMOS" in field: "pairRight fieldspan_AML__CaseName_Edit"
    And I logout from application

  @DNBPLATMIG-1116
  @DNBPLATMIG-1327
  Scenario: [DNBPLATMIG-1116][DNBPLATMIG-1327] PEP RCA Sanction status On other watch list is editable for all the users on any alert
    When I select menu option: "Group Work->All Alerts" to call screen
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
