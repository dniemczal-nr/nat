#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@ignore
@REVIEW_ME

@common
@P1
@CDDWorkflow_SingleEntity
Feature: [BASE][P1] CDD Workflow

  Background:
    Given I open environment


  @DNBPLATMIG-1335,DNBPLATMIG-2085
  Scenario: CDD Workflow - Check Assign action (Status: New, Status: Under Investigation)
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I see that active workflow item has following status: "New"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.NEW.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
#    And I run action: "Assign". I check list of reasons: "WORKFLOW.CDD.ALERT.ACTION.ASSIGN.REASONS"
    And I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-1335,DNBPLATMIG-2085
  Scenario: CDD Workflow - Check Request Information action (Status: Awaiting Information)
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I see that active workflow item has following status: "New"
#    And I run action: "Request Information". I check list of reasons: "WORKFLOW.CDD.ALERT.ACTION.REQUEST_INFORMATION.REASONS"
    And I click Key Action button with label: "Request Information"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see that active workflow item has following status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.AWAITING_INFORMATION_NOT_ASSIGNED_TO.ACTIONS"
    And I click Key Action button with label: "Information Received"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
#  CDD Workflow - Check Recommend to Reject action (Status: Recommend to Accept)
    When I run test for following jira stories: "DNBPLATMIG-2021"
    And I click Key Action button with label: "Recommend to Reject"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.RECOMMEND_TO_REJECT_NOT_ASSIGNED_TO.ACTIONS"
#  CDD Workflow - Check Recommend to Accept action (Status: Recommend to Accept)
#    And I click Key Action button with label: "Close Accept"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see alert status: "Closed"
#    Then I clear step specific jiras
    And I click Key Action button with label: "Rework"
    And I see alert status: "Under Investigation"
#    And I click Key Action button with label: "Rework"
    And I see that active workflow item has following status: "Under Investigation"
#    And I click Key Action button with label: "Recommend to Accept"
#    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.RECOMMEND_TO_ACCEPT_NOT_ASSIGNED_TO.ACTIONS"
    And I click Key Action button with label: "Link to New CDD Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.LINKED.ACTIONS"
    And I click Key Action button with label: "Close Reject"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-1639"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I see following values in table
      | VALUE             | FIELD NAME          | ROW NUMBER | SECTION NAME    |
      | Closed - Rejected | STATUS_RESOURCE_KEY | 1          | Matching Alerts |
    And I clear step specific jiras
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Closed"
    And I click Key Action button with label: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I select menu option: "Logout" to call screen
    Then I am on login page

