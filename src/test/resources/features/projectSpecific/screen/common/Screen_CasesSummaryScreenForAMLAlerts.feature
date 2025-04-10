@all
@screen
@P2
@CasesSummaryForAMLAlerts
Feature: [EIM SCREENS] Summary screen cases for AML alerts

  Background:
    Given I open environment
    When I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-6587
  Scenario:
    When I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "11665554988" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I enter value: "11665554988" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    #And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "EIM_ListCustomersMatching"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section id: "EIM_ListCustomersMatching"
    #And I click on link in row: "<string>" in field "<string>" in section id: "<string>"
    #And I click first link in field id: "CUSTOMER_NAME"
    And I enter value: "C202207130010DNNO" to filter field: "Case Identifier"
    Then I do not see any value in column name: "ALTINN_SUBMITTED" in section: "EIM_CustAccountCasesPersonal"
    When I click first link in field id: "CASE_NAME"
    And I click on tab with label: "Audit Log"
    And I go to next page
    And I see value: "13/07/2022 12:13:45" in row: "2" in column with text: "Date" in section name: "Audit Log"
