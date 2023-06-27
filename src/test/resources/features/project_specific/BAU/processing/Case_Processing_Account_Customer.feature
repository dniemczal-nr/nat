@all
@bau
@P2
@CaseProcessingCustomerAccountBAU
Feature: [BAU][P2][DNBES-88][DNBPLATMIG-1268] Case Processing Customer Account-Should receive a warning when trying to add an account to a customer who is not linked to the case

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBES-88
  @DNBPLATMIG-1268  
  Scenario: Validating warning message
    When I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I am getting Case ID from main content on Case Details Page
    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Case"
    And I enter value: "[CUSTOMER_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see warning containing message: "The customer with this Customer ID is not linked to the case."
    
  Scenario: Linking customer
    When
    When I go to Case with name: "[CASE_NAME]"
    And I link Case to New Customer as Main Subject with customerId: "[CUSTOMER_ID]"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Case"
    And I enter value: "[CUSTOMER_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Accounts"
    And I store value in field: " ACCOUNT_NAME" in row: "1" in section name: "Matching Accounts"
    And I click element by id: "DNB__SearchAccount_SearchResult_ToCase_1DNB_SaveAccountLinkToCaseBtn_110_spanicon"
    And I see success containing message: "Workflow action completed."
    Then I see value: "[ ACCOUNT_NAME]" in field: "ACCOUNT_NAME" in row: "1" in section: "Accounts"
    And I logout from application
