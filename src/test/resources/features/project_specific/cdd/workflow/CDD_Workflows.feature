@all
@cdd_odd
@P1
@CDDWorkflowsAssign
Feature: [BASE][P1] CDD Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1254
  Scenario: [DNBPLATMIG-1254] CDD Workflow - Check Assign action (Status: New)
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    Then I see alert status: "New"
    When I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    When I click on tab with label: "Alert Management"
    Then I see value: "userek test" in field: "pairRight fieldspan_EIM_SMPrintSummaryAssignedTo"
    When I click Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    When I click element with label: "Alert Management"
    Then I see value: "aml analyst" in field: "pairRight fieldspan_EIM_SMPrintSummaryAssignedTo"
    When I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    When I click element with label: "Alert Management"
    Then I see value: "userek test" in field: "pairRight fieldspan_EIM_SMPrintSummaryAssignedTo"
    When I run test for following jira stories: "DNBPLATMIG-1922"
    And I click Key Action button with label: "Request For Information"
    Then I see value: "Investigation in Progress" in dropdown list with name: "REASON_CODE"
    When I click button with label: "Save"
    And I clear step specific jiras
    Then I see alert status: "Awaiting Information"
    When I logout from application

  @DNBPLATMIG-1878
  Scenario: [DNBPLATMIG-1878] Check if assign to me mass action works correctly for CDD alerts
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I go to Home Page
    When I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click on select check box in row: "2" in section name: "CDD Alerts"
    And I click icon button with hint: "Assign To Me"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1922
    @DNBPLATMIG-3147
  Scenario: [AC S3][DNBPLATMIG-1922][DNBPLATMIG-3147] Updated reason codes for CDD alerts
    When I log into application by login: "admin" and password: "password"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Close Accept"
    And I see value: "Customer Accepted" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Red flag identified" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    When I run test for following jira stories: "DNBPLATMIG-3147"
    And I click Key Action button with label: "Recommend To Reject"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    And I enter value: "Recommend to Reject Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Recommend To Reject"
    And I click Key Action button with label: "Close Reject"
    And I see value: "Customer Accepted" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Red flag identified" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3031
    @DNBPLATMIG-3048
    @DNBPLATMIG-3047
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-3031][DNBPLATMIG-3048][DNBPLATMIG-3047] Key Action "Request for information" has to be removed from CDD Employee in status new
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.NEW.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-3048"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I see value: "Linked Closed" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked Closed"
    Then I logout from application

    Examples:
      | domain                    |
      | CDD - Customer Acceptance |
      | CDD - Employee            |

  @DNBPLATMIG-2856
  @DNBPLATMIG-2747
    @DNBPLATMIG-3145
  Scenario: [AC S2][AC S3][DNBPLATMIG-2856][DNBPLATMIG-2747][DNBPLATMIG-3145] I check Mass Close for CDD Alerts (All Alerts)
    When I log into application by login: "admin" and password: "password"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "CDD - Close Accept"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_CDD_AllAlerts_MassCloseAcceptPopUpDNB_CDD_AllAlerts_MassCloseAccept_SaveMassAction10_spanicon"
    And I see success containing message: "Workflow action completed."
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend To Reject" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "CDD - Close Reject"
    And I select value: "Red flag identified" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_CDD_AllAlerts_MassCloseRejectPopUpDNB_CDD_AllAlerts_MassCloseReject_SaveMassAction10_spanicon"
    And I see success containing message: "Workflow action completed."
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I run test for following jira stories: "DNBPLATMIG-3145"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    Then I see at least: "1" rows in section name: "Audit Log"
    And I clear step specific jiras
    #And I select performed current date to
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    And I see value: "Mass Close Reject" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "CDD - Close Reject"
    And I select value: "Red flag identified" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_CDD_AllAlerts_MassCloseRejectPopUpDNB_CDD_AllAlerts_MassCloseReject_SaveMassAction10_spanicon"
    And I see success containing message: "Workflow action completed."
    Then I logout from application

  @DNBPLATMIG-3032
    @DNBPLATMIG-3114
    @DNBPLATMIG-3147
  Scenario Outline: [AC S1][AC S2][AC S3][DNBPLATMIG-3032][DNBPLATMIG-3114][DNBPLATMIG-3147] Change of reason codes in CDD employee alerts
    When I log into application by login: "admin" and password: "password"
    And I go to any active Alert with status: "New", type: "<domain>" and with main customer name: "* "
    And I click Key Action button with label: "Assign To Me"
    When I run test for following jira stories: "DNBPLATMIG-3147"
    And I click Key Action button with label: "Recommend To Reject"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Customer cancelled onboarding request | REASON_CODE         |
      | Customer outside of strategy          | REASON_CODE         |
      | Red flag identified                   | REASON_CODE         |
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    And I enter value: "Recommend to Reject Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-3147"
    And I click Key Action button with label: "Close Reject"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Customer cancelled onboarding request | REASON_CODE         |
      | Customer outside of strategy          | REASON_CODE         |
      | Red flag identified                   | REASON_CODE         |
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    And I enter value: "Close Reject Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I clear step specific jiras
    And I click Key Action button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | Justification Received | REASON_CODE         |
      | Other                  | REASON_CODE         |
      | Received Information   | REASON_CODE         |
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    When I run test for following jira stories: "DNBPLATMIG-3147"
    And I click Key Action button with label: "Close Accept"
    Then I see following values in dropdown field
      | VALUE             | DROPDOWN FIELD NAME |
      | Customer Accepted | REASON_CODE         |
      | Erroneous Alert   | REASON_CODE         |
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    And I enter value: "Close Accept Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I clear step specific jiras
    And I click Key Action button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | Justification Received | REASON_CODE         |
      | Other                  | REASON_CODE         |
      | Received Information   | REASON_CODE         |
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    When I run test for following jira stories: "DNBPLATMIG-3114"
    And I click Key Action button with label: "Request For Information"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Investigation in Progress | REASON_CODE         |
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-3147"
    And I click Key Action button with label: "Information Received"
    Then I see following values in dropdown field
      | VALUE                                | DROPDOWN FIELD NAME |
      | Further Information Received from BU | REASON_CODE         |
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    |
      | CDD - Customer Acceptance |
      | CDD - Employee            |