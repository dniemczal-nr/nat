@ignore
@REVIEW_ME

@common
@P2
@AMLHomePage
Feature: [AML][P2] Processing - AML Investigator and Control AML Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-486,DNBPLATMIG-198
  Scenario:  Home Page - AML Investigator and Control AML Home Page
    When I log into application by login: "testerek12" and password: "Password1"
    And I create new Alert with alertDescription: "Description", type: "AML", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "SELINA POTE SELINA"
    And I select menu option: "Home Page" to call screen
    And I see following values in table
      | VALUE              | FIELD NAME    | ROW NUMBER | SECTION NAME |
      | SELINA POTE SELINA | CUSTOMER_NAME | 1          | AML Alerts   |
      | Description        | DESCRIPTION   | 1          | AML Alerts   |
      | Medium             | PRIORITY      | 1          | AML Alerts   |
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "AML Alerts"
    And I click icon button with hint: "Create a new AML case on Customer"
    And I enter value: "Narrative" to text field: "CASE_NARRATIVE"
    And I select value: "AML" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I select menu option: "Home Page" to call screen
    And I click icon button with hint: "Related Cases"
    And I click on link with text: "POTE SELINA, SELINA"
#    And I click on link in row: "1" in field "ell_EIM_AlertListAlertMayRelatedCases_CaseName" in section id: "EIM_AlertListAlertMayRelatedCases_listTable"
    And I select menu option: "Home Page" to call screen
    And I click icon button with hint: "Other Details"
    And I click on link with text: "18201060000"
    And I select menu option: "Logout" to call screen
    And I am on login page