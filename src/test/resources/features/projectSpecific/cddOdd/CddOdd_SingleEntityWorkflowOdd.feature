#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@cdd_odd
@P1
@ODD_SingleAEntityWorkflows
Feature: [BASE][P1][DNBPLATMIG-1335][DNBPLATMIG-2085][DNBPLATMIG-2172] CDD ODD - Single Entity Workflow ODD

  Background:
    Given I open environment

  @DNBPLATMIG-1335
  @DNBPLATMIG-2085
  @DNBPLATMIG-2172
  Scenario: Status: New
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    Then I see that active workflow item has following status: "New"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.NEW.ACTIONS"
    When I click Key Action button with label: "Assign To Me"
    Then I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    When I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see that active workflow item has following status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.AWAITING_INFORMATION.ACTIONS"
    When I click Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see that active workflow item has following status: "Under Investigation"
    When I click Key Action button with label: "Close"
    And I enter value: "test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.CLOSED.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-2190"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    When I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    Then I see value: "aml analyst" in field: "pairRight fieldspan_EIM_SMPrintSummaryAssignedTo"
    When I clear step specific jiras
    Then I see alert status: "Under Investigation"
    When I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see alert status: "Linked"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.ODD.ALERT.STATUS.LINKED.ACTIONS"
    When I click Key Action button with label: "Unlink"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I logout from application