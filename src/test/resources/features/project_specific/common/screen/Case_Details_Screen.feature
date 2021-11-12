@all
@common
@P2
@CaseDetailsScreen
Feature: [BASE][P2] Admin Permissions

  Background:
    Given I open environment

  @DNBPLATMIG-3002
  Scenario: Case Name - Case UI change to Old UI when open case from Alert by click on Case name on Alert Management tab
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click on tab with label: "Alert Management"
    And I click on link with text: "[CASE_NAME]"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I logout from application

  @DNBPLATMIG-3189
  Scenario Outline: Case Name - Case Name is not displayed correctly (Create a new AML Case on Customer via one click)
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with name: "PATRICK CHINAMASA"
    And I hove toolbar button with name: "Create a new AML case on Customer" and select value: "<domain>"
    And I see value: "CHINAMESA, PATRICK" in field: "CASE_NAME"
    And I logout from application

    Examples:
      | domain                       |
      | AML                          |
      | AML - Suspicious Activity    |
      | AML - Manual                 |
      | AML - External               |
      | AML - Employee               |
      | AML - External Employee      |
      | CDD - Customer Acceptance    |
      | CDD - Employee               |
      | ODD - Employee               |
      | CDD - ODD                    |
      | WLM - Employee               |
      | WLM - Sanctions & PEP        |
      | WLM - Filtering Transactions |

  @DNBPLATMIG-3189
  Scenario Outline: Case Name - Case Name is not displayed correctly (Create a new AML Case on Customer via toolbar
  button)
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with name: "PATRICK CHINAMASA"
    And I click icon button with hint: "Create a new AML case on Customer"
    And I see value: "CHINAMESA, PATRICK" in field: "CASE_NAME"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I see value: "CHINAMESA, PATRICK" in field: "CASE_NAME"
    And I logout from application

    Examples:
      | domain                    |
      | AML                       |
      | AML - Suspicious Activity |
      | AML - Manual              |
      | AML- External             |

  @DNBPLATMIG-3189
  Scenario: Case Name - Case Name is not displayed correctly (Link To New Case)
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I see value: "CHINAMESA, PATRICK" in field: "CASE_NAME"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I see value: "CHINAMESA, PATRICK" in field: "CASE_NAME"
    And I logout from application
