@all
@common
@P1
@CaseNameCustomerDetails
Feature: [BASE][P1][DNBPLATMIG-3002] Common - Case Name - mismatch inside customer details tab "comment from previous investigations" after linking customer to the case

  Background:
    Given I open environment

  @DNBPLATMIG-3002
  Scenario Outline: [AC S1] Case Name - mismatch inside customer details tab "comment from previous investigations" after linking customer to the case
    When I log into application by login: "admin" and password: "password"
#    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_ID_CUSTOMERS" where "LENGTH(CUSTOMER_NAME)>50 AND CUSTOMER_TYPE_CODE='P'"
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
#    And I link Case to New Customer as Main Subject with customerId: "[CUSTOMER_ID]"
    And I link Case to New Customer as Main Subject with customerId: "<custID>"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I store value in field: "CASE_NAME"
    And I select tab: "External Comment" in Assemble and View Case Information menu
    And I enter value: "test" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
#    And I go to Customer with id: "[CUSTOMER_ID]"
    And I go to Customer with id: "<custID>"
    Then I see value: "[CASE_NAME]" in field: " CASE_NAME" in row: "1" in section: "Cases"
    When I click on tab with part of label: "Comments from previous investigations"
    Then I see value: "[CASE_NAME]" in field: "cell_DNB_CaseName" in row: "1" in section: "Comments from previous investigations"
    And I logout from application

    Examples:
      | custID      |
      | 10201050000 |