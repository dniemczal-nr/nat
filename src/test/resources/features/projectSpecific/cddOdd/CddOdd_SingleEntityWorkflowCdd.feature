#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@cdd_odd
@P1
@CDDWorkflow_SingleEntity
Feature: [BASE][P1] CDD ODD - Single Entity Workflow CDD

  Background:
    Given I open environment

  @DNBPLATMIG-1335
  @DNBPLATMIG-2085
  @DNBPLATMIG-2089
  @DNBPLATMIG-2172
  @DNBPLATMIG-2855
  @DNBPLATMIG-2841
  Scenario: [DNBPLATMIG-1335][DNBPLATMIG-2085][DNBPLATMIG-2089][DNBPLATMIG-2172][DNBPLATMIG-2855][DNBPLATMIG-2841] Check Assign action (Status: New, Status: Under Investigation)
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    Then I see that active workflow item has following status: "New"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.NEW.ACTIONS"
    When I click Key Action button with label: "Assign To Me"
    Then I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.ASSIGNED_TO_ME_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1335
  @DNBPLATMIG-2085
  @DNBPLATMIG-2089
  @DNBPLATMIG-2172
  @DNBPLATMIG-2841
  @DNBPLATMIG-3147
  Scenario: [AC S3][DNBPLATMIG-1335][DNBPLATMIG-2085][DNBPLATMIG-2089][DNBPLATMIG-2172][DNBPLATMIG-2841][DNBPLATMIG-3147] Check Request Information action (Status: Awaiting Information)
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "2" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    Then I see that active workflow item has following status: "New"
    When I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see that active workflow item has following status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.AWAITING_INFORMATION_NOT_ASSIGNED_TO.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-3147"
    And I click Key Action button with label: "Information Received"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    When I run test for following jira stories: "DNBPLATMIG-2021,DNBPLATMIG-1706,DNBPLATMIG-3147"
    And I click Key Action button with label: "Recommend To Reject"
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Recommend to Reject Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I clear step specific jiras
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.RECOMMEND_TO_REJECT_ASSIGNED_TO.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-1762,DNBPLATMIG-3147"
    And I click Key Action button with label: "Close Reject"
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Close Reject Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    When I clear step specific jiras
    Then I see alert status: "Closed - Rejected"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.CLOSED_REJECTED.ACTIONS"
    When I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-2190"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    When I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    Then I see value: "aml controller" in field: "pairRight fieldspan_EIM_SMPrintSummaryAssignedTo"
    When I clear step specific jiras
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.ASSIGNED_TO_ME_UNDER_INVESTIGATION.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-3147"
    And I click Key Action button with label: "Close Accept"
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Close Accept Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.CLOSED_ACCEPTED.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-1762"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click on tab with label: "Alert Management"
    Then I see value: "aml controller" in field: "pairRight fieldspan_EIM_SMPrintSummaryAssignedTo"
    When I run test for following jira stories: "DNBPLATMIG-1765,DNBPLATMIG-1708,DNBPLATMIG-2881"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.LINKED.ACTIONS"
    When I click Key Action button with label: "Close Reject"
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Close Reject Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Closed - Rejected"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.CLOSED_REJECTED.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-1639"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE             | FIELD NAME          | ROW NUMBER | SECTION NAME    |
      | Closed - Rejected | STATUS_RESOURCE_KEY | 1          | Matching Alerts |
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see alert status: "Closed - Rejected"
    When I click Key Action button with label: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see no rows in section name: "All Cases"
    When I click Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Close Accept"
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Close Accept Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Closed - Accepted"
    When I click Key Action button with label: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see no rows in section name: "All Cases"
    When I clear step specific jiras
    And I logout from application