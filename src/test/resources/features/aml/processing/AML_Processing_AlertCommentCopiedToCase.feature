@all
@common
@P2
@AlertCommentCopiedToCase
Feature: [AML][P2] Processing - Alert comment copied to Case

  Background:
    Given I open environment

  @DNBPLATMIG-459
  Scenario:  Alert Comment - Alert comment copied to Case (Link to New Case)
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "Automated Test", type: "AML", organizationUnit: "Norway Eiendom", score: "99"
    And I click button with label: "Assign"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test assign" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I wait here for: "2" seconds
    And I hove over element with title: "Alert Details"
    And I click on link with text: "Audit"
    And I enter value: "09/09/2018" to text field: "ACTION_DATE_FROM"
    And I click button with label: "Search"
    And I see value: "Test assign" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Other" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I click button with label: "Assign"
    And I select value: "Alert Ready For Treatment" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test for treatment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I wait here for: "2" seconds
    And I enter value: "09/09/2018" to text field: "ACTION_DATE_FROM"
    And I click button with label: "Search"
    And I see value: "Test for treatment" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Alert Ready For Treatment" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I click on link with text: "Alert Details"
    When I run test for following jira stories: "DNBPLATMIG-622"
    And I click button with label: "Link to New Case"
    And I see value: "New Case" in text field: "CASE_NAME"
    And I enter value: "text" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I see value: "text" in text field: "CASE_NARRATIVE"
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-459
  Scenario:  Alert Comment - Alert comment copied to Case (toolbar button)
    And I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "Automated Test", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I click button with label: "Assign"
    And I select value: "Re-assign in absence" from dropdown list with name: "REASON_CODE"
    And I enter value: "Re-assign in absence test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I hove over element with title: "Alert Details"
    And I click on link with text: "Audit"
    And I enter value: "09/09/2018" to text field: "ACTION_DATE_FROM"
    And I click button with label: "Search"
    And I see value: "Re-assign in absence test" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Re-assign in absence" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I click button with label: "Assign"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I enter value: "other test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "09/09/2018" to text field: "ACTION_DATE_FROM"
    And I click button with label: "Search"
    And I see value: "other test" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Other" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I click on link with text: "Alert Details"
    When I run test for following jira stories: "DNBPLATMIG-622"
    And I click icon button with hint: "Create New Case"
    And I see value: "New Case" in text field: "CASE_NAME"
    And I enter value: "text" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I see value: "text" in field: "CASE_NARRATIVE"
    And I select menu option: "Logout" to call screen
    Then I am on login page


  @DNBPLATMIG-622
  Scenario:  Alert Comment - Alert comment copied to Case (one click)
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "Automated Test", type: "AML", organizationUnit: "Norway Eiendom", score: "99"
    And I click button with label: "Assign"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I enter value: "other test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I hove over element with title: "Alert Details"
    And I click on link with text: "Audit"
    And I enter value: "09/09/2018" to text field: "ACTION_DATE_FROM"
    And I click button with label: "Search"
    And I see value: "other test" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Other" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I click button with label: "Assign"
    And I select value: "Re-assign in absence" from dropdown list with name: "REASON_CODE"
    And I enter value: "Re-assign in absence test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "09/09/2018" to text field: "ACTION_DATE_FROM"
    And I click button with label: "Search"
    And I see value: "Re-assign in absence test" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Re-assign in absence" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I click on link with text: "Alert Details"
    And I create new Case from Alert by one click with type: "AML - Manual"
    And I see value: "Re-assign in absence test" in field: "CASE_NARRATIVE"
    And I select menu option: "Logout" to call screen
    Then I am on login page

