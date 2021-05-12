#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@ignore
@REVIEW_ME

@odd
@P1
@ODD_SingleAEntityWorkflows
Feature: [BASE][P1] ODD Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1335,DNBPLATMIG-2085
  Scenario: ODD Workflow - Check Close action (Status: New)
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I see that active workflow item has following status: "New"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.NEW.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
    And I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Request Information"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see that active workflow item has following status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.AWAITING_INFORMATION.ACTIONS"
    And I click Key Action button with label: "Close"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.CLOSED.ACTIONS"
    And I click Key Action button with label: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I click Key Action button with label: "Link to New Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.LINKED.ACTIONS"
    And I click Key Action button with label: "Unlink"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I select menu option: "Logout" to call screen
    Then I am on login page
