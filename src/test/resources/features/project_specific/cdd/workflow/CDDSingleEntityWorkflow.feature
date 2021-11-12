#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@common
@P1
@CDDWorkflow_SingleEntity
Feature: [BASE][P1] CDD Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1335
  @DNBPLATMIG-2085
  @DNBPLATMIG-2089
  @DNBPLATMIG-2172
  @DNBPLATMIG-2855
  @DNBPLATMIG-2841
  Scenario: CDD Workflow - Check Assign action (Status: New, Status: Under Investigation)
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I see that active workflow item has following status: "New"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.NEW.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
    And I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.ASSIGNED_TO_ME_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1335
  @DNBPLATMIG-2085
  @DNBPLATMIG-2089
  @DNBPLATMIG-2172
  @DNBPLATMIG-2841
  Scenario: CDD Workflow - Check Request Information action (Status: Awaiting Information)
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I see that active workflow item has following status: "New"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see that active workflow item has following status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.AWAITING_INFORMATION_NOT_ASSIGNED_TO.ACTIONS"
    And I click Key Action button with label: "Information Received"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    When I run test for following jira stories: "DNBPLATMIG-2021,DNBPLATMIG-1706"
    And I click Key Action button with label: "Recommend To Reject"
    And I click button with label: "Save"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.RECOMMEND_TO_REJECT_NOT_ASSIGNED_TO.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-1762"
    And I click Key Action button with label: "Close Reject"
    And I click button with label: "Save"
    And I see alert status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.CLOSED_REJECTED.ACTIONS"
    Then I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-2190"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I see value: "aml controller" in field: "ASSIGNED_TO"
    And I clear step specific jiras
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.ASSIGNED_TO_ME_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Close Accept"
    And I click button with label: "Save"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.CLOSED_ACCEPTED.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-1762"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click on tab with label: "Alert Management"
    And I see value: "aml controller" in field: "ASSIGNED_TO"
    When I run test for following jira stories: "DNBPLATMIG-1765,DNBPLATMIG-1708,DNBPLATMIG-2881"
    And I click Key Action button with label: "Link to New CDD Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.LINKED.ACTIONS"
    And I click Key Action button with label: "Close Reject"
    And I click button with label: "Save"
    And I see alert status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.CLOSED_REJECTED.ACTIONS"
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
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I see alert status: "Closed"
    And I click Key Action button with label: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see no rows in section name: "All Cases"
    And I click Key Action button with label: "Link to New CDD Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click Key Action button with label: "Close Accept"
    And I click button with label: "Save"
    And I see alert status: "Closed"
    And I click Key Action button with label: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see no rows in section name: "All Cases"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page
