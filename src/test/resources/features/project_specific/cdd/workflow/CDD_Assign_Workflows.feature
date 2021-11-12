@all
@common
@P1
@CDDWorkflowsAssign
Feature: [BASE][P1] CDD Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1254
  @DNBPLATMIG-2696
  Scenario: CDD Workflow - Check Assign action (Status: New)
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    When I run test for following jira stories: "@DNBPLATMIG-2696"
    And I click on link with text: "Customer Type"
    And I see any value in field: "CUSTOMER_TYPE" in row: "1" in section: "Matching Users"
    And I click on link with text: "Customer Type"
    And I see any value in field: "CUSTOMER_TYPE" in row: "1" in section: "Matching Users"
    And I clear step specific jiras
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I see alert status: "New"
    And I click Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "test 1" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I see value: "aml analyst" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Request Information"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1878
  Scenario: Check if assign to me mass action works correctly for CDD alerts
    Then I am on login page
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
