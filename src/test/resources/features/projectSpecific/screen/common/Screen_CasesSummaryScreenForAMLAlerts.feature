@all
@screen
@P2
@CasesSummaryForAMLAlerts
Feature: [EIM SCREENS] Summary screen cases for AML alerts

  Background:
    Given I open environment
    When I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-6587
  Scenario: Verification on historical case
    When I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "11665554988" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section id: "EIM_ListCustomersMatching"
    And I click on tab with label: "Accounts Summary"
    And I add column "Case Identifier" to Table
    And I add column "Reported On" to Table
    And I enter value: "C202207130010DNNO" to filter field: "Case Identifier"
    Then I see value: "13/07/2022" in column: "ALTINN_SUBMITTED" in row: "1" in section name: "Cases"
    When I click on link in row: "1" in field "CASE_NAME" in section name: "Cases"
    And I click on tab with label: "Audit logs"
    Then I see value: "13/07/2022 12:13:45" in column: "cell_H_ALTINN_field_logDate_n_DateTime_DNB" in row: "4" in section name: "Audit logs"

  @DNBPLATMIG-6587
  Scenario Outline: Verification on new case
    When I unlock all entities
    And I create new Case with narrativeCase: "<caseNarrative>", type: "<type>", organizationUnit: "<organizationUnit>", reportedBy: "<reportedBy>"
    And I store value in field: "CASE_NAME" under variable with name: "CASE_ID"
    And I navigate to "Subjects" tab on Case Details Page
    Then I link Customer with ID "<customerId>"  to current Case in Customers tab on Case Details Page
    When I logout from application
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<customerId>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section id: "EIM_ListCustomersMatching"
    And I click on tab with label: "Accounts Summary"
    And I add column "Case Identifier" to Table
    And I add column "Reported On" to Table
    And I enter value: "[CASE_ID]" to filter field: "Case Identifier"
    Then I do not see any value in column name: "Reported On" in section: "Cases"
    When I select menu option: "Group Work->All Cases" to call screen
    And I enter value: "[CASE_ID]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section id: "EIM_ListCaseSearchResults_1"
    And I select key action type: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I hove over Key Actions
    And I select key action type: "Submit to Altinn"
    And I click button with label: "Submit"
    Then I see case status: "Pending Approval Altinn"
    When I go to Customer with id: "<customerId>"
    And I click on tab with label: "Accounts Summary"
    And I add column "Case Identifier" to Table
    And I enter value: "[CASE_ID]" to filter field: "Case Identifier"
    Then I see any value in field: "ALTINN_SUBMITTED" in row: "1" in section: "EIM_CustAccountCasesPersonal_interactiveListTable"

    Examples:
      | caseNarrative   | type                      | organizationUnit | reportedBy                                | customerId  |
      | DNBPLATMIG-6587 | AML - Suspicious Activity | Norway PB        | Elnaz Åge-WillyLystad, AB Number: BA86761 | 11665554988 |