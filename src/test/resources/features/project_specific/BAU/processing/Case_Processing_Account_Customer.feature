@all
@bau
@P2
@CaseProcessingCustomerAccountBAU
@alamakota1

Feature: [BAU][P2][DNBES-88][DNBPLATMIG-1268] Case Processing Customer Account-Should receive a warning when trying to add an account to a customer who is not linked to the case

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBES-88_1
  @DNBPLATMIG-1268_1
  Scenario: Validating warning message
    When I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I am getting Case ID from main content on Case Details Page
    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Case"
    And I enter value: "[CUSTOMER_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see warning containing message: "The customer with this Customer ID is not linked to the case."
    And I logout from application

  @DNBES-88_2
  @DNBPLATMIG-1268_2
  Scenario: Linking customer
    When I unlock all entities
    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I link Case to New Customer as Main Subject with customerId: "[CUSTOMER_ID]"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Case"
    And I enter value: "[CUSTOMER_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Accounts"
    And I get first Account Id on Search Accounts Page and store it as variable: "ACCOUNT_ID"
    # Button with label Save. Standard method throws NotInterceptedException, because there are unvisible elements
    # under the same xpath
    And I click element by id: "DNB__SearchAccount_SearchResult_ToCaseGenericListDNB_SaveAccountLinkToCaseBtn_1_110"
    Then I see success containing message: "Workflow action completed."
    And I see value: "[ACCOUNT_ID]" in field: "ACCOUNT_SOURCE_REF_ID"
    And I logout from application