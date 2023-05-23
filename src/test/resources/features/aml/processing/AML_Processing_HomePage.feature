@all
@common
@aml
@P2
@AMLHomePage
Feature: [AML][P2][DNBPLATMIG-486][DNBPLATMIG-198] Processing - AML Investigator and Control AML Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-486
  @DNBPLATMIG-198
  Scenario:  Home Page - AML Investigator and Control AML Home Page
    When I log into application by login: "dnb_aml_uk_invest" and password: "Password1"
    And I create new Alert with alertDescription: "Description", type: "AML - Manual", organizationUnit: "UK SME", score: "99"
    And I store value in field: "ALERT_IDENTIFIER"
    And I link Alert to New Customer as Main Subject with customerId: "220533333"
    And I go to Home Page
    And I click on tab with label: "AML Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see following values in table
      | VALUE       | FIELD NAME    | ROW NUMBER | SECTION NAME |
      | SCARLETT JOHANSSON | CUSTOMER_NAME | 1          | AML Alerts   |
      | Description | DESCRIPTION   | 1          | AML Alerts   |
      | Medium      | PRIORITY      | 1          | AML Alerts   |
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "AML Alerts"
    And I click icon button with hint: "Create a new AML case on Customer"
    And I enter value: "Narrative" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I go to Home Page
    And I click on tab with label: "AML Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click icon button with hint: "Related Cases"
    And I click on link with text: "SCARLETT JOHANSSON"
    And I go to Home Page
    And I click icon button with hint: "Other Details"
    And I click on link with text: "220533333"
    And I logout from application
    And I am on login page
